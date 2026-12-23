# Release, Versioning & VPM Compatibility Policy

**Applies To:** All `vlang-science` repositories

---

## 1. Semantic Versioning & Release Cadence

All repositories follow **SemVer 2.0.0**:

| Repository Group | Cadence | Notes |
|---|---|---|
| `vsl` ↔ `vtl` | **Paired Lockstep Releases** | `vtl/v.mod` pins exact `vsl@v<version>`; verified via `vtl/tools/check_paired_release.py` |
| `vql` | Independent SemVer | `dependencies: []` |
| `vpqc` | Independent SemVer + Immediate Security Patches | `dependencies: []`; `v1.0.0` gated on independent external cryptographic review |
| `langchainv` | Independent SemVer (`v0.2.0+` under `vlang-science`) | Core `dependencies: []` |
| `vdl`, `vsciml`, `vsim`, `studio`, `science-mcp` | Independent SemVer (`v0.1.0+`) | Explicit acyclic `@v<tag>` pins in `v.mod` |

## 2. V `0.5.3+` Module Naming & VPM Compatibility

1. Every library `v.mod` MUST declare a flat, lowercase, identifier-safe `name`, `license: 'MIT'`, and canonical `repo_url: 'https://github.com/vlang-science/<repo>'`:
   - `vsl`, `vtl`, `vql`, `vpqc`, `langchainv`, `vdl`, `vsciml`, `studio`, `science_mcp` (`vlang-science/science-mcp`), `vsim`.
2. Because V module names cannot contain `-`, `vlang-science/science-mcp` uses `name: 'science_mcp'` in `v.mod` and documents `ln -sfn ~/.vmodules/science-mcp ~/.vmodules/science_mcp` for local clones.
3. Install via `v install https://github.com/vlang-science/<repo>` (or `v install --git https://github.com/vlang-science/<repo>`).

## 3. Mandatory Pre-Release Gate

A release tag (`vX.Y.Z`) MAY ONLY be published from a green `main` branch after:
1. All CI checks (`CI Gate`, `V Lint Gate`, `Danger PR checks`) are 100% green.
2. Public documentation completeness passes (`missing_public_docs=0`).
3. `CHANGELOG.md` and `v.mod` versions/pins are synchronized.
4. Security/isolation checks pass (`vpqc`: `check_isolation.vsh`, `verify_cryptography.py`, `libcrypto_count=0`, `dudect`; `studio`/`science-mcp`/`vsim`: sandbox/interlock tests).
5. Maturity claims match verified reality (`hardware-unverified` GPU drivers and `draft/unaudited` crypto constructions disclosed transparently).
