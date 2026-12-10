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
    <strong>Scientific computing, numerical foundations, N-D tensors, autograd, and GPU-accelerated machine learning in pure V.</strong>
  </p>
  <p>
    <a href="https://github.com/vlang-science/vsl/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/vsl/actions/workflows/ci.yml/badge.svg?branch=main" alt="VSL CI">
    </a>
    <a href="https://github.com/vlang-science/vtl/actions/workflows/ci.yml">
      <img src="https://github.com/vlang-science/vtl/actions/workflows/ci.yml/badge.svg?branch=main" alt="VTL CI">
    </a>
    <a href="https://github.com/orgs/vlang-science/projects/1">
      <img src="https://img.shields.io/badge/Roadmap-Vlang%20ML-38BDF8?style=flat&logo=github" alt="Vlang ML Roadmap">
    </a>
    <img src="https://img.shields.io/badge/Language-V-3B82F6?style=flat" alt="Pure V">
    <img src="https://img.shields.io/badge/Backends-CPU%20%7C%20AVX2%20%7C%20CUDA%20%7C%20Vulkan%20%7C%20OpenCL-4ADE80?style=flat" alt="Backends">
    <img src="https://img.shields.io/badge/License-MIT-A78BFA?style=flat" alt="MIT License">
  </p>
  <p>
    <a href="https://vlang-science.github.io/"><strong>Portal</strong></a> ·
    <a href="https://github.com/vlang-science/vsl"><strong>VSL</strong></a> ·
    <a href="https://github.com/vlang-science/vtl"><strong>VTL</strong></a> ·
    <a href="https://vlang-science.github.io/vsl/">VSL Docs</a> ·
    <a href="https://vlang-science.github.io/vtl/">VTL Docs</a> ·
    <a href="https://github.com/orgs/vlang-science/projects/1">ML Roadmap</a> ·
    <a href="https://vlang.io">vlang.io</a>
  </p>
</div>

---

## Core Ecosystem

**Vlang Science** (`vlang-science`) builds fast, portable, zero-dependency-by-default scientific computing and machine learning libraries for the [V programming language](https://vlang.io) — with opt-in native BLAS/LAPACK, AVX2/FMA, CUDA, Vulkan, and OpenCL acceleration.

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
        Linear algebra (<code>blas/</code>, <code>lapack/</code>, <code>la/</code>), runtime-dispatched AVX2+FMA kernels, FFT, statistics, distributions, special functions, root finding, numerical integration, ODEs, classical ML, plotting (<code>plot/</code>), and optional CUDA / Vulkan / OpenCL (<code>vcl/</code>) backends.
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
        NumPy-style N-dimensional <code>Tensor[T]</code>, reverse-mode <code>autograd</code>, PyTorch-inspired <code>nn</code> layers/models/losses/optimizers, INT8 quantization, AMP gradient scaling, sparse COO tensors, <code>.npy</code>/<code>.npz</code> I/O, datasets, and VSL-backed CPU/CUDA/Vulkan execution.
      </p>
      <p>
        <a href="https://vlang-science.github.io/vtl/">Docs</a> ·
        <a href="https://github.com/vlang-science/vtl/blob/main/docs/ARCHITECTURE.md">Architecture</a> ·
        <a href="https://github.com/vlang-science/vtl/tree/main/benchmarks">Benchmarks</a> ·
        <a href="https://github.com/vlang-science/vtl/releases">Releases</a>
      </p>
    </td>
  </tr>
</table>

### Layered Architecture

```text
+-------------------------------------------------------------------+
|  vlang-science/vtl                                                |
|  N-D Tensors · Autograd · Neural Networks · Datasets · NPY/NPZ    |
+-------------------------------------------------------------------+
                                 |
                                 v
+-------------------------------------------------------------------+
|  vlang-science/vsl                                                |
|  BLAS/LAPACK · LA · Stats · Distributions · ODEs · CUDA · Vulkan  |
+-------------------------------------------------------------------+
                                 |
                                 v
+-------------------------------------------------------------------+
|  V Compiler + Pure-V / AVX2+FMA / OpenBLAS / CUDA / Vulkan        |
+-------------------------------------------------------------------+
```

---

## Built with Vlang Science

- **[`james-yusuke/llama.v`](https://github.com/james-yusuke/llama.v)** (MIT) — Pure-V LLM inference CLI for GGUF v3 models (Llama, Qwen2, Qwen3, Qwen3-MoE, and Qwen3.5 Gated DeltaNet) supporting `F32`/`F16`/`Q4_0`/`Q4_1`/`Q8_0`/`Q4_K`/`Q5_K`/`Q6_K` weights on CPU (`vtl`, `vtl.la`) and Vulkan GPUs (`vtl.VulkanTensor`, `vtl.gemm_vulkan`, and `vsl.vulkan` compute pipelines on Linux & macOS MoltenVK).

---

## Roadmaps & GitHub Projects

Every issue across `vsl` and `vtl` is organized across our public organization-wide GitHub Projects:

| Project | Focus | Scope |
|---|---|---|
| [**#1 Vlang ML Roadmap**](https://github.com/orgs/vlang-science/projects/1) | End-to-end ML & GPU readiness | Autograd, NN layers/optimizers, quantization, CUDA/Vulkan compute, datasets & ML benchmarks across `vsl` + `vtl` |
| [**#2 VSL Scientific Computing & Numerics**](https://github.com/orgs/vlang-science/projects/2) | Numerical & accelerator core | BLAS/LAPACK, linear algebra, special functions, solvers, ODEs, stats, plotting & CI/CD in `vsl` |
| [**#3 VTL Core, NumPy Parity & Tooling**](https://github.com/orgs/vlang-science/projects/3) | Tensor semantics & developer DX | Core tensor ops, NumPy/Array API parity, storage/I/O, docs & developer tooling in `vtl` |

---

## Quick Start

### Install via V

```bash
v install --git https://github.com/vlang-science/vsl
v install --git https://github.com/vlang-science/vtl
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
	y := x.mul(x)!
	println(y.value)
}
```

---

## Contributing & Governance

We welcome contributions from the V, scientific computing, and machine learning communities!

1. **Issue-First Policy (Enforced by DangerJS & Auto-Close):** Open or claim an existing issue before submitting a pull request. Every PR description must explicitly link an issue (`Closes #123`, `Fixes #123`, `Resolves #123`, `Refs #123`, or `Part of #123`); newly opened PRs without a linked issue are automatically closed (exempting bots such as `dependabot[bot]`).
2. **Architectural Cohesion:** Extend canonical existing modules documented in each repository's `AGENTS.md` and `docs/ARCHITECTURE.md` rather than introducing unapproved top-level directories.
3. **Quality Gates:** Format with `v fmt`, document every public symbol (`tools/audit_public_docs.py`), add focused `*_test.v` coverage, and back performance claims with reproducible `-prod` benchmarks.

Read our organization-wide standards:
- [Contributing Guide](../CONTRIBUTING.md) · [Brand Assets](../ASSETS.md) · [Code of Conduct](../CODE_OF_CONDUCT.md) · [Security Policy](../SECURITY.md) · [Support Guide](../SUPPORT.md)
