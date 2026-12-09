<div align="center">
  <p>
    <img
      src="../assets/vlang-science-logo.png"
      width="160"
      height="160"
      alt="Vlang Science pixel-art emblem"
    >
  </p>
  <h1>Vlang Science</h1>
  <p>
    <strong>Scientific computing, numerical foundations, tensors, autograd, and machine learning in pure V.</strong>
  </p>
  <p>
    <a href="https://github.com/vlang-science/vsl">VSL (Scientific Library)</a> ·
    <a href="https://github.com/vlang-science/vtl">VTL (Tensor Library)</a> ·
    <a href="https://github.com/orgs/vlang-science/projects/1">Vlang ML Roadmap</a> ·
    <a href="https://vlang.io">vlang.io</a>
  </p>
</div>

---

## Ecosystem Overview

**Vlang Science** (`vlang-science`) is the home of core scientific computing and machine learning libraries written for the [V programming language](https://vlang.io). Our stack separates low-level numerical primitives and hardware backends from high-level tensor abstractions, automatic differentiation, and neural networks:

| Repository | Role | Highlights |
|---|---|---|
| [**vlang-science/vsl**](https://github.com/vlang-science/vsl) | **V Scientific Library (VSL)** — Numerical & accelerator foundation | Linear algebra (`blas/`, `lapack/`, `la/`), statistics, distributions, special functions, root finding, numerical integration, ODEs, plotting (`plot/`), and optional CUDA / Vulkan / OpenCL (`vcl/`) backends |
| [**vlang-science/vtl**](https://github.com/vlang-science/vtl) | **V Tensor Library (VTL)** — N-D tensors, autograd & ML | NumPy-style N-dimensional `Tensor[T]`, reverse-mode `autograd`, `nn` layers/models/losses/optimizers, `.npy`/`.npz` I/O, datasets, and VSL-backed CPU/CUDA/Vulkan compute paths |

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
|  V Compiler + C / OpenBLAS / LAPACKE / CUDA / Vulkan Runtimes     |
+-------------------------------------------------------------------+
```

---

## Roadmaps & GitHub Projects

All engineering work across `vsl` and `vtl` is tracked transparently across our organization-wide GitHub Projects:

- [**Vlang ML Roadmap (Project #1)**](https://github.com/orgs/vlang-science/projects/1) — End-to-end machine learning, autograd, neural networks, tensor ops, GPU backends, datasets, and ML benchmarks across `vsl` and `vtl`.
- [**VSL Scientific Computing & Numerics (Project #2)**](https://github.com/orgs/vlang-science/projects/2) — Core numerical computing, BLAS/LAPACK, special functions, solvers, plotting, CI/CD, and hardware backends in `vsl`.
- [**VTL Core, NumPy Parity & Tooling (Project #3)**](https://github.com/orgs/vlang-science/projects/3) — Core tensor semantics, NumPy parity functions, storage/I/O, documentation, and developer tooling in `vtl`.

---

## Quick Start

### Install from VPM / Git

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

We welcome contributions from the V and scientific computing communities!

1. **Issue-First Policy (Enforced by DangerJS):** Open or claim an existing issue before submitting a pull request. Every PR description must explicitly link an issue using a closing or reference keyword (`Closes #123`, `Fixes #123`, `Resolves #123`, `Refs #123`, or `Part of #123`).
2. **Clean Module Placement:** Extend canonical existing modules rather than introducing unapproved top-level directories or nested `v.mod` submodules.
3. **Code Quality:** Format code with `v fmt`, document every public symbol (`audit_public_docs.py`), and add focused `*_test.v` coverage.

Read our organization-wide standards:
- [Contributing Guide](../CONTRIBUTING.md)
- [Code of Conduct](../CODE_OF_CONDUCT.md)
- [Security Policy](../SECURITY.md)
- [Support Guide](../SUPPORT.md)
