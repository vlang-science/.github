# Vlang Science GitHub Teams & Governance

**Applies To:** All repositories and teams within the [`vlang-science`](https://github.com/vlang-science) GitHub organization.

---

## 1. Official GitHub Teams & Maintainership Matrix

Vlang Science organizes repository stewardship through scoped GitHub teams aligned with our architectural boundaries and domain expertise:

| Team | Members / Leadership | Repository Permissions | Scope |
|---|---|---|---|
| **`@vlang-science/owners`** | [`@ulises-jeremias`](https://github.com/ulises-jeremias), [`@medvednikov`](https://github.com/medvednikov) | `admin` across all repositories | Organization administration, security advisories, rulesets, releases, and cross-ecosystem governance |
| **`@vlang-science/inference-maintainers`** | [**`@james-yusuke`**](https://github.com/james-yusuke) *(Creator & Lead Maintainer of `llama.v`)*, [`@ulises-jeremias`](https://github.com/ulises-jeremias), [`@medvednikov`](https://github.com/medvednikov) | **`maintain`** on `llama.v`, `vtl`, `langchainv`; **`triage`** on `vsl`, `vlang-science.github.io` | Native LLM/multimodal GGUF inference (`llama.v`), tensor/GPU compute (`vtl`), and AI framework integration (`langchainv`) |
| **`@vlang-science/foundation-numerics`** | [`@ulises-jeremias`](https://github.com/ulises-jeremias), [`@medvednikov`](https://github.com/medvednikov), [`@metif12`](https://github.com/metif12) *(invited)* | **`maintain`** on `vsl`, `vtl` | BLAS/LAPACK, linear algebra, ODEs, signal/FFT, classical ML, autograd, and quantization kernels |
| **`@vlang-science/pqc-and-security`** | [`@ulises-jeremias`](https://github.com/ulises-jeremias), [`@medvednikov`](https://github.com/medvednikov), [`@metif12`](https://github.com/metif12) *(invited)*, [`@quaesitor-scientiam`](https://github.com/quaesitor-scientiam) *(invited)* | **`maintain`** on `vpqc`; **`triage`** on `vlang-science.github.io`, `.github` | Post-quantum cryptography (`vpqc`), constant-time verification (`dudect`/`ctgrind`), ACVP/Wycheproof vectors, and `vlib` security interoperability (`vlang/v#33305`) |
| **`@vlang-science/quantum-and-pqc`** | [`@ulises-jeremias`](https://github.com/ulises-jeremias), [`@medvednikov`](https://github.com/medvednikov), [`@metif12`](https://github.com/metif12) *(invited)* | **`maintain`** on `vql`, `vpqc` | Quantum circuits, QEC simulation/decoders (`vql`), and strictly isolated NIST post-quantum cryptography (`vpqc`) |
| **`@vlang-science/ai-and-data`** | AI engineering & SciML maintainers | `langchainv`, `vdl`, `vsciml` | Agent frameworks, RAG, columnar DataFrames/Arrow/Parquet, PINNs, Neural ODEs, and SciML |
| **`@vlang-science/dx-and-simulation`** | DX, tooling & robotics maintainers | `studio`, `science-mcp`, `vsim`, `vlang-science.github.io` | Sandboxed reactive notebooks, bounded MCP server/skills, robotics/RL simulation, and unified docs portal |

---

## 2. Project Creator Leadership & Explicit Attribution

Projects onboarded into **Vlang Science** from independent authors retain their creator's technical vision, creative direction, and explicit credit:

1. **Full Creative & Technical Leadership:** Original project creators — such as [**`@james-yusuke`**](https://github.com/james-yusuke) for [`vlang-science/llama.v`](https://github.com/vlang-science/llama.v) — serve as **Creator & Lead Maintainer** of their project, retaining authority over architecture, model/backend roadmaps, API design, and release readiness.
2. **Explicit Attribution Everywhere:** Creator identity is prominently credited in the organization profile ([`profile/README.md`](profile/README.md)), repository README, `MAINTAINERS.md`, `CITATION.cff`, and release notes.
3. **Shared Infrastructure, Zero Ownership Loss:** Onboarding into `vlang-science` provides shared CI/CD, standards checks, coordinated `vtl`/`vsl`/`langchainv` integration, and community visibility while preserving the original MIT license and creator recognition.

---

## 3. Earning Team & Maintainer Access

Vlang Science follows a transparent, merit-based progression model grounded in [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`STANDARDS_CHECKLIST.md`](STANDARDS_CHECKLIST.md):

1. **Community Contributor:**
   - Open or claim an issue before submitting pull requests (Issue-First Policy enforced by DangerJS).
   - Deliver focused, well-tested, issue-linked PRs that pass `v fmt -verify`, `missing_public_docs=0`, and CI gates.
2. **Triage Access:**
   - Awarded to regular contributors who actively reproduce bugs, help refine issues, review community PRs, and respect repository boundaries and safety rules ([`RESPONSIBLE_AI.md`](RESPONSIBLE_AI.md), [`SECURITY.md`](SECURITY.md)).
3. **Domain Maintainer (`write` / `maintain` via GitHub Team):**
   - Earned through sustained, high-quality contributions across multiple PRs or modules within a domain, sound architectural judgment (e.g., preserving `vpqc` isolation, `studio`/`science-mcp` sandbox defaults, and `vsim` simulation-only interlocks), and constructive code reviews.
   - Nominated by a repository's Lead Maintainer or existing team maintainers and approved by `@vlang-science/owners` in consultation with the Lead Maintainer.
4. **Lead Maintainer & Emeriti:**
   - Lead Maintainers steer release readiness, roadmaps, and team nominations for their repositories.
   - Maintainers stepping back transition gracefully to emeritus status in `MAINTAINERS.md` while keeping full historical attribution for their work.

---

## 4. Operational Principles

- **Least Privilege & Protected `main`:** All repositories enforce `main-branch-governance` rulesets, pull-request checks (`CI Gate`, `V Lint Gate`, `Danger PR checks`), and secret-scanning/PVR policies.
- **Security & Safety Escalation:** Suspected vulnerabilities are handled privately per [`SECURITY.md`](SECURITY.md) and coordinated with `@vlang-science/owners` and the relevant domain team (`@vlang-science/pqc-and-security` and `@vlang-science/quantum-and-pqc` for `vpqc`, `@vlang-science/dx-and-simulation` for `studio`/`science-mcp`/`vsim`).
- **Cross-Team Coordination:** Changes spanning module boundaries (such as `vtl` ↔ `llama.v` ↔ `langchainv`) are coordinated via GitHub Issues/Projects and cross-team PR reviews.
