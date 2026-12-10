# Security Policy

## Supported Versions

Security fixes across **Vlang Science** (`https://github.com/vlang-science`) are prepared for the latest released version and the `main` branch of each repository (`vsl`, `vtl`, `vql`, and `vpqc`). Older releases do not generally receive backported security patches.

## Reporting a Vulnerability

Please **do not** report suspected security vulnerabilities in public GitHub issues, discussions, or pull requests.

Instead, use GitHub's **Private Vulnerability Reporting** feature on the affected repository:

- **VSL (`vlang-science/vsl`):** <https://github.com/vlang-science/vsl/security/advisories/new>
- **VTL (`vlang-science/vtl`):** <https://github.com/vlang-science/vtl/security/advisories/new>
- **VQL (`vlang-science/vql`):** <https://github.com/vlang-science/vql/security/advisories/new>
- **VPQC (`vlang-science/vpqc`):** <https://github.com/vlang-science/vpqc/security/advisories/new>

When submitting a report, please include:

- The affected repository, version or commit SHA, and build flags (e.g., default Pure-V CPU, `-d vsl_lapack_lapacke`, `-d cuda`, `-d vulkan`, `-d vpqc_slhdsa_openssl`)
- Clear reproduction steps or a minimal proof of concept
- Potential security or memory-safety impact (for example, timing side-channels, invalid modulus/key acceptance, RNG misuse, bounds/integer overflow, path traversal in checkpoint/archive loaders, or unsafe FFI boundaries)
- Any known workarounds or mitigations

Avoid including personal data or unrelated secrets in your report. Maintainers target acknowledgement within **48 hours** for `vpqc` cryptographic reports, coordinate fixes and CVE requests privately via GitHub Security Advisories, and disclose resolutions responsibly alongside patched releases.
