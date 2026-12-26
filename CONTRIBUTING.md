# Contributing to Vlang Science

Thank you for your interest in contributing to **Vlang Science** (`https://github.com/vlang-science`)! These guidelines apply across all active and upcoming organization repositories (`vsl`, `vtl`, `vql`, `vpqc`, `langchainv`, `vdl`, `vsciml`, `studio`, `science-mcp`, `vsim`) and complement each repository's local `CONTRIBUTING.md` and `AGENTS.md`.

---

## 1. Issue-First Policy (Enforced by DangerJS)

**Every feature, refactor, API addition, or bug fix must be linked to an existing GitHub issue.**

1. Check our organization projects before opening a new issue:
   - [Vlang ML Roadmap (Project #1)](https://github.com/orgs/vlang-science/projects/1)
   - [VSL Scientific Computing & Numerics (Project #2)](https://github.com/orgs/vlang-science/projects/2)
   - [VTL Core, NumPy Parity & Tooling (Project #3)](https://github.com/orgs/vlang-science/projects/3)
   - [VQL Quantum Computing & QEC (Project #4)](https://github.com/orgs/vlang-science/projects/4)
   - [VPQC Post-Quantum Cryptography & Security (Project #5)](https://github.com/orgs/vlang-science/projects/5)
   - [LangChainV & AI Engineering (Project #6)](https://github.com/orgs/vlang-science/projects/6)
   - [VDL & VSciML Scientific AI (Project #7)](https://github.com/orgs/vlang-science/projects/7)
   - [Studio, Science MCP & VSim (Project #8)](https://github.com/orgs/vlang-science/projects/8)
2. If no matching issue exists, open one in the target repository using its issue templates so maintainers can align on scope, API design, and module placement.
3. **DangerJS Enforcement:** Every pull request description must contain a closing or reference keyword followed by an issue reference outside HTML comments (`<!-- ... -->`), for example:
   - `Closes #123` · `Fixes #123` · `Resolves #123` · `Refs #123` · `Part of #123` · `vlang-science/vsl#123`

   Bare `#123` references or issue numbers in PR titles alone do not satisfy the check. Newly opened non-bot PRs without a valid linked issue are **automatically closed**.

---

## 2. Clean Module Placement, Stdlib Reuse & Safety Boundaries

- **Reuse V `0.5.3+` Stdlib (`vlib`):** Inspect `vlib` (`json2`, `mcp`, `simd`, `arena`, `intern`, `x.secret`, `x.lsh`, `x.httpreplay`, `x.dataframe`, `encoding.csv`, `compress.{zstd,snappy}`, `net.http`, `sync`, `crypto.*`, `x.crypto.*`) before adding external dependencies or custom parsers. Avoid the removed `json` module and use top-level `import json2` and `os.exec` instead of deprecated `os.execute`.
- **VSL (`vlang-science/vsl`):** Numerical foundations (`blas/`, `lapack/`, `la/`, `fun/`, `ode/`, `signal/`, `ndimage/`, `ml/`, `compute/`). `dependencies: []`.
- **VTL (`vlang-science/vtl`):** Strided `Tensor[T]`, `autograd/`, `nn/`, quantization, `.npy`/`.npz`/`Safetensors`, datasets (`dependencies: ['vsl@v...']`).
- **VQL (`vlang-science/vql`):** Pure-V quantum circuits, OOM-guarded simulators, QIS, algorithms, QEC (`dependencies: []` core).
- **VPQC (`vlang-science/vpqc`):** Pure-V NIST PQC (`dependencies: []`, `libcrypto_count=0` in default builds). **Never** import `vsl`, `vtl`, `vql`, `vdl`, or `langchainv` into `vpqc`. Draft/custom constructions must stay isolated behind explicit opt-in guards ([`SECURITY.md`](SECURITY.md)).
- **LangChainV (`vlang-science/langchainv`):** Pure-V AI engineering (`llms/`, `structured/`, `agents/`, `retrievers/`, `mcp/`, `a2a/`, `telemetry/`, `evals/`, `security/`). Core keeps `dependencies: []`.
- **Planned Wave 2/3 Boundaries:**
  - `vdl` (`deps: ['vsl']`) — typed columnar DataFrames, Arrow IPC, Parquet subset, lazy queries, vector tables.
  - `vsciml` (`deps: ['vsl', 'vtl']`) — PINNs, Neural ODEs, FNO, DeepONet, SINDy, UQ (zero duplicate compute engines).
  - `studio` — sandboxed execution core (`allow_shell=false`), WCAG 2.2 AA visualizations, zero direct `vpqc` secrets.
  - `science-mcp` (`v.mod` `name: 'science_mcp'`, `~/.vmodules/science_mcp -> ~/.vmodules/science-mcp`) — bounded typed tools over `vlib/mcp`, zero default arbitrary shell/code execution.
  - `vsim` (`deps: ['vsl', 'vtl']`) — rigid-body physics, control, RL, and mandatory `simulation_only` hardware interlocks by default.
- Keep conditional FFI/GPU files (`_d_<flag>.v`) paired with `_notd_<flag>.v` stubs so default pure-V CPU builds always compile.

---

## 3. Coding, Documentation & Testing Standards

### Formatting & Static Checks (`v fmt` / `v vet -u`)
```bash
v fmt -verify <changed_files>
v vet -u <changed_files>
```

### Public Doc Comments
Every public declaration (`pub fn`, `pub struct`, `pub interface`, `pub enum`, `pub type`, `pub const`) outside tests, examples, benchmarks, and C bindings must have an immediate `//` doc comment directly above it:

```bash
v run tools/audit_public_docs.vsh --summary
# Note: in langchainv, use: v run scripts/audit_public_docs.vsh --summary
# Expected: missing_public_docs=0
```

### Tests & Workstation Protection
- Write one focused `fn test_*` per failure mode (never chain `or { return }` blocks that mask assertions).
- Never incur paid API costs, download large models/datasets, or fabricate hardware verification (`hardware-unverified` GPU drivers must be labeled honestly).
- On resource-constrained Linux hosts, check `pgrep -a -x v` first and run one V command at a time from `~/.vmodules/`:

```bash
systemd-run --user --scope --quiet \
  -p MemoryMax=2G -p MemorySwapMax=0 -p CPUQuota=150% \
  /usr/bin/env VJOBS=1 v -no-parallel -cc gcc test <package>
```

---

## 4. Pull Request Workflow

1. Fork the target repository and branch from an up-to-date `main`.
2. Write commits, PR titles, PR descriptions, and documentation in **English**.
3. Keep PRs focused on a single linked issue and include tests + doc updates.
4. Fill out the PR template and ensure all required checks (`Danger PR checks`, `CI Gate`, `V Lint Gate`) pass before requesting review.
