#!/usr/bin/env python3
"""Automated compliance checker for Vlang Science repository standards.

Checks repositories against docs/STANDARDS_CHECKLIST.md (canonicalized from
vlang-science/vsl, vlang-science/vtl, and vlang-science/.github).
"""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Any


PINNED_V_SHA = "60dc7622e6bc12996707172281b0e2dc8ee8445a"
ALLOWED_V_SHAS = (
    PINNED_V_SHA,
    "2ff4c3d01a9ea175e91a617c0330681a184a3760",  # V 0.5.3 vlib/mcp skills commit (science-mcp)
)
SHA_ACTION_RE = re.compile(r"uses:\s*([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(?:/.+)?)@([0-9a-f]{40})\b")
ANY_ACTION_RE = re.compile(r"uses:\s*([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(?:/.+)?)@([^\s#]+)")
VMOD_FIELD_RE = re.compile(r"^\s*(name|description|version|license|repo_url)\s*:\s*'([^']*)'", re.M)
VMOD_DEPS_RE = re.compile(r"dependencies\s*:\s*\[([^\]]*)\]", re.S)
STD_LABELS = ("bug", "documentation", "enhancement", "good first issue", "help wanted")


@dataclass
class CheckResult:
    id: str
    category: str
    status: str  # PASS, FAIL, WARN, SKIP
    detail: str
    severity: str = "mandatory"  # mandatory | recommended


@dataclass
class RepoReport:
    repo_name: str
    repo_path: str
    repo_type: str
    checks: list[CheckResult] = field(default_factory=list)
    summary: dict[str, int] = field(default_factory=dict)

    def add(self, check_id: str, category: str, passed: bool, detail: str, *,
            severity: str = "mandatory", skip: bool = False) -> None:
        if skip:
            status = "SKIP"
        elif passed:
            status = "PASS"
        elif severity == "recommended":
            status = "WARN"
        else:
            status = "FAIL"
        self.checks.append(CheckResult(check_id, category, status, detail, severity))

    def finalize(self) -> None:
        counts = {"PASS": 0, "FAIL": 0, "WARN": 0, "SKIP": 0}
        for c in self.checks:
            counts[c.status] = counts.get(c.status, 0) + 1
        self.summary = counts


def infer_repo_type(name: str, path: Path) -> str:
    if name in (".github", "vlang-science-dot-github"):
        return "dot-github"
    if name == "vlang-science.github.io":
        return "portal"
    if (path / "astro.config.mjs").exists() or (path / "package.json").exists() and not (path / "v.mod").exists():
        return "portal"
    if (path / "profile" / "README.md").exists():
        return "dot-github"
    return "v-module"


def canonical_repo_name(name: str) -> str:
    if name == "vlang-science-dot-github":
        return ".github"
    return name


def parse_vmod(vmod_text: str) -> dict[str, Any]:
    data: dict[str, Any] = {}
    for key, val in VMOD_FIELD_RE.findall(vmod_text):
        data[key] = val
    deps_match = VMOD_DEPS_RE.search(vmod_text)
    deps: list[str] = []
    if deps_match:
        deps = re.findall(r"'([^']+)'", deps_match.group(1))
    data["dependencies"] = deps
    return data


def read_text(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="replace")


def check_v_module(report: RepoReport, root: Path, run_local_gates: bool) -> None:
    name = report.repo_name
    expected_vmod_name = "science_mcp" if name == "science-mcp" else name
    is_legacy_vsl_vtl = name in ("vsl", "vtl")

    # 1. Manifest & License
    vmod_path = root / "v.mod"
    deps: list[str] = []
    if vmod_path.exists():
        vmod = parse_vmod(read_text(vmod_path))
        deps = vmod.get("dependencies", [])
        mod_name = vmod.get("name", "")
        report.add(
            "1.1-vmod-name",
            "Manifest",
            mod_name == expected_vmod_name,
            f"v.mod name='{mod_name}' (expected '{expected_vmod_name}')",
        )
        report.add(
            "1.1-vmod-license",
            "Manifest",
            vmod.get("license") == "MIT",
            f"v.mod license='{vmod.get('license', '')}'",
        )
        expected_url = f"https://github.com/vlang-science/{name}"
        report.add(
            "1.1-vmod-repo-url",
            "Manifest",
            vmod.get("repo_url") == expected_url,
            f"v.mod repo_url='{vmod.get('repo_url', '')}' (expected '{expected_url}')",
        )
        report.add(
            "1.1-vmod-version",
            "Manifest",
            bool(vmod.get("version")) and bool(vmod.get("description")),
            f"v.mod version='{vmod.get('version', '')}', description present={bool(vmod.get('description'))}",
        )
        if name == "vpqc":
            report.add(
                "1.1-vpqc-zero-deps",
                "Domain Exception",
                len(deps) == 0,
                f"vpqc dependencies={deps} (must be [])",
            )
    else:
        report.add("1.1-vmod-exists", "Manifest", False, "Missing v.mod")

    lic_path = root / "LICENSE"
    report.add(
        "1.3-license",
        "Manifest",
        lic_path.exists() and "MIT" in read_text(lic_path),
        "LICENSE exists with MIT terms" if lic_path.exists() else "Missing LICENSE",
    )

    # 2. Core governance & community health files
    mandatory_docs = [
        ("2.1-readme", "README.md"),
        ("2.2-agents", "AGENTS.md"),
        ("2.3-contributing", "CONTRIBUTING.md"),
        ("2.4-security", "SECURITY.md"),
        ("2.5-maintainers", "MAINTAINERS.md"),
        ("2.6-roadmap", "ROADMAP.md"),
        ("2.7-changelog", "CHANGELOG.md"),
        ("2.8-citation", "CITATION.cff"),
        ("2.9-coc", "CODE_OF_CONDUCT.md"),
    ]
    for cid, rel in mandatory_docs:
        p = root / rel
        report.add(cid, "Governance Docs", p.exists() and p.stat().st_size > 20, f"{rel} present={p.exists()}")

    if (root / "CITATION.cff").exists():
        cff = read_text(root / "CITATION.cff")
        report.add(
            "2.8-citation-valid",
            "Governance Docs",
            "cff-version:" in cff and "MIT" in cff and f"vlang-science/{name}" in cff,
            "CITATION.cff contains cff-version, MIT license, and vlang-science repo URL",
        )

    # 3. README Visual & Structural checks
    readme_path = root / "README.md"
    if readme_path.exists():
        readme = read_text(readme_path)
        has_center = '<div align="center">' in readme and "<h1>" in readme
        report.add("3.1-readme-hero", "Visual & README", has_center, "README has centered hero <div align=\"center\"> + <h1>")

        logo_patterns = [f"assets/{name}-logo.svg", f"assets/{name}-logo.png"]
        if is_legacy_vsl_vtl:
            logo_patterns.extend([f"static/{name}-logo.svg", f"static/{name}-logo.png"])
        matched_logo = next((lp for lp in logo_patterns if lp in readme), None)
        logo_file_ok = bool(matched_logo and (root / matched_logo).exists())
        report.add(
            "3.1-readme-logo",
            "Visual & README",
            logo_file_ok,
            f"README logo='{matched_logo}' file_exists={logo_file_ok}" if matched_logo else f"README missing local SVG/PNG logo reference (expected assets/{name}-logo.svg)",
        )
        svg_candidate = root / "assets" / f"{name}-logo.svg"
        if not svg_candidate.exists() and is_legacy_vsl_vtl:
            svg_candidate = root / "static" / f"{name}-logo.svg"
        if svg_candidate.exists():
            svg_txt = read_text(svg_candidate)
            svg_hygiene = (
                "<title" in svg_txt
                and "<desc" in svg_txt
                and 'viewBox="0 0 ' in svg_txt
                and not re.search(r'<rect[^>]+width="100%"[^>]+height="100%"[^>]+fill="#0', svg_txt)
            )
            report.add(
                "3.1-logo-svg-hygiene",
                "Visual & README",
                svg_hygiene,
                f"{svg_candidate.relative_to(root)} has viewBox, <title>, <desc>, and transparent background",
            )
        has_badges = ("actions/workflows/" in readme or "img.shields.io/badge" in readme) and "License" in readme
        report.add("3.1-readme-badges", "Visual & README", has_badges, "README includes CI/license badges")
        has_install = "## " in readme and ("Installation" in readme or "Quick" in readme)
        report.add("3.3-readme-install", "Visual & README", has_install, "README includes Installation / Quick Start")
        if name == "science-mcp":
            report.add(
                "1.2-science-mcp-symlink",
                "Domain Exception",
                "science_mcp" in readme,
                "science-mcp README documents science_mcp symlink/import",
            )

    # 4. Architecture, ADRs, Examples & Benchmarks
    arch_ok = (root / "docs" / "ARCHITECTURE.md").exists()
    report.add("4.1-architecture", "Docs & Examples", arch_ok, "docs/ARCHITECTURE.md exists")

    adr_dir = root / "docs" / "adr"
    adr_files = list(adr_dir.glob("*.md")) if adr_dir.exists() else []
    report.add("4.2-adrs", "Docs & Examples", len(adr_files) >= 1, f"docs/adr/*.md count={len(adr_files)}")

    ex_readme = (root / "examples" / "README.md").exists()
    ex_mains = list((root / "examples").glob("*/main.v")) if (root / "examples").exists() else []
    report.add(
        "4.3-examples",
        "Docs & Examples",
        ex_readme and len(ex_mains) >= 2,
        f"examples/README.md={ex_readme}, runnable examples={len(ex_mains)} (min 2)",
    )

    bench_readme = (root / "benchmarks" / "README.md").exists()
    bench_results = (root / "benchmarks" / "RESULTS.md").exists()
    bench_code = (
        list((root / "benchmarks").rglob("*bench*.v")) + list((root / "benchmarks").rglob("*.py"))
        if (root / "benchmarks").exists()
        else []
    )
    report.add(
        "4.4-benchmarks",
        "Docs & Examples",
        bench_readme and bench_results and len(bench_code) >= 1,
        f"benchmarks/README.md={bench_readme}, RESULTS.md={bench_results}, scripts={len(bench_code)}",
    )

    # 5. Tooling, Runner & Lint configs
    bin_test = root / "bin" / "test"
    bin_test_exec = bin_test.exists() and os.access(bin_test, os.X_OK)
    bin_test_flags = False
    if bin_test.exists():
        bt_src = read_text(bin_test)
        bin_test_flags = all(f in bt_src for f in ("--prod", "--skip-examples", "--examples-only", "--help"))
    report.add(
        "5.1-bin-test",
        "Tooling & Config",
        bin_test_exec and bin_test_flags,
        f"bin/test exists={bin_test.exists()}, executable={bin_test_exec}, std_flags={bin_test_flags}",
    )

    auditor = root / ("scripts" if name == "langchainv" else "tools") / "audit_public_docs.py"
    report.add("5.2-audit-public-docs", "Tooling & Config", auditor.exists(), f"{auditor.relative_to(root)} exists={auditor.exists()}")

    makefile = root / "Makefile"
    mk_ok = makefile.exists() and all(t in read_text(makefile) for t in ("test", "fmt-verify", "audit-docs"))
    report.add("5.3-makefile", "Tooling & Config", mk_ok, f"Makefile exists={makefile.exists()} with standard targets={mk_ok}")

    for cid, rel in [
        ("5.4-editorconfig", ".editorconfig"),
        ("5.4-gitattributes", ".gitattributes"),
        ("5.4-gitignore", ".gitignore"),
    ]:
        report.add(cid, "Tooling & Config", (root / rel).exists(), f"{rel} exists={(root / rel).exists()}")

    for cid, rel in [
        ("5.5-markdownlint", ".markdownlint.json"),
        ("5.5-shellcheckrc", ".shellcheckrc"),
        ("5.5-devskim", ".devskim.json"),
        ("5.5-megalinter-yml", ".mega-linter.yml"),
    ]:
        report.add(cid, "Tooling & Config", (root / rel).exists(), f"{rel} exists={(root / rel).exists()}", severity="recommended")

    # 6. Issue & PR templates
    it_dir = root / ".github" / "ISSUE_TEMPLATE"
    for cid, candidates in [
        ("6.1-issue-bug-report", ("bug-report.yml", "bug_report.yml")),
        ("6.1-issue-feature-request", ("feature-request.yml", "feature_request.yml")),
        ("6.1-issue-documentation", ("documentation.yml",)),
        ("6.1-issue-config", ("config.yml",)),
    ]:
        found = next((c for c in candidates if (it_dir / c).exists()), None)
        report.add(cid, "Templates", found is not None, f".github/ISSUE_TEMPLATE/{found or candidates[0]} exists={found is not None}")

    pr_tmpl = root / ".github" / "PULL_REQUEST_TEMPLATE.md"
    pr_ok = pr_tmpl.exists() and "Closes #" in read_text(pr_tmpl)
    report.add("6.2-pr-template", "Templates", pr_ok, f".github/PULL_REQUEST_TEMPLATE.md exists={pr_tmpl.exists()} with Closes #")

    # 7. DangerJS & repo automation
    df = root / "dangerfile.js"
    df_ok = False
    if df.exists():
        df_src = read_text(df)
        df_ok = not any(bad in df_src for bad in ("child_process", "execSync", "spawnSync", "execFile", "readFileSync"))
    report.add("7.1-dangerfile-fork-safe", "DangerJS", df_ok, f"dangerfile.js exists={df.exists()} and fork-safe={df_ok}")

    for fname in ("danger-core.mjs", "auto-close-unlinked-pr.mjs", "dangerfile.test.mjs", "package.json", "package-lock.json"):
        p = root / ".github" / "danger" / fname
        report.add(f"7.2-danger-{fname}", "DangerJS", p.exists(), f".github/danger/{fname} exists={p.exists()}")

    danger_core = root / ".github" / "danger" / "danger-core.mjs"
    if danger_core.exists():
        dc_src = read_text(danger_core)
        m = re.search(r"knownTopLevelDirs\s*:\s*\[([^\]]+)\]", dc_src, re.S)
        if m:
            known = set(re.findall(r"'([^']+)'", m.group(1)))
            actual_dirs = {
                p.name for p in root.iterdir()
                if p.is_dir() and p.name not in (".git", "build", "dist", "node_modules", "__pycache__")
            }
            missing_known = sorted(d for d in actual_dirs if d not in known)
            report.add(
                "7.2-known-top-dirs-sync",
                "DangerJS",
                len(missing_known) == 0,
                f"unregistered top-level dirs in danger-core.mjs: {missing_known}" if missing_known else "knownTopLevelDirs matches all top-level dirs",
            )
        else:
            report.add("7.2-known-top-dirs-sync", "DangerJS", False, "knownTopLevelDirs not found in danger-core.mjs")

    danger_wf = root / ".github" / "workflows" / "danger.yml"
    if danger_wf.exists():
        dw_src = read_text(danger_wf)
        dw_ok = (
            "pull_request_target" in dw_src
            and "persist-credentials: false" in dw_src
            and "auto-close-unlinked-pr.mjs" in dw_src
        )
        report.add("7.3-danger-workflow", "DangerJS", dw_ok, "danger.yml uses fork-safe pull_request_target + auto-close")
    else:
        report.add("7.3-danger-workflow", "DangerJS", False, "Missing .github/workflows/danger.yml")

    for cid, rel in [
        ("7.4-zizmor", ".github/zizmor.yml"),
        ("7.4-dependabot", ".github/dependabot.yml"),
        ("7.4-funding", ".github/FUNDING.yml"),
    ]:
        report.add(cid, "Automation", (root / rel).exists(), f"{rel} exists={(root / rel).exists()}", severity="recommended")

    # 8. CI & V-Lint Workflows
    wf_dir = root / ".github" / "workflows"
    all_wfs = list(wf_dir.glob("*.yml")) + list(wf_dir.glob("*.yaml")) if wf_dir.exists() else []
    has_systemd_in_ci = any("systemd-run" in read_text(w) for w in all_wfs)
    report.add("8.0-no-systemd-in-ci", "CI Workflows", not has_systemd_in_ci, "No systemd-run inside .github/workflows/")

    unpinned_actions: list[str] = []
    for w in all_wfs:
        for action, ref in ANY_ACTION_RE.findall(read_text(w)):
            if not re.fullmatch(r"[0-9a-f]{40}", ref):
                unpinned_actions.append(f"{w.name}:{action}@{ref}")
    report.add(
        "8.0-pinned-actions",
        "CI Workflows",
        len(unpinned_actions) == 0,
        f"Unpinned actions: {unpinned_actions}" if unpinned_actions else "All workflow actions pinned by 40-char SHA",
    )

    ci_yml = wf_dir / "ci.yml"
    if ci_yml.exists():
        ci_src = read_text(ci_yml)
        report.add("8.1-ci-permissions", "CI Workflows", "contents: read" in ci_src, "ci.yml sets contents: read")
        report.add("8.1-ci-concurrency", "CI Workflows", "concurrency:" in ci_src, "ci.yml defines concurrency")
        report.add("8.1-ci-changes-filter", "CI Workflows", "\n  changes:" in ci_src, "ci.yml has changes path-filter job", severity="recommended")
        has_exact_ci_gate = bool(re.search(r"^\s*name:\s*CI Gate\s*$", ci_src, re.M))
        report.add("8.1-ci-gate-job", "CI Workflows", has_exact_ci_gate, "ci.yml exposes exact 'CI Gate' aggregator job")
        matched_v_sha = next((sha for sha in ALLOWED_V_SHAS if sha in ci_src), None)
        report.add(
            "8.1-ci-v-pin",
            "CI Workflows",
            matched_v_sha is not None,
            f"ci.yml pins V commit {matched_v_sha[:7]}"
            if matched_v_sha
            else f"ci.yml does not pin an allowed V commit ({', '.join(s[:7] for s in ALLOWED_V_SHAS)})",
        )
        report.add("8.1-ci-prod", "CI Workflows", "--prod" in ci_src or "-prod" in ci_src, "ci.yml exercises --prod build")
        dep_repos = [d.split("@")[0] for d in deps]
        missing_dep_checkouts = [d for d in dep_repos if f"vlang-science/{d}" not in ci_src]
        report.add(
            "8.1-ci-dep-checkouts",
            "CI Workflows",
            len(missing_dep_checkouts) == 0,
            f"Missing dependency checkouts in ci.yml: {missing_dep_checkouts}" if missing_dep_checkouts else f"ci.yml checks out all v.mod deps: {dep_repos}",
        )
    else:
        report.add("8.1-ci-exists", "CI Workflows", False, "Missing .github/workflows/ci.yml")

    vlint_yml = wf_dir / ("docs-check.yml" if name == "vtl" else "v-lint.yml")
    if vlint_yml.exists():
        vl_src = read_text(vlint_yml)
        gate_label = "Docs Check" if name == "vtl" else "V Lint Gate"
        has_exact_vlint_gate = bool(re.search(rf"^\s*name:\s*{re.escape(gate_label)}\s*$", vl_src, re.M))
        report.add("8.2-vlint-gate", "CI Workflows", has_exact_vlint_gate, f"{vlint_yml.name} exposes exact '{gate_label}' job")
        report.add("8.2-vlint-docs-audit", "CI Workflows", "audit_public_docs.py" in vl_src, f"{vlint_yml.name} runs audit_public_docs.py")
        report.add("8.2-vlint-check-md", "CI Workflows", "check-md" in vl_src, f"{vlint_yml.name} runs v check-md")
        if name != "vtl":
            report.add("8.2-vlint-fmt", "CI Workflows", "fmt -verify" in vl_src, "v-lint.yml runs v fmt -verify")
        dep_repos = [d.split("@")[0] for d in deps]
        if dep_repos and "check-md" in vl_src:
            missing_vl_deps = [d for d in dep_repos if f"vlang-science/{d}" not in vl_src]
            report.add(
                "8.2-vlint-dep-checkouts",
                "CI Workflows",
                len(missing_vl_deps) == 0,
                f"v-lint.yml missing sibling dep checkout for v check-md: {missing_vl_deps}" if missing_vl_deps else "v-lint.yml checks out sibling deps for v check-md",
                severity="recommended",
            )
    else:
        report.add("8.2-vlint-exists", "CI Workflows", False, f"Missing {vlint_yml.name}")

    report.add(
        "8.3-megalinter-wf",
        "CI Workflows",
        (wf_dir / "mega-linter.yml").exists(),
        f"mega-linter.yml exists={(wf_dir / 'mega-linter.yml').exists()}",
        severity="recommended",
    )

    if run_local_gates:
        if auditor.exists():
            proc = subprocess.run(
                [sys.executable, str(auditor), "--root", str(root), "--summary"],
                capture_output=True, text=True, check=False,
            )
            out = (proc.stdout + proc.stderr).strip()
            report.add("G1-public-docs-zero", "Local Gates", proc.returncode == 0 and "missing_public_docs=0" in out, out)
        danger_test = root / ".github" / "danger" / "dangerfile.test.mjs"
        if danger_test.exists():
            proc = subprocess.run(["node", "--test", str(danger_test)], capture_output=True, text=True, check=False)
            report.add("G1-danger-unit-tests", "Local Gates", proc.returncode == 0, f"node --test exit={proc.returncode}")
        if bin_test.exists():
            proc = subprocess.run(["bash", "-n", str(bin_test)], capture_output=True, text=True, check=False)
            report.add("G1-bin-test-syntax", "Local Gates", proc.returncode == 0, f"bash -n bin/test exit={proc.returncode}")


def check_dot_github(report: RepoReport, root: Path) -> None:
    for cid, rel in [
        ("ORG-profile-readme", "profile/README.md"),
        ("ORG-readme", "README.md"),
        ("ORG-contributing", "CONTRIBUTING.md"),
        ("ORG-security", "SECURITY.md"),
        ("ORG-coc", "CODE_OF_CONDUCT.md"),
        ("ORG-support", "SUPPORT.md"),
        ("ORG-assets-md", "ASSETS.md"),
        ("ORG-responsible-ai", "RESPONSIBLE_AI.md"),
        ("ORG-release-policy", "RELEASE_POLICY.md"),
        ("ORG-standards-checker", "tools/check_repo_standards.py"),
        ("ORG-pr-template", ".github/PULL_REQUEST_TEMPLATE.md"),
        ("ORG-issue-config", ".github/ISSUE_TEMPLATE/config.yml"),
        ("ORG-funding", ".github/FUNDING.yml"),
    ]:
        p = root / rel
        report.add(cid, "Org Health", p.exists(), f"{rel} exists={p.exists()}")

    expected_logos = [
        "vlang-science-logo", "vsl-logo", "vtl-logo", "vql-logo", "vpqc-logo",
        "langchainv-logo", "vdl-logo", "vsciml-logo", "studio-logo", "science-mcp-logo", "vsim-logo",
    ]
    missing_assets = [
        f"{stem}.{ext}"
        for stem in expected_logos
        for ext in ("svg", "png")
        if not (root / "assets" / f"{stem}.{ext}").exists()
    ]
    report.add(
        "ORG-brand-assets",
        "Visual & Brand",
        len(missing_assets) == 0,
        f"Missing SVG/PNG assets: {missing_assets}" if missing_assets else "All 11 SVG+PNG brand logos present",
    )


def check_portal(report: RepoReport, root: Path) -> None:
    for cid, rel in [
        ("PORTAL-readme", "README.md"),
        ("PORTAL-package-json", "package.json"),
        ("PORTAL-astro-config", "astro.config.mjs"),
        ("PORTAL-verify-site", "scripts/verify-site.mjs"),
        ("PORTAL-verify-browser", "scripts/verify-browser.mjs"),
        ("PORTAL-build-api-docs", "scripts/build-api-docs.mjs"),
        ("PORTAL-ci-yml", ".github/workflows/ci.yml"),
        ("PORTAL-deploy-yml", ".github/workflows/deploy.yml"),
    ]:
        p = root / rel
        report.add(cid, "Portal", p.exists(), f"{rel} exists={p.exists()}")


def check_github_remote(report: RepoReport) -> None:
    gh_repo = f"vlang-science/{report.repo_name}"
    try:
        meta_raw = subprocess.check_output(
            ["gh", "api", f"repos/{gh_repo}"], text=True, stderr=subprocess.DEVNULL
        )
        meta = json.loads(meta_raw)
    except Exception as exc:
        report.add("9.3-github-api", "GitHub Metadata", False, f"gh api failed: {exc}")
        return

    report.add("9.3-description", "GitHub Metadata", bool(meta.get("description")), f"description='{meta.get('description', '')}'")
    if report.repo_type == "v-module":
        expected_hp = f"https://vlang-science.github.io/{report.repo_name}/"
        report.add("9.3-homepage", "GitHub Metadata", meta.get("homepage") == expected_hp, f"homepage='{meta.get('homepage', '')}' (expected '{expected_hp}')")
    topics = meta.get("topics") or []
    report.add("9.3-topics", "GitHub Metadata", len(topics) >= 3, f"topics({len(topics)})={topics}")

    if report.repo_type == "v-module":
        try:
            rs = json.loads(subprocess.check_output(["gh", "api", f"repos/{gh_repo}/rulesets"], text=True, stderr=subprocess.DEVNULL))
            names = [r.get("name") for r in rs]
            report.add("9.1-ruleset", "GitHub Metadata", "main-branch-governance" in names, f"rulesets={names}")
        except Exception as exc:
            report.add("9.1-ruleset", "GitHub Metadata", False, f"rulesets check failed: {exc}")

    try:
        pvr = json.loads(subprocess.check_output(["gh", "api", f"repos/{gh_repo}/private-vulnerability-reporting"], text=True, stderr=subprocess.DEVNULL))
        report.add("9.2-pvr", "GitHub Metadata", bool(pvr.get("enabled")), f"PVR enabled={pvr.get('enabled')}")
    except Exception as exc:
        report.add("9.2-pvr", "GitHub Metadata", False, f"PVR check failed: {exc}")

    try:
        labels = json.loads(subprocess.check_output(["gh", "api", f"repos/{gh_repo}/labels?per_page=100"], text=True, stderr=subprocess.DEVNULL))
        label_names = {lb.get("name", "").lower() for lb in labels}
        missing_labels = [lb for lb in STD_LABELS if lb not in label_names]
        report.add("9.4-labels", "GitHub Metadata", len(missing_labels) == 0, f"missing standard labels: {missing_labels}" if missing_labels else f"{len(label_names)} labels present")
    except Exception as exc:
        report.add("9.4-labels", "GitHub Metadata", False, f"labels check failed: {exc}")


def audit_repo(path: Path, repo_name: str | None = None, repo_type: str | None = None,
               *, check_github: bool = False, run_local_gates: bool = False) -> RepoReport:
    root = path.resolve()
    name = canonical_repo_name(repo_name or root.name)
    rtype = repo_type or infer_repo_type(name, root)
    report = RepoReport(repo_name=name, repo_path=str(root), repo_type=rtype)

    if rtype == "v-module":
        check_v_module(report, root, run_local_gates)
    elif rtype == "dot-github":
        check_dot_github(report, root)
    elif rtype == "portal":
        check_portal(report, root)

    if check_github:
        check_github_remote(report)

    report.finalize()
    return report


def discover_local_repos() -> list[tuple[Path, str]]:
    home = Path.home()
    candidates = [
        (home / ".vmodules" / "vsl", "vsl"),
        (home / ".vmodules" / "vtl", "vtl"),
        (home / ".vmodules" / "vql", "vql"),
        (home / ".vmodules" / "vpqc", "vpqc"),
        (home / ".ai-workspace" / "repos" / "langchainv", "langchainv"),
        (home / ".vmodules" / "vdl", "vdl"),
        (home / ".vmodules" / "vsciml", "vsciml"),
        (home / ".vmodules" / "studio", "studio"),
        (home / ".vmodules" / "science-mcp", "science-mcp"),
        (home / ".vmodules" / "vsim", "vsim"),
        (home / ".ai-workspace" / "repos" / "vlang-science-dot-github", ".github"),
        (home / ".ai-workspace" / "repos" / "vlang-science.github.io", "vlang-science.github.io"),
    ]
    return [(p, n) for p, n in candidates if p.exists()]


def format_text(reports: list[RepoReport]) -> str:
    lines: list[str] = []
    for rep in reports:
        s = rep.summary
        lines.append(
            f"=== {rep.repo_name} ({rep.repo_type}) [{rep.repo_path}] "
            f"PASS={s['PASS']} FAIL={s['FAIL']} WARN={s['WARN']} ==="
        )
        for c in rep.checks:
            if c.status in ("FAIL", "WARN"):
                lines.append(f"  [{c.status}] {c.id} ({c.category}): {c.detail}")
    return "\n".join(lines)


def format_markdown(reports: list[RepoReport]) -> str:
    lines = [
        "| Repo | Type | Pass | Fail | Warn | Top Gaps |",
        "|---|---|---|---|---|---|",
    ]
    for rep in reports:
        s = rep.summary
        gaps = [f"`{c.id}`" for c in rep.checks if c.status == "FAIL"]
        gap_str = ", ".join(gaps[:8]) + (f" (+{len(gaps) - 8} more)" if len(gaps) > 8 else "")
        lines.append(f"| `{rep.repo_name}` | `{rep.repo_type}` | {s['PASS']} | {s['FAIL']} | {s['WARN']} | {gap_str or 'None'} |")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", action="append", default=[], help="Path to repository root (repeatable)")
    parser.add_argument("--repo-name", help="Override repository name (single --repo only)")
    parser.add_argument("--repo-type", choices=["v-module", "portal", "dot-github"], help="Override repo type")
    parser.add_argument("--all-local", action="store_true", help="Audit all discovered local Vlang Science repos")
    parser.add_argument("--github", action="store_true", help="Also verify GitHub rulesets, PVR, topics, homepage, labels via gh api")
    parser.add_argument("--run-local-gates", action="store_true", help="Run non-V local gates (audit_public_docs.py, node --test, bash -n)")
    parser.add_argument("--format", choices=["text", "json", "markdown"], default="text")
    parser.add_argument("--strict", action="store_true", help="Exit non-zero if any FAIL check occurs")
    args = parser.parse_args()

    targets: list[tuple[Path, str | None]] = []
    if args.all_local:
        targets.extend(discover_local_repos())
    for r in args.repo:
        targets.append((Path(r), args.repo_name))
    if not targets:
        targets.append((Path("."), args.repo_name))

    reports = [
        audit_repo(path, rname, args.repo_type, check_github=args.github, run_local_gates=args.run_local_gates)
        for path, rname in targets
    ]

    if args.format == "json":
        print(json.dumps([asdict(r) for r in reports], indent=2))
    elif args.format == "markdown":
        print(format_markdown(reports))
    else:
        print(format_text(reports))

    if args.strict and any(r.summary["FAIL"] > 0 for r in reports):
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
