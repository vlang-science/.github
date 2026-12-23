# Reusable Repository Standards Templates

Canonical templates extracted from `vlang-science/vsl` and `vlang-science/vtl` for provisioning and auditing Vlang Science repositories (`STANDARDS_CHECKLIST.md`).

## Usage

1. Copy the root configuration files (`editorconfig` -> `.editorconfig`, `gitattributes` -> `.gitattributes`, `gitignore` -> `.gitignore`, `markdownlint.json` -> `.markdownlint.json`, `shellcheckrc` -> `.shellcheckrc`, `devskim.json` -> `.devskim.json`, `mega-linter.yml` -> `.mega-linter.yml`, `Makefile`, `CITATION.cff`).
2. Copy `audit_public_docs.vsh` into `tools/audit_public_docs.vsh` (or `scripts/audit_public_docs.vsh` if `tools/` is a V package).
3. Copy `danger/` into `.github/danger/` (plus `dangerfile.js` at repo root and a committed `package-lock.json`), updating `repoName` and `knownTopLevelDirs`.
4. Copy `workflows/{danger.yml,v-lint.yml,mega-linter.yml,ci-template.yml}` into `.github/workflows/`, replacing `<REPO_NAME>` / `<VMOD_DIR>` placeholders and adding pinned sibling `vlang-science/*` checkouts.
5. Verify compliance with:

```bash
v run tools/check_repo_standards.vsh --repo /path/to/repo --github --run-local-gates --strict
```
