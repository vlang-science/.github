# Vlang Science Repository Standards Checklist (`STANDARDS_CHECKLIST.md`)

**Effective Date:** 2026-12-11  
**Canonical Reference Repositories:**
- [`vlang-science/vsl`](https://github.com/vlang-science/vsl) (numerical foundation, CI/V-Lint/MegaLinter/DevSkim/DangerJS gates)
- [`vlang-science/vtl`](https://github.com/vlang-science/vtl) (tensor/ML layer, `Docs Check`, paired-release check, `CHANGES` path-filtering CI Gate)
- [`vlang-science/.github`](https://github.com/vlang-science/.github) (org health files, brand SVG/PNG assets, reusable governance & workflow templates)

> **Minimum Bar Principle:** `vsl` and `vtl` establish the **minimum** engineering, architectural, documentation, tooling, security, and visual quality bar for every existing and new Vlang Science repository (`vql`, `vpqc`, `langchainv`, `vdl`, `vsciml`, `studio`, `science-mcp`, `vsim`, and future repos). Where `vsl` and `vtl` differ, this checklist records the **canonicalized strongest pattern**.

---

## Canonicalization Decisions (`vsl` vs `vtl` vs `.github`)

| Area | `vsl` Pattern | `vtl` Pattern | Canonical Org Standard |
|---|---|---|---|
| **Lint & Docs Gate** | `v-lint.yml` (`V Lint Gate`: `changes` + `audit_public_docs.vsh` + `bash -n bin/test` + `v fmt -verify` + `v check-md`) | `docs-check.yml` (`Docs Check` + `vsl` checkout for `v check-md`) + `fmt-check` in `ci.yml` | **Unified `.github/workflows/v-lint.yml`** exposing job **`V Lint Gate`** with `changes` path filter, `audit_public_docs.vsh --summary`, `bash -n bin/test`, `v fmt -verify`, AND sibling `vlang-science/*` dependency checkouts before `v check-md -hide-warnings`. |
| **CI Gate & Path Filtering** | `changes` job + matrix + `CI Gate` (`ci-gate` `if: always()`) | `changes` job + `shellcheck` + matrix + `CI Gate` (`ci-gate` `if: always()`) | **`ci.yml` with `changes` + `CI Gate`** (`if: always()`), pinned `actions/checkout` SHA (`v7`) & pinned `vlang/setup-v` (`d339825c9603448b2cbff630078ffc2b746d5269`), `default` + `--prod` builds, NO `systemd-run` inside GitHub Actions. |
| **Static/Repo Hygiene Linters** | `.mega-linter.yml`, `mega-linter.yml`, `.devskim.json`, `.cspell.json`, `.markdownlint.json`, `.shellcheckrc`, `lychee.toml`, `zizmor.yml`, `dependabot.yml`, `FUNDING.yml` | `.shellcheckrc`, `FUNDING.yml` | **Standard baseline:** `.editorconfig`, `.gitattributes`, `.gitignore`, `.github/dependabot.yml`, `.github/FUNDING.yml`, `.github/zizmor.yml`, `.markdownlint.json`, `.shellcheckrc`, `.devskim.json`, `.mega-linter.yml` + `mega-linter.yml` (adapted without `vsl`-specific GSL link script). |
| **Security Policy** | Local `SECURITY.md` + PVR enabled | Relies on org `.github/SECURITY.md`; PVR disabled | **Local `SECURITY.md`** tailored to repo domain boundaries + **Private Vulnerability Reporting (PVR) enabled** on GitHub. |
| **Maintainers & Changelog** | Missing `MAINTAINERS.md`, `CHANGELOG.md`, `CITATION.cff` | Missing `MAINTAINERS.md`, `CHANGELOG.md`, `CITATION.cff` | **Mandatory `MAINTAINERS.md`, `CHANGELOG.md`, and `CITATION.cff`** across every scientific/library repo (`vsl`/`vtl` backfill tracked post-`c151be4b`). |
| **Developer Task Runner** | `bin/test`, `bin/test-windows` | `bin/test` | **Mandatory `bin/test`** (sequential single-package runner with `--prod`, `--stats`, `--skip-examples`, `--examples-only`, `--help`) + **canonical `Makefile`** delegating cleanly to `bin/test`, `audit_public_docs.vsh`, `v fmt`, `v check-md`, `node --test`. |
| **Logo Asset Directory** | `static/vsl-logo.svg` | `static/vtl-logo.svg` | **Canonical `assets/<repo>-logo.svg` + `assets/<repo>-logo.png`** (transparent background, verified on light & dark themes, mirrored in `vlang-science/.github/assets/`; `vsl`/`vtl` keep `static/` links working). |

---

## 1. Module Manifest & VPM Naming (`v.mod` + `LICENSE`)

- [ ] **1.1 Valid `v.mod` at repo root** declaring:
  - Flat, lowercase, identifier-safe `name` (`vsl`, `vtl`, `vql`, `vpqc`, `langchainv`, `vdl`, `vsciml`, `studio`, `science_mcp`, `vsim`) — never `owner.pkg` or hyphenated names.
  - `description` (non-empty, accurate single-sentence summary).
  - `version` matching latest SemVer release/milestone (`'X.Y.Z'`).
  - `license: 'MIT'`.
  - `repo_url: 'https://github.com/vlang-science/<repo>'`.
  - Acyclic `dependencies: [...]` using exact `@v<tag>` pins (e.g. `['vsl@v0.2.0-beta.7', 'vtl@v0.2.0-beta.7']`).
- [ ] **1.2 Hyphenated repo symlink rule (`science-mcp`):** Repo `vlang-science/science-mcp` uses `name: 'science_mcp'` in `v.mod` and documents `ln -sfn ~/.vmodules/science-mcp ~/.vmodules/science_mcp`.
- [ ] **1.3 `LICENSE` file:** MIT License at repo root, preserving required third-party attributions (`GSL` notice in `vsl`, `vnum` in `vtl`, `NIST`/`Go`/`OpenSSL` notices in `vpqc`, etc.) without transferring external ownership.

---

## 2. Core Governance & Community Health Files

Every V library repository MUST contain at root:

- [ ] **2.1 `README.md`** (see Section 3 for strict visual & content standards).
- [ ] **2.2 `AGENTS.md`** — Operational contract for maintainers and AI coding agents:
  - Purpose & Ecosystem DAG boundary (what this repo owns vs upstream/downstream repos).
  - Repository & module map reflecting the real directory tree.
  - Strict module placement & anti-sprawl policy (forbidding unapproved top-level dirs/`*/v.mod`, synced with `docs/ARCHITECTURE.md` and `knownTopLevelDirs` in `.github/danger/danger-core.mjs`).
  - Coding, error-handling (`!`), public-doc (`missing_public_docs=0`), and anti-dead-assertion (`no chained or { return }`) rules.
  - Workstation-safe local verification commands (`pgrep -a -x v`, `flock /tmp/vlang_science_v.lock`, `systemd-run --user --scope -p MemoryMax=2G -p MemorySwapMax=0 -p CPUQuota=150%`, `VJOBS=1`, invoked from `~/.vmodules/`).
  - Issue-first PR hygiene & CI enforcement map.
- [ ] **2.3 `CONTRIBUTING.md`** — Step 0 Issue-First (DangerJS), Step 1 Module placement & `vlib`-first reuse, Step 2 Fork/branch `git`+`gh` workflow, Step 3 Formatting/docs/tests/benchmarks (`no chained or { return }`), Step 4 Local verification (`systemd-run` / `flock`).
- [ ] **2.4 `SECURITY.md`** — Supported versions, domain-specific security/safety scope, GitHub Private Vulnerability Reporting URL (`https://github.com/vlang-science/<repo>/security/advisories/new`), and disclosure SLA.
- [ ] **2.5 `MAINTAINERS.md`** — Ownership (`@vlang-science/maintainers`), triage & review SLAs, SemVer release cadence, and CI runner cost model (`ADR-005`).
- [ ] **2.6 `ROADMAP.md`** — Verified released milestones, active checkboxes, planned milestones, and link to the corresponding GitHub Project (`#1`–`#8`).
- [ ] **2.7 `CHANGELOG.md`** — Keep-a-Changelog formatted release history aligned with `v.mod` `version` and git tags.
- [ ] **2.8 `CITATION.cff`** — Valid CFF 1.2.0 citation metadata (`cff-version: 1.2.0`, `title`, `version`, `license: MIT`, `repository-code`, `authors`).
- [ ] **2.9 `CODE_OF_CONDUCT.md`** — Contributor Covenant v2.1 (matching `vlang-science/.github/CODE_OF_CONDUCT.md`).

---

## 3. README Visual, Structural & Truthfulness Bar

- [ ] **3.1 Centered Hero Block (`<div align="center">`):**
  - Product SVG logo (`assets/<repo>-logo.svg` + `assets/<repo>-logo.png`, fallback `static/<repo>-logo.svg` in legacy `vsl`/`vtl`) with explicit `width="188" height="188"` and descriptive `alt` text — transparent `viewBox="0 0 512 512"` SVG with `<title>`/`<desc>`, zero opaque background `<rect>`, legible on both GitHub Light and Dark themes (never dark-box AI slop).
  - `<h1>` title.
  - Navigation links bar (`Vlang Science | vlang.io | Portal | Architecture | Roadmap | Examples | Benchmarks | Security | Contributing`).
  - Reference-style Markdown badges (`CI`, `V Lint`, `Danger PR Policy`, `Docs Portal`, `Project #N`, `License: MIT`, plus truthful domain badges). Never include broken URLs or false claims.
- [ ] **3.2 Honest Maturity & Hardware Disclosure:**
  - Disclose `v0.1.0` early vertical slice status, `hardware-unverified` local GPU backends (CUDA/Vulkan/OpenCL), and `draft/unaudited` status for non-standardized crypto (`vpqc`).
- [ ] **3.3 Installation & Quick Example:**
  - Accurate `v install` instructions (`v install <repo>` or `v install https://github.com/vlang-science/<repo>`).
  - Packages/capabilities table + valid `v` quick-start snippet (or `v ignore` only when intentionally illustrative).
- [ ] **3.4 Verification, Benchmarks & Contributors/License:**
  - Exact local verification commands (`./bin/test`, `audit_public_docs.vsh --summary`, `node --test .github/danger/dangerfile.test.mjs`).
  - Reproducible benchmark summary linking `benchmarks/RESULTS.md`.
  - Community acknowledgements (where external prior art exists) and MIT license link.

---

## 4. Architecture, ADRs, Examples & Benchmarks

- [ ] **4.1 `docs/ARCHITECTURE.md`** — Ecosystem DAG placement, module/package boundaries, layout/memory/safety invariants.
- [ ] **4.2 `docs/adr/`** — Architecture Decision Records (at least linking or mirroring relevant org ADRs `ADR-001`..`ADR-009` plus repo-local ADRs).
- [ ] **4.3 `examples/`** — `examples/README.md` index + **at least 2 runnable `examples/<name>/main.v` programs**, all compiled and executed by `bin/test` (unless `--skip-examples`).
- [ ] **4.4 `benchmarks/`** — `benchmarks/README.md`, `benchmarks/RESULTS.md` (with hardware, V commit, C compiler, `-prod` flags, single-core pinning, comparator versions), `<repo>_bench.v`, and cross-language reference runner (`benchmarks/run_benchmarks.vsh` or equivalent).

---

## 5. Developer Tooling, Runner & Lint Configurations

- [ ] **5.1 `bin/test`** — Executable Bash script (`chmod +x`, passes `bash -n`):
  - Supports `--prod`, `--stats`, `--skip-examples`, `--examples-only`, `--help`.
  - Runs packages **sequentially** one at a time (`VJOBS=1`, `-no-parallel -cc gcc`) from parent `$VMODULES` directory to avoid OOM.
  - Cleans temporary test binaries after completion.
- [ ] **5.2 `tools/audit_public_docs.vsh`** (`scripts/audit_public_docs.vsh` in `langchainv` because `langchainv/tools/` is a V package) — `--summary` outputs `missing_public_docs=0` and exits `0`.
- [ ] **5.3 `Makefile`** — Standard convenience targets (`test`, `test-prod`, `fmt-verify`, `check-md`, `audit-docs`, `danger-test`, `check`) delegating to `bin/test` and repo scripts without bypassing `flock`/`systemd-run` instructions.
- [ ] **5.4 Editor & Git Hygiene:**
  - `.editorconfig` (UTF-8, LF, tabs for `*.{v,js,css}`, 2 spaces for `*.{yml,yaml}`, `max_line_length = 100` for `*.md`).
  - `.gitattributes` (`*.v linguist-language=V text=auto eol=lf`, `/bin/test text eol=lf`, `**/v.mod`).
  - `.gitignore` (compiled binaries, `*.tmp.c`, `megalinter-reports/`, `__pycache__/`, `node_modules/`, `*.bin`).
- [ ] **5.5 Static Analysis & Linter Configs:**
  - `.markdownlint.json`, `.shellcheckrc`, `.devskim.json`, `.mega-linter.yml` (or documented alignment with `.github/workflows/mega-linter.yml`).

---

## 6. Issue & Pull Request Templates

- [ ] **6.1 `.github/ISSUE_TEMPLATE/`**:
  - `bug-report.yml`
  - `feature-request.yml`
  - `documentation.yml`
  - `config.yml` (`blank_issues_enabled: false`, link to org Discussions)
- [ ] **6.2 `.github/PULL_REQUEST_TEMPLATE.md`**:
  - `## Linked Issue` with `Closes #` and DangerJS guidance comment.
  - `## Summary`
  - `## Architecture & Module Placement` checklist tailored to the repo's boundaries.
  - `## Verification Checklist` (`v fmt -verify`, `audit_public_docs.vsh --summary`, `bin/test`, `v check-md`, benchmarks/safety tests).

---

## 7. DangerJS Issue-First Enforcement & Repo Automation

- [ ] **7.1 `dangerfile.js`** (fork-safe: NO `child_process`, `execSync`, `spawnSync`, `execFile`, or PR-head `readFileSync`).
- [ ] **7.2 `.github/danger/`**:
  - `danger-core.mjs` (`repoName`, accurate `knownTopLevelDirs` matching real repo directories, `hasLinkedIssue`, `stripHtmlComments`, `isExemptBot`, `shouldAutoCloseMissingIssue`, `buildAutoCloseComment`, `detectNewTopLevelDirs`, `evaluatePr`).
  - `auto-close-unlinked-pr.mjs` (auto-closes newly opened non-bot PRs missing a linked issue).
  - `dangerfile.test.mjs` (unit tests covering issue-link rules, HTML comment stripping, bot exemptions, `knownTopLevelDirs`, oversized PR warnings, missing test warnings, fork-safety static check, and `runAutoClose` mock test).
  - `package.json` + `package-lock.json` (committed lockfile for `npm ci --ignore-scripts`).
- [ ] **7.3 `.github/workflows/danger.yml`**:
  - `pull_request_target: # zizmor: ignore[dangerous-triggers]` (`types: [opened, synchronize, reopened, edited]`), `permissions: contents: read, pull-requests: write`, checks out **trusted base branch only** (`persist-credentials: false`), runs `npm ci --ignore-scripts`, `node --test .github/danger/dangerfile.test.mjs`, `danger ci`, and `auto-close-unlinked-pr.mjs`.
- [ ] **7.4 `.github/zizmor.yml`**, **`.github/dependabot.yml`**, **`.github/FUNDING.yml`**.

---

## 8. CI & V-Lint Workflows

- [ ] **8.1 `.github/workflows/ci.yml`**:
  - `permissions: contents: read`, `concurrency` with `cancel-in-progress: ${{ github.event_name == 'pull_request' }}`.
  - `changes` job skipping heavy test matrix on docs-only PRs while keeping `CI Gate` green.
  - All GitHub Actions pinned by commit SHA (`actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7`, `vlang/setup-v@39e85ebb450a46c4411a8c23f3fd241e354bdc62` with `version: d339825c9603448b2cbff630078ffc2b746d5269`).
  - Explicit checkout of all `v.mod` sibling `vlang-science/*` dependencies at pinned `@v<tag>` into `~/.vmodules/`.
  - Exercises both `default` and `--prod` modes via `./bin/test` + differential/benchmark smoke.
  - **Zero `systemd-run`** inside GitHub Actions workflows.
  - Final **`ci-gate`** job named **`CI Gate`** (`if: always()`).
- [ ] **8.2 `.github/workflows/v-lint.yml`**:
  - `changes` job + `docs` job + `fmt` job + final **`v-lint-gate`** job named **`V Lint Gate`** (`if: always()`).
  - Checks out sibling `vlang-science/*` dependencies before running `v check-md -hide-warnings` so non-`ignore` V snippets compile cleanly.
  - Runs `v run tools/audit_public_docs.vsh --root <repo> --summary` (`scripts/` in `langchainv`), `bash -n <repo>/bin/test`, `v -no-parallel fmt -verify`, and `v vet -u` where applicable.
- [ ] **8.3 `.github/workflows/mega-linter.yml`** (recommended, paired with `.mega-linter.yml`, `APPLY_FIXES: none`, `permissions: contents: read`).

---

## 9. GitHub Metadata, Governance Rulesets, Security & Portal

- [ ] **9.1 Ruleset `main-branch-governance`** active on `main` (require PR, strict status checks `Danger PR checks`, `CI Gate`, `V Lint Gate` — or `Docs Check` on `vtl`).
- [ ] **9.2 Private Vulnerability Reporting (PVR)** enabled (`true`) on GitHub.
- [ ] **9.3 Repository Metadata:**
  - Accurate `description`.
  - `homepage` set to `https://vlang-science.github.io/<repo>/` (or `https://vlang-science.github.io/` for portal/`.github`).
  - Curated `topics` including `v`, `vlang`, `scientific-computing`, plus domain-specific tags.
- [ ] **9.4 Standard GitHub Labels:** Consistent labels (`bug`, `documentation`, `enhancement`, `good first issue`, `help wanted`, `duplicate`, `invalid`, `question`, `wontfix`, `ci`, `performance`, `dependencies`, `github_actions`, `security`, `accessibility`).
- [ ] **9.5 GitHub Project & Astro Portal Integration:** Linked to org Project `#1`–`#8` and documented on `https://vlang-science.github.io/<repo>/` with honest maturity badge and verified SVG/PNG logo.

---

## 10. Validated Domain-Specific Exceptions (Non-Overridable)

| Repository | Validated Exception | Rationale |
|---|---|---|
| **`vpqc`** | `dependencies: []`, `libcrypto_count=0`, `tools/check_isolation.vsh`, `tools/verify_cryptography.py`, `experimental`/`draft` isolation of `hpke`/`hybrid`/`envelope`, `docs/EXPERT_REVIEW_GATE.md` | Strict cryptographic TCB isolation (`ADR-004`, `ADR-009`). |
| **`langchainv`** | Public doc auditor lives at `scripts/audit_public_docs.vsh` instead of `tools/audit_public_docs.vsh` | `langchainv/tools/` is an existing V module package (`ADR-006`). |
| **`science-mcp`** | `v.mod` `name: 'science_mcp'`, documented `~/.vmodules/science_mcp -> ~/.vmodules/science-mcp` symlink, zero default `run_shell` / `eval_v_code` | V module identifiers disallow `-`; safety boundary (`ADR-008`). |
| **`studio`** | Default `SandboxPolicy` (`allow_shell=false`, `allow_network=false`, `allow_arbitrary_codegen=false`), zero `vpqc` runtime secret dependencies | Public/notebook execution safety (`ADR-008`). |
| **`vsim`** | Default `DeploymentMode.simulation_only`, paired `hardware_d_` / `hardware_notd_vsim_allow_hardware_actuation.v` | Physical robotics actuation safety (`ADR-008`). |
| **`vsl` / `vtl`** | Legacy `static/<repo>-logo.svg` paths preserved alongside `assets/` standardization; `vtl` uses `docs-check.yml` (`Docs Check`) and `tools/check_paired_release.py` | Backwards compatibility with external links and lockstep `vsl`↔`vtl` release gating. |
| **`.github` / `vlang-science.github.io`** | Non-V-module repos exempt from `v.mod`, `bin/test`, `audit_public_docs.vsh`, and `v-lint.yml`; Portal requires `npm run build`, `check:links`, `check:browser` (light+dark WCAG 2.2 AA). | Different artifact type (org profile/templates vs Astro 5 website). |
