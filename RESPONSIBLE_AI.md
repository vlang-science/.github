# Responsible AI & Safety Boundaries Policy

**Applies To:** `vlang-science/langchainv`, `vlang-science/vtl`, `vlang-science/vdl`, `vlang-science/vsciml`, `vlang-science/studio`, `vlang-science/science-mcp`, `vlang-science/vsim`, and `vlang-science/vlang-science.github.io`

---

## 1. Core Principles

1. **Human Oversight & Bounded Authority:** AI agents, MCP tool servers, interactive notebooks, and robotics controllers operate under explicit developer/operator bounds—never assuming silent authority over host shells, external networks, or physical actuators.
2. **Untrusted Content Isolation:** Retrieved documents, RAG chunks, tool outputs, and user prompts are untrusted data by default.
3. **Truthful Capability & Hardware Disclosure:** Never fabricate benchmark results, advertise unverified local GPU execution (`hardware-unverified`), or market draft/unaudited cryptographic or AI safety features as production-certified.
4. **Zero Unauthorized Paid API Costs:** Tests, benchmarks, and CI runs MUST remain offline/deterministic using mocks, fakes, or small open-licensed fixtures.

## 2. Domain-Specific Safety Gates

- **LangChainV (`vlang-science/langchainv`):**
  - Enforce untrusted-content delimiter isolation and indirect prompt-injection screening (`security/prompt_guard`).
  - Enforce JSON Schema validation, bounded iteration limits, and path-traversal sanitization on tool calls.
  - Redact API keys, bearer tokens, and sensitive secrets in telemetry/OTel spans.
- **Vlang Science Studio (`vlang-science/studio`):**
  - Default `SandboxPolicy`: `allow_shell=false`, `allow_network=false`, `allow_arbitrary_codegen=false`, bounded cells/output/timeouts.
  - Public web portals (`vlang-science.github.io`) MUST NEVER expose unrestricted native V compilation or host shell execution.
  - Strictly avoid pulling `vpqc` secret-key runtime dependencies into `studio`; PQC migration visualizations consume read-only JSON summaries only.
- **Science MCP (`vlang-science/science-mcp`):**
  - Built on `vlib/mcp` exposing bounded, typed tools/resources only.
  - **Zero** `run_shell` or arbitrary `eval_v_code` tool enabled by default.
- **VSim (`vlang-science/vsim`):**
  - Defaults strictly to `DeploymentMode.simulation_only` (`MockHardwareSink`).
  - Physical actuator bridges require an explicit opt-in build flag, kinematic/torque `SafetyInterlock` checks, and a simulation `ValidationCertificate`. Unverified RL/learned controllers MUST NEVER auto-deploy to physical hardware.
- **Accessibility:** `studio` visualizations and `vlang-science.github.io` must comply with **WCAG 2.2 AA** across light and dark themes.
