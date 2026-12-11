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
    <strong>Scientific computing, N-D tensors &amp; autograd, quantum simulation &amp; QEC, and post-quantum cryptography in pure V.</strong>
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
  </p>
  <p>
    <a href="https://github.com/orgs/vlang-science/projects/1">
      <img src="https://img.shields.io/badge/Roadmap-Vlang%20ML-38BDF8?style=flat&logo=github" alt="Vlang ML Roadmap">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/4">
      <img src="https://img.shields.io/badge/Project%20%234-VQL%20Quantum-2DD4BF?style=flat&logo=github" alt="VQL Project #4">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/5">
      <img src="https://img.shields.io/badge/Project%20%235-VPQC%20Security-34D399?style=flat&logo=github" alt="VPQC Project #5">
    </a>
    <img src="https://img.shields.io/badge/Language-V-3B82F6?style=flat" alt="Pure V">
    <img src="https://img.shields.io/badge/Backends-CPU%20%7C%20AVX2%20%7C%20CUDA%20%7C%20Vulkan%20%7C%20OpenCL-4ADE80?style=flat" alt="Backends">
    <img src="https://img.shields.io/badge/License-MIT-A78BFA?style=flat" alt="MIT License">
  </p>
  <p>
    <a href="https://vlang-science.github.io/"><strong>Portal</strong></a> ·
    <a href="https://github.com/vlang-science/vsl"><strong>VSL</strong></a> ·
    <a href="https://github.com/vlang-science/vtl"><strong>VTL</strong></a> ·
    <a href="https://github.com/vlang-science/vql"><strong>VQL</strong></a> ·
    <a href="https://github.com/vlang-science/vpqc"><strong>VPQC</strong></a> ·
    <a href="https://vlang-science.github.io/vsl/">VSL Docs</a> ·
    <a href="https://vlang-science.github.io/vtl/">VTL Docs</a> ·
    <a href="https://vlang-science.github.io/vql/">VQL Docs</a> ·
    <a href="https://vlang-science.github.io/vpqc/">VPQC Docs</a> ·
    <a href="https://vlang.io">vlang.io</a>
  </p>
</div>

---

## Core Ecosystem

**Vlang Science** (`vlang-science`) builds fast, portable, zero-dependency-by-default scientific computing, tensor ML, quantum simulation, and post-quantum cryptography libraries for the [V programming language](https://vlang.io) — with opt-in native BLAS/LAPACK, AVX2/FMA, CUDA, Vulkan, and OpenCL acceleration, and strict isolation for cryptographic code.

<table>
  <tr>
    <td align="center" width="50%" valign="top">
      <p>
        <a href="https://github.com/vlang-science/vsl">
          <img src="../assets/vsl-logo.png" width="112" height="112" alt="VSL logo">
        </a>
      </p>
      <h3><a href="https://github.com/vlang-science/vsl">vlang-science/vsl</a></h3>
      <p><strong>V Scientific Library</strong> — Numerical &amp; Accelerator Foundation</p>
      <p align="left">
        Linear algebra (<code>blas/</code>, <code>lapack/</code>, <code>la/</code>), runtime-dispatched AVX2+FMA kernels, FFT, signal &amp; N-D image processing, statistics, distributions, special functions, root finding, numerical integration, ODEs, classical ML, plotting (<code>plot/</code>), and optional CUDA / Vulkan / OpenCL (<code>vcl/</code>) backends.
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
      <p><strong>V Tensor Library</strong> — N-D Tensors, Autograd &amp; Deep Learning</p>
      <p align="left">
        NumPy-style N-dimensional <code>Tensor[T]</code>, reverse-mode &amp; functional <code>autograd</code>, PyTorch-inspired <code>nn</code> layers/models/losses/optimizers, INT8 quantization, AMP gradient scaling, sparse COO/CSR tensors, <code>.npy</code>/<code>.npz</code> I/O, datasets, and VSL-backed CPU/CUDA/Vulkan execution.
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
      <p><strong>V Quantum Library</strong> — Pure-V Quantum Simulation &amp; QEC (<code>v0.2.0</code>)</p>
      <p align="left">
        Zero-dependency Pure-V quantum circuits (<code>core/</code>, OpenQASM 2.0/3.0, Euler/KAK synthesis), OOM-guarded <code>StateVector</code>, <code>DensityMatrix</code>, Clifford <code>StabilizerTableau</code>, trajectories &amp; bounded MPS simulators (<code>sim/</code>), QIS metrics &amp; tomography (<code>qis/</code>), reference algorithms (<code>algo/</code>), and stabilizer/CSS/surface QEC codes &amp; decoders (<code>qec/</code>).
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
      <p><strong>V Post-Quantum Cryptography</strong> — Isolated NIST PQC Suite (<code>v0.2.0</code>)</p>
      <p align="left">
        Strictly isolated (<code>dependencies: []</code>) Pure-V FIPS 203 ML-KEM (<code>512</code>/<code>768</code>/<code>1024</code>), FIPS 204 ML-DSA wrapper, Pure-V FIPS 205 SLH-DSA-SHAKE-128f/128s + optional OpenSSL 3.5+ FFI, <code>X25519MLKEM768</code> &amp; <code>Ed25519+ML-DSA-65</code> hybrids, KEM-DEM authenticated envelopes, PEM/OID codecs, zeroize/subtle hygiene, and NIST IR 8547 / SP 800-227 migration auditing.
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

> **Unified Documentation Portal:** [`vlang-science/vlang-science.github.io`](https://github.com/vlang-science/vlang-science.github.io) ([vlang-science.github.io](https://vlang-science.github.io/)) publishes guides, ecosystem architecture, and generated `v doc` API references across VSL, VTL, VQL, and VPQC.

### Ecosystem Dependency DAG (`ADR-001`)

```text
               V Stdlib (crypto.*, x.crypto.*, math.*, sync.*)
                 │                       │
      ┌──────────┴──────────┐            └──────────────────────┐
      ▼                     ▼                                   ▼
vlang-science/vsl     vlang-science/vql                  vlang-science/vpqc
(dependencies: [])    (dependencies: [])                 (dependencies: [])
      │               [Pure-V core; optional             [STRICT ISOLATION:
      ▼                isolated vsl adapter]              ZERO vsl/vtl/vql deps]
vlang-science/vtl
(dependencies: ['vsl@v<version>'])
```

---

## Built with Vlang Science

- **[`james-yusuke/llama.v`](https://github.com/james-yusuke/llama.v)** (MIT) — Pure-V LLM inference CLI for GGUF v3 models (Llama, Qwen2, Qwen3, Qwen3-MoE, and Qwen3.5 Gated DeltaNet) supporting `F32`/`F16`/`Q4_0`/`Q4_1`/`Q8_0`/`Q4_K`/`Q5_K`/`Q6_K` weights on CPU (`vtl`, `vtl.la`) and Vulkan GPUs (`vtl.VulkanTensor`, `vtl.gemm_vulkan`, and `vsl.vulkan` compute pipelines on Linux & macOS MoltenVK).

---

## Roadmaps & GitHub Projects

Every issue across `vsl`, `vtl`, `vql`, and `vpqc` is organized across our public organization-wide GitHub Projects:

| Project | Focus | Scope |
|---|---|---|
| [**#1 Vlang ML Roadmap**](https://github.com/orgs/vlang-science/projects/1) | End-to-end ML & GPU readiness | Autograd, NN layers/optimizers, quantization, CUDA/Vulkan compute, datasets & ML benchmarks across `vsl` + `vtl` |
| [**#2 VSL Scientific Computing & Numerics**](https://github.com/orgs/vlang-science/projects/2) | Numerical & accelerator core | BLAS/LAPACK, linear algebra, special functions, solvers, ODEs, stats, plotting & CI/CD in `vsl` |
| [**#3 VTL Core, NumPy Parity & Tooling**](https://github.com/orgs/vlang-science/projects/3) | Tensor semantics & developer DX | Core tensor ops, NumPy/Array API parity, storage/I/O, docs & developer tooling in `vtl` |
| [**#4 VQL Quantum Computing & QEC**](https://github.com/orgs/vlang-science/projects/4) | Pure-V quantum simulation & QEC | Circuits, OOM-safe state-vector/density/Clifford/MPS simulators, QIS metrics, algorithms & QEC decoders in `vql` |
| [**#5 VPQC Post-Quantum Cryptography & Security**](https://github.com/orgs/vlang-science/projects/5) | Isolated NIST PQC & migration | FIPS 203/204/205 primitives, hybrid KEM/signatures, authenticated envelopes, zeroize hygiene & NIST IR 8547 auditing in `vpqc` |

---

## Quick Start

### Install via V

```bash
v install --git https://github.com/vlang-science/vsl
v install --git https://github.com/vlang-science/vtl
v install --git https://github.com/vlang-science/vql
v install --git https://github.com/vlang-science/vpqc
```

### Scientific Computing with VSL

```v ignore
import vsl.la

fn main() {
	mut a := la.Matrix.new[f64](2, 2)
	a.set(0, 0, 2.0)
	a.set(0, 1, 1.0)
	a.set(1, 0, 1.0)
	a.set(1, 1, 3.0)
	println(a)
}
```

### Tensors & Autograd with VTL

```v ignore
import vtl
import vtl.autograd

fn main() {
	mut ctx := autograd.ctx[f64]()
	x := ctx.variable(vtl.from_array([1.0, 2.0, 3.0, 4.0], [2, 2])!)
	y := x.multiply(x)!
	println(y.value)
}
```

### Quantum Simulation with VQL (`v0.2.0`)

```v ignore
import vql.algo
import vql.sim

fn main() {
	circ := algo.bell_pair(0, 1)!
	sv := sim.simulate_statevector(circ, sim.SimulationConfig{})!
	println(sv.probabilities()) // [0.5, 0.0, 0.0, 0.5]
}
```

### Post-Quantum Key Exchange with VPQC (`v0.2.0`)

```v ignore
import vpqc.mlkem
import vpqc.subtle

fn main() {
	ek, mut dk := mlkem.keygen(.ml_kem_768)!
	defer { dk.zeroize() }
	ct, mut ss_alice := mlkem.encaps(&ek)!
	defer { subtle.zeroize(mut ss_alice) }
	mut ss_bob := mlkem.decaps(&dk, ct)!
	defer { subtle.zeroize(mut ss_bob) }
	assert ss_alice == ss_bob
}
```

---

## Community Acknowledgements

**Vlang Science** builds independently under the MIT License and gratefully acknowledges prior open-source work in the V and cryptographic communities (each remaining an independent external project under its own ownership and license):

- **[`rroblf01/vqubit`](https://github.com/rroblf01/vqubit)** & **[`rroblf01/vcraft`](https://github.com/rroblf01/vcraft)** (MIT) — Pioneered Cirq-compatible Python extensions, Clifford tableau simulation, and KAK decomposition tooling in V+CPython workflows.
- **[`bstnbuck/V-crypto`](https://github.com/bstnbuck/V-crypto)** (MIT) — Pioneered pure-V classic symmetric ciphers, block modes, and hash primitives.
- **Upstream V Standard Library Contributors** — Authors and maintainers of `x.crypto.mldsa` (ported from Go's BSD-3 `crypto/internal/fips140/mldsa`), `x.crypto.slhdsa` (MIT), `x.crypto.curve25519` (MIT), and `crypto.*`.

---

## Contributing & Governance

We welcome contributions from the V, scientific computing, machine learning, quantum, and security communities!

1. **Issue-First Policy (Enforced by DangerJS & Auto-Close):** Open or claim an existing issue before submitting a pull request. Every PR description must explicitly link an issue (`Closes #123`, `Fixes #123`, `Resolves #123`, `Refs #123`, or `Part of #123`); newly opened PRs without a linked issue are automatically closed (exempting bots such as `dependabot[bot]`).
2. **Architectural Cohesion & Isolation:** Extend canonical existing modules documented in each repository's `AGENTS.md` and `docs/ARCHITECTURE.md`. Never introduce `vsl`, `vtl`, or `vql` dependencies into `vpqc`.
3. **Quality Gates:** Format with `v fmt`, document every public symbol (`tools/audit_public_docs.py`), add focused `*_test.v` coverage, and back performance claims with reproducible `-prod` benchmarks.

Read our organization-wide standards:
- [Contributing Guide](../CONTRIBUTING.md) · [Brand Assets](../ASSETS.md) · [Code of Conduct](../CODE_OF_CONDUCT.md) · [Security Policy](../SECURITY.md) · [Support Guide](../SUPPORT.md)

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
