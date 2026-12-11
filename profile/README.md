<div align="center">
  <p>
    <img
      src="../assets/vlang-science-logo.png"
      width="172"
      height="172"
      alt="Vlang Science emblem"
    >
  </p>
  <h1>Vlang Science</h1>
  <p>
    <strong>Scientific computing, N-D tensors &amp; autograd, AI engineering, quantum simulation &amp; QEC, and isolated post-quantum cryptography in V.</strong>
  </p>
  <p>
    <a href="https://github.com/vlang-science/vsl/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/vsl/actions/workflows/ci.yml/badge.svg?branch=main" alt="VSL CI">
    </a>
    <a href="https://github.com/vlang-science/vtl/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/vtl/actions/workflows/ci.yml/badge.svg?branch=main" alt="VTL CI">
    </a>
    <a href="https://github.com/vlang-science/vql/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/vql/actions/workflows/ci.yml/badge.svg?branch=main" alt="VQL CI">
    </a>
    <a href="https://github.com/vlang-science/vpqc/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/vpqc/actions/workflows/ci.yml/badge.svg?branch=main" alt="VPQC CI">
    </a>
    <a href="https://github.com/vlang-science/langchainv/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/langchainv/actions/workflows/ci.yml/badge.svg?branch=main" alt="LangChainV CI">
    </a>
  </p>
  <p>
    <a href="https://github.com/orgs/vlang-science/projects/1">
      <img src="https://img.shields.io/badge/Project%20%231-Vlang%20ML-38BDF8?style=flat&logo=github" alt="Vlang ML Roadmap">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/4">
      <img src="https://img.shields.io/badge/Project%20%234-VQL%20v0.3.0-2DD4BF?style=flat&logo=github" alt="VQL Project #4">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/5">
      <img src="https://img.shields.io/badge/Project%20%235-VPQC%20v0.3.0-34D399?style=flat&logo=github" alt="VPQC Project #5">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/6">
      <img src="https://img.shields.io/badge/Project%20%236-LangChainV-60A5FA?style=flat&logo=github" alt="LangChainV Project #6">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/7">
      <img src="https://img.shields.io/badge/Project%20%237-VDL%20%26%20VSciML-A78BFA?style=flat&logo=github" alt="VDL & VSciML Project #7">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/8">
      <img src="https://img.shields.io/badge/Project%20%238-Studio%20%C2%B7%20MCP%20%C2%B7%20VSim-F59E0B?style=flat&logo=github" alt="Studio, Science MCP & VSim Project #8">
    </a>
    <img src="https://img.shields.io/badge/Language-V%200.5.3%2B-3B82F6?style=flat" alt="V 0.5.3+">
    <img src="https://img.shields.io/badge/License-MIT-A78BFA?style=flat" alt="MIT License">
  </p>
  <p>
    <a href="https://vlang-science.github.io/"><strong>Portal</strong></a> ·
    <a href="https://github.com/vlang-science/vsl"><strong>VSL</strong></a> ·
    <a href="https://github.com/vlang-science/vtl"><strong>VTL</strong></a> ·
    <a href="https://github.com/vlang-science/vql"><strong>VQL</strong></a> ·
    <a href="https://github.com/vlang-science/vpqc"><strong>VPQC</strong></a> ·
    <a href="https://github.com/vlang-science/langchainv"><strong>LangChainV</strong></a> ·
    <a href="https://vlang-science.github.io/architecture/">Architecture</a> ·
    <a href="https://vlang.io">vlang.io</a>
  </p>
</div>

---

## Core Ecosystem (Active Repositories)

**Vlang Science** (`vlang-science`) builds fast, portable, zero-mandatory-dependency-by-default scientific computing, tensor ML, AI engineering, quantum simulation, and isolated post-quantum cryptography libraries for the [V programming language](https://vlang.io) (`0.5.3+`) — with CPUID-dispatched AVX2+FMA CPU kernels, opt-in CBLAS/LAPACKE/GPU backends (where CUDA, Vulkan, and OpenCL remain `experimental` / `hardware-unverified` on local dev hardware until dedicated GPU CI), and strict minimal-TCB isolation for cryptography.

<table>
  <tr>
    <td align="center" width="50%" valign="top">
      <p>
        <a href="https://github.com/vlang-science/vsl">
          <img src="../assets/vsl-logo.png" width="112" height="112" alt="VSL logo">
        </a>
      </p>
      <h3><a href="https://github.com/vlang-science/vsl">vlang-science/vsl</a></h3>
      <p><strong>V Scientific Library</strong> — Numerical &amp; Accelerator Foundation (<code>v0.2.0-beta.6</code>)</p>
      <p align="left">
        Pure-V BLIS AVX2+FMA <code>dgemm</code>, blocked <code>dgesv</code>, sparse COO/CSR/CSC solvers, Dormand-Prince <code>RK45</code>, <code>L-BFGS</code>, PocketFFT, signal &amp; N-D image processing, special functions, distributions, classical ML (including DBSCAN/GMM &amp; multiclass calibration), plotting, and opt-in CBLAS / LAPACKE / CUDA / Vulkan / OpenCL backends.
      </p>
      <p>
        <a href="https://vlang-science.github.io/vsl/">Docs</a> ·
        <a href="https://github.com/vlang-science/vsl/blob/main/docs/ARCHITECTURE.md">Architecture</a> ·
        <a href="https://github.com/vlang-science/vsl/tree/main/benchmarks">Benchmarks</a> ·
        <a href="https://github.com/vlang-science/vsl/releases">Releases</a>
      </p>
    </td>
    <td align="center" width="50%" valign="top">
      <p>
        <a href="https://github.com/vlang-science/vtl">
          <img src="../assets/vtl-logo.png" width="112" height="112" alt="VTL logo">
        </a>
      </p>
      <h3><a href="https://github.com/vlang-science/vtl">vlang-science/vtl</a></h3>
      <p><strong>V Tensor Library</strong> — N-D Tensors, Autograd &amp; Deep Learning (<code>v0.2.0-beta.6</code>)</p>
      <p align="left">
        Zero-copy strided <code>Tensor[T]</code>, reverse-mode &amp; functional <code>autograd</code> with native <code>f32</code> AVX2 SGEMM, <code>im2col</code>+BLAS <code>Conv2D</code>, RoPE, SwiGLU, Tiled Causal SDPA + <code>KVCache</code>, Stacked/Bidirectional GRU &amp; LSTM, INT8 quantization, AMP, <code>Safetensors</code> &amp; <code>.npy</code>/<code>.npz</code> I/O, and VSL-backed execution.
      </p>
      <p>
        <a href="https://vlang-science.github.io/vtl/">Docs</a> ·
        <a href="https://github.com/vlang-science/vtl/blob/main/docs/ARCHITECTURE.md">Architecture</a> ·
        <a href="https://github.com/vlang-science/vtl/tree/main/benchmarks">Benchmarks</a> ·
        <a href="https://github.com/vlang-science/vtl/releases">Releases</a>
      </p>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%" valign="top">
      <p>
        <a href="https://github.com/vlang-science/vql">
          <img src="../assets/vql-logo.png" width="112" height="112" alt="VQL logo">
        </a>
      </p>
      <h3><a href="https://github.com/vlang-science/vql">vlang-science/vql</a></h3>
      <p><strong>V Quantum Library</strong> — Pure-V Quantum Simulation &amp; QEC (<code>v0.3.0</code>)</p>
      <p align="left">
        Zero-dependency Pure-V circuits (<code>core/</code>, OpenQASM 2.0/3.0, Euler/KAK synthesis, DAG transpiler), OOM-guarded zero-alloc <code>StateVector</code>, <code>DensityMatrix</code>, bit-packed <code>StabilizerTableau</code>, Lindblad RK4, adjoint differentiation, trajectories &amp; bounded MPS (<code>sim/</code>), QIS metrics (<code>qis/</code>), algorithms (<code>algo/</code>), and 64-shot Pauli-frame QEC + Union-Find decoder (<code>qec/</code>).
      </p>
      <p>
        <a href="https://vlang-science.github.io/vql/">Docs</a> ·
        <a href="https://github.com/vlang-science/vql/blob/main/docs/ARCHITECTURE.md">Architecture</a> ·
        <a href="https://github.com/vlang-science/vql/tree/main/benchmarks">Benchmarks</a> ·
        <a href="https://github.com/vlang-science/vql/releases">Releases</a>
      </p>
    </td>
    <td align="center" width="50%" valign="top">
      <p>
        <a href="https://github.com/vlang-science/vpqc">
          <img src="../assets/vpqc-logo.png" width="112" height="112" alt="VPQC logo">
        </a>
      </p>
      <h3><a href="https://github.com/vlang-science/vpqc">vlang-science/vpqc</a></h3>
      <p><strong>V Post-Quantum Cryptography</strong> — Isolated NIST PQC Suite (<code>v0.3.0</code>)</p>
      <p align="left">
        Strictly isolated (<code>dependencies: []</code>, <code>libcrypto_count=0</code>) Pure-V FIPS 203 ML-KEM, FIPS 204 ML-DSA wrapper, all 12/12 Pure-V FIPS 205 SLH-DSA sets (+ optional OpenSSL 3.5+ FFI), zeroize/<code>dudect</code> hygiene, and NIST IR 8547 / X.509 migration auditing. <em>Note: draft/custom PQ-HPKE, hybrid, and envelope modules are gated as <code>draft/unaudited</code> pending external expert review prior to <code>v1.0.0</code>.</em>
      </p>
      <p>
        <a href="https://vlang-science.github.io/vpqc/">Docs</a> ·
        <a href="https://github.com/vlang-science/vpqc/blob/main/docs/ARCHITECTURE.md">Architecture</a> ·
        <a href="https://github.com/vlang-science/vpqc/blob/main/SECURITY.md">Security</a> ·
        <a href="https://github.com/vlang-science/vpqc/releases">Releases</a>
      </p>
    </td>
  </tr>
</table>

### AI Engineering (`vlang-science/langchainv`)

- **[`vlang-science/langchainv`](https://github.com/vlang-science/langchainv)** (`v0.1.0`, migrating toward `v0.2.0`) — Pure-V composable LLM & AI engineering framework built with V `0.5.3` (`sync.TaskGroup`, `vlib/mcp`, `x.json2`), expanding with structured JSON Schema outputs, bounded tool calling, streaming, stateful/durable agents, hybrid RAG retrieval, MCP/A2A/OTel interop, deterministic evals, prompt-injection & path-traversal defenses, and an optional adapter for [`james-yusuke/llama.v`](https://github.com/james-yusuke/llama.v).

---

## Expanding Ecosystem — Planned / In-Progress Strategic Initiatives (#5–#9)

Tracked publicly on Projects `#7` and `#8` with strict safety defaults (`planned / in-progress` until verified `v0.1.0` releases):

| Initiative | Planned Repo | Scope & Safety Contract |
|---|---|---|
| **VDL** | `vlang-science/vdl` | Typed columnar `Series[T]`/`DataFrame` with null bitmasks, Arrow IPC, Parquet subset, lazy query pushdown, vector RAG tables, and explicit `vlib/x/dataframe`/`vsl`/`vtl` interop |
| **VSciML** | `vlang-science/vsciml` | PINNs, Neural ODEs, FNO-1D, DeepONet, SINDy, and UQ composing `vsl` (`ode`, `la`, `fft`) + `vtl` (`autograd`, `nn`) with zero duplicate engines |
| **Studio** | `vlang-science/studio` | Sandboxed reactive notebook DAG (`allow_shell=false`, zero unrestricted native exec on public web) + WCAG 2.2 AA scientific, QEC/Bloch, and read-only PQC migration visualizers |
| **Science MCP** | `vlang-science/science-mcp` | Bounded, typed MCP server (`v.mod` `name: 'science_mcp'`) built on `vlib/mcp` with zero default arbitrary shell/code execution |
| **VSim** | `vlang-science/vsim` | Rigid-body physics, PID/LQR/MPC control, and Gymnasium-style `Env`/`BatchEnv` RL with mandatory `simulation_only` hardware interlocks by default |

> **Unified Documentation Portal:** [`vlang-science/vlang-science.github.io`](https://github.com/vlang-science/vlang-science.github.io) ([vlang-science.github.io](https://vlang-science.github.io/)) publishes guides, ecosystem architecture, benchmark/security dashboards, and generated `v doc` API references.

### Ecosystem Dependency DAG

```text
                    V 0.5.3 Stdlib (crypto.*, x.crypto.*, mcp, x.dataframe, x.json2, net.http, sync.*, compress.*)
                      │               │                    │                   │
       ┌──────────────┤               │                    │                   └───────────────────────┐
       ▼              ▼               ▼                    ▼                                           ▼
  vlang-science/vsl  vql (core)  langchainv           vpqc (ISOLATED)                              llama.v (external)
  (deps: [])         (deps: [])  (deps: [] core)      (deps: [], ZERO vsl/vtl/vql/lcv;             (deps: ['vtl'])
       │                                               libcrypto_count=0 in default ldd)
       ├──────────────────┐
       ▼                  ▼
  vlang-science/vtl  vdl [planned]
  (deps: ['vsl'])    (deps: ['vsl'])
       │                  │
       ├─────────┬────────┴──────────────┐
       ▼         ▼                       ▼
  vsciml       vsim                 studio [planned]
  [planned]    [planned]            (sandboxed core; NO vpqc runtime secrets)
                                         ▲
                                         │
                                    science_mcp [planned] (vlib/mcp; bounded typed tools only)
```

---

## Built with Vlang Science

- **[`james-yusuke/llama.v`](https://github.com/james-yusuke/llama.v)** (MIT, independent external project) — Pure-V LLM inference CLI for GGUF v3 models (Llama, Qwen2, Qwen3, Qwen3-MoE, Qwen3.5 Gated DeltaNet) supporting `F32`/`F16`/`Q4_0`/`Q4_1`/`Q8_0`/`Q4_K`/`Q5_K`/`Q6_K` weights on CPU (`vtl`, `vtl.la`) and Vulkan GPUs (`vtl.VulkanTensor`, `vtl.gemm_vulkan`, `vsl.vulkan`).

---

## Roadmaps & GitHub Projects

| Project | Focus | Scope |
|---|---|---|
| [**#1 Vlang ML Roadmap**](https://github.com/orgs/vlang-science/projects/1) | End-to-end ML & GPU readiness | Autograd, NN layers/optimizers, quantization, CUDA/Vulkan/OpenCL backends, datasets & benchmarks across `vsl` + `vtl` |
| [**#2 VSL Scientific Computing & Numerics**](https://github.com/orgs/vlang-science/projects/2) | Numerical & accelerator core | BLAS/LAPACK, linear algebra, special functions, solvers, ODEs, stats, plotting & CI/CD in `vsl` |
| [**#3 VTL Core, NumPy Parity & Tooling**](https://github.com/orgs/vlang-science/projects/3) | Tensor semantics & developer DX | Core tensor ops, NumPy/Array API parity, storage/I/O, docs & developer tooling in `vtl` |
| [**#4 VQL Quantum Computing & QEC**](https://github.com/orgs/vlang-science/projects/4) | Pure-V quantum simulation & QEC | Circuits, OOM-safe state-vector/density/Clifford/MPS simulators, QIS metrics, algorithms & QEC decoders in `vql` |
| [**#5 VPQC Post-Quantum Cryptography & Security**](https://github.com/orgs/vlang-science/projects/5) | Isolated NIST PQC & standards audit | FIPS 203/204/205 primitives, standards remediation, zeroize/`dudect` hygiene & NIST IR 8547 auditing in `vpqc` |
| [**#6 LangChainV & AI Engineering**](https://github.com/orgs/vlang-science/projects/6) | Pure-V AI engineering | LangChainV migration (`v0.2.0`), structured outputs, durable agents, hybrid RAG, MCP/A2A/OTel, evals, prompt-guard, `llama.v` adapter |
| [**#7 VDL & VSciML Scientific AI**](https://github.com/orgs/vlang-science/projects/7) | DataFrames & SciML | Columnar DataFrames, Arrow IPC, Parquet subset, PINNs, Neural ODEs, FNO-1D, DeepONet, SINDy & UQ |
| [**#8 Studio, Science MCP & VSim**](https://github.com/orgs/vlang-science/projects/8) | Tooling, MCP & Physical AI | Sandboxed notebooks & WCAG 2.2 AA viz (`studio`), bounded MCP server (`science-mcp`), simulation-first robotics/RL (`vsim`) |

---

## Community Acknowledgements

**Vlang Science** builds independently under the MIT License and gratefully acknowledges prior open-source work (each remaining an independent external project under its own ownership and license):

- **[`rroblf01/vqubit`](https://github.com/rroblf01/vqubit)** & **[`rroblf01/vcraft`](https://github.com/rroblf01/vcraft)** (MIT) — Cirq-compatible Python extensions, Clifford tableau simulation, and KAK decomposition tooling in V+CPython workflows.
- **[`bstnbuck/V-crypto`](https://github.com/bstnbuck/V-crypto)** (MIT) — Pure-V classic symmetric ciphers, block modes, and hash primitives.
- **Upstream V Standard Library Contributors** — Authors and maintainers of `x.crypto.mldsa` (ported from Go's BSD-3 `crypto/internal/fips140/mldsa`), `x.crypto.slhdsa`, `x.crypto.curve25519`, `mcp`, and `crypto.*`.

---

## Contributing, Safety & Governance

1. **Issue-First Policy (Enforced by DangerJS):** Open or claim an issue before submitting a PR (`Closes #123`, `Fixes #123`, `Resolves #123`, `Refs #123`, or `Part of #123` outside HTML comments).
2. **Architectural Cohesion & Safety Gates:** Keep `vpqc` strictly isolated (`dependencies: []`, `libcrypto_count=0`; expert review required before `v1.0.0`), keep `studio` and `science-mcp` free of default arbitrary code/shell execution, and keep `vsim` simulation-only by default.
3. **Quality Gates:** Format with `v fmt`, document every public symbol (`missing_public_docs=0`), and back performance claims with reproducible `-prod` benchmarks and honest hardware disclosures.

Read our organization-wide standards:
- [Contributing Guide](../CONTRIBUTING.md) · [Responsible AI & Safety](../RESPONSIBLE_AI.md) · [Release Policy](../RELEASE_POLICY.md) · [Security Policy](../SECURITY.md) · [Brand Assets](../ASSETS.md) · [Code of Conduct](../CODE_OF_CONDUCT.md) · [Support Guide](../SUPPORT.md)

---

<div align="center">
  <p>
    <a href="https://vlang-science.github.io/vql/">
      <img
        src="../assets/schrodingers-veasel.png"
        width="164"
        height="164"
        alt="Schrödinger's Veasel peeking out of an open quantum box in |0⟩ and |1⟩ superposition"
      >
    </a>
  </p>
  <p>
    <sub>
      <strong>Schrödinger's Veasel</strong> — simultaneously in <code>|0⟩</code> and <code>|1⟩</code> until <code>vql.measure()</code> collapses the state.
      (<a href="../ASSETS.md">Brand Assets &amp; Veasel CC BY-NC 4.0 attribution</a>)
    </sub>
  </p>
</div>
