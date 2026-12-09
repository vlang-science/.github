# Security Policy

## Supported Versions

Security fixes across **Vlang Science** (`https://github.com/vlang-science`) are prepared for the latest released version and the `main` branch of each repository (`vsl` and `vtl`). Older releases do not generally receive backported security patches.

## Reporting a Vulnerability

Please **do not** report suspected security vulnerabilities in public GitHub issues, discussions, or pull requests.

Instead, use GitHub's **Private Vulnerability Reporting** feature on the affected repository:

- **VSL (`vlang-science/vsl`):** <https://github.com/vlang-science/vsl/security/advisories/new>
- **VTL (`vlang-science/vtl`):** <https://github.com/vlang-science/vtl/security/advisories/new>

When submitting a report, please include:

- The affected repository, version or commit SHA, and build flags (e.g., default CPU, `-d vsl_lapack_lapacke`, `-d cuda`, `-d vulkan`)
- Clear reproduction steps or a minimal proof of concept
- Potential security or memory-safety impact (for example, bounds/integer overflow, path traversal in checkpoint/archive loaders, or unsafe FFI boundaries)
- Any known workarounds or mitigations

Avoid including personal data or unrelated secrets in your report. Maintainers will review the advisory privately, coordinate a fix and verification, and disclose the resolution responsibly.
