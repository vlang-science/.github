# Security Policy

## Supported Versions

Security fixes across **Vlang Science** (`https://github.com/vlang-science`) are prepared for the latest released version and the `main` branch of each active repository (`vsl`, `vtl`, `vql`, `vpqc`, `langchainv`, and upcoming Wave 2/3 repositories `vdl`, `vsciml`, `studio`, `science-mcp`, `vsim`). Older releases do not generally receive backported security patches.

## Reporting a Vulnerability

Please **do not** report suspected security vulnerabilities in public GitHub issues, discussions, or pull requests.

Instead, use GitHub's **Private Vulnerability Reporting** feature on the affected repository:

- **VSL (`vlang-science/vsl`):** <https://github.com/vlang-science/vsl/security/advisories/new>
- **VTL (`vlang-science/vtl`):** <https://github.com/vlang-science/vtl/security/advisories/new>
- **VQL (`vlang-science/vql`):** <https://github.com/vlang-science/vql/security/advisories/new>
- **VPQC (`vlang-science/vpqc`):** <https://github.com/vlang-science/vpqc/security/advisories/new>
- **LangChainV (`vlang-science/langchainv`):** <https://github.com/vlang-science/langchainv/security/advisories/new>
- **Upcoming Wave 2/3 Repos (`vdl`, `vsciml`, `studio`, `science-mcp`, `vsim`):** Private Vulnerability Reporting is enabled upon repository creation.

When submitting a report, please include:

- The affected repository, version or commit SHA, and build flags (e.g., default Pure-V CPU, `-d vsl_lapack_lapacke`, `-d cuda`, `-d vulkan`, `-d vpqc_slhdsa_openssl`)
- Clear reproduction steps or a minimal proof of concept
- Potential security, cryptographic, sandbox, or physical-safety impact:
  - **`vpqc`:** timing side-channels (`dudect`), invalid modulus/key acceptance, RNG misuse, non-standardized draft combiners, `libcrypto` leakage
  - **`langchainv` / `science-mcp` / `studio`:** prompt injection bypasses, path traversal, unrestricted shell/code execution, CSRF/Origin bypasses, secret/token leakage in telemetry
  - **`vsim`:** physical hardware actuation bypasses (`SafetyInterlock` / `DeploymentMode.simulation_only`)
  - **`vsl` / `vtl` / `vdl`:** bounds/integer overflows, unsafe checkpoint/archive/Parquet/Arrow deserialization, FFI memory corruption
- Any known workarounds or mitigations

## Cryptographic & Safety Readiness Gates

- **`vpqc` Expert-Review & Default Isolation Gate:** Only NIST FIPS 203/204/205 KAT-verified primitives are standards-aligned; draft/custom constructions (`hpke` PQ suites, `hybrid`, `envelope`) must not be enabled as production defaults without explicit opt-in, and `vpqc` `v1.0.0` production readiness requires an independent external cryptographic audit.
- **Response SLA:** Maintainers target acknowledgement within **48 hours** for `vpqc`, sandbox (`studio`, `science-mcp`), AI security (`langchainv`), and physical-safety (`vsim`) reports, coordinate fixes and CVE requests privately via GitHub Security Advisories, and publish coordinated disclosures alongside patched releases.
