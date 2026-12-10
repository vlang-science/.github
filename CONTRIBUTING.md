# Contributing to Vlang Science

Thank you for your interest in contributing to **Vlang Science** (`https://github.com/vlang-science`)! These guidelines apply across our repositories — including [`vlang-science/vsl`](https://github.com/vlang-science/vsl), [`vlang-science/vtl`](https://github.com/vlang-science/vtl), [`vlang-science/vql`](https://github.com/vlang-science/vql), and [`vlang-science/vpqc`](https://github.com/vlang-science/vpqc) — and complement each repository's local `CONTRIBUTING.md` and `AGENTS.md`.

---

## 1. Issue-First Policy (Enforced by DangerJS)

**Every feature, refactor, API addition, or bug fix must be linked to an existing GitHub issue.**

1. Check our organization projects before opening a new issue:
   - [Vlang ML Roadmap (Project #1)](https://github.com/orgs/vlang-science/projects/1)
   - [VSL Scientific Computing & Numerics (Project #2)](https://github.com/orgs/vlang-science/projects/2)
   - [VTL Core, NumPy Parity & Tooling (Project #3)](https://github.com/orgs/vlang-science/projects/3)
   - [VQL Quantum Computing & QEC (Project #4)](https://github.com/orgs/vlang-science/projects/4)
   - [VPQC Post-Quantum Cryptography & Security (Project #5)](https://github.com/orgs/vlang-science/projects/5)
2. If no matching issue exists, open one in the target repository (`vsl`, `vtl`, `vql`, or `vpqc`) using its issue templates so maintainers can align on scope, API design, and module placement.
3. **DangerJS Enforcement:** Every pull request description must contain a closing or reference keyword followed by an issue reference, for example:
   - `Closes #123`
   - `Fixes #123`
   - `Resolves #123`
   - `Refs #123`
   - `Part of #123`
   - `vlang-science/vsl#123` or a full GitHub issue URL

   Bare `#123` references, issue numbers in PR titles only, or references inside HTML comments (`<!-- ... -->`) do not satisfy the check. Newly opened pull requests without a valid linked issue are **automatically closed** with instructions on how to open or reference an issue (automated dependency bots such as `dependabot[bot]` are exempt), and any PR missing a valid link also fails the `Danger PR checks` CI gate.

---

## 2. Clean Module Placement & Repository Boundaries

- **VSL (`vlang-science/vsl`)** owns numerical computing, linear algebra, statistics, probability distributions, special functions, solvers, plotting, and low-level accelerator backends (`cuda/`, `vulkan/`, `vcl/`, `compute/`).
- **VTL (`vlang-science/vtl`)** owns N-dimensional tensors, reverse-mode autograd, neural networks (`nn/`), losses, optimizers, datasets, and `.npy`/`.npz` I/O.
- **VQL (`vlang-science/vql`)** owns Pure-V quantum circuits (`core/`), OOM-guarded simulators (`sim/`), QIS metrics (`qis/`), quantum algorithms (`algo/`), and QEC codes/decoders (`qec/`) with `dependencies: []`.
- **VPQC (`vlang-science/vpqc`)** owns Pure-V NIST post-quantum cryptography (`mlkem/`, `mldsa/`, `slhdsa/`, `hybrid/`, `envelope/`, `codec/`, `subtle/`, `migration/`) under strict cryptographic isolation (`dependencies: []` — **never** import `vsl`, `vtl`, or `vql`).
- **Do not create new top-level directories or nested `v.mod` submodules** unless explicitly approved in the linked issue. Place new functionality inside the canonical module where it belongs.
- Keep conditional backend or FFI code (`_d_<flag>.v`) paired with matching `_notd_<flag>.v` stubs so default pure-V CPU builds always compile.

---

## 3. Coding, Documentation & Testing Standards

### Formatting (`v fmt`)
All V files must be formatted cleanly before committing:

```bash
v fmt -w <changed_files>
v fmt -verify <changed_files>
```

### Public Doc Comments
Every public symbol (`pub fn`, `pub struct`, `pub interface`, `pub enum`, `pub type`, `pub const`) outside tests, examples, benchmarks, and C bindings must have an immediate `//` doc comment directly above its declaration (skipping `@[...]` attributes):

```bash
python3 tools/audit_public_docs.py --summary
# Expected: missing_public_docs=0
```

### Tests
- Place unit tests next to the module (`*_test.v`) or in the repository's `tests/` directory.
- Use tolerance-based assertions for floating-point results.
- Never chain multiple `or { return }` blocks inside one `fn test_*` function; write one focused test function per failure mode so assertions cannot be silently skipped.
- For memory-safe local V verification on Linux, run one `v` command at a time after checking `pgrep -a -x v`:

```bash
systemd-run --user --scope --quiet \
  -p MemoryMax=2G -p MemorySwapMax=0 -p CPUQuota=150% \
  /usr/bin/env VJOBS=1 v -no-parallel -cc gcc test <package>
```

---

## 4. Pull Request Workflow

1. Fork the target repository (`vsl`, `vtl`, `vql`, or `vpqc`) and branch from an up-to-date `main`.
2. Write commits, PR titles, PR descriptions, and documentation in **English**.
3. Keep PRs focused on a single issue and include test coverage for all `.v` changes.
4. Fill out the PR template completely and ensure all required status checks (`Danger PR checks`, CI gates, lint/doc checks) pass before requesting review.
