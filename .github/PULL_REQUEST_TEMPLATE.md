## Linked Issue
<!--
Required by Danger.js: a closing or reference keyword followed by an issue reference, on its own line.
Accepted: Closes|Fixes|Resolves|Refs|Part of + #123, owner/repo#123, or a full issue URL.
A bare #123 or a PR number in the title does not count. Text inside HTML comments is ignored.
-->
Closes #

## Summary
<!-- Describe what this PR changes, why it is needed, and any relevant GitHub Project (#1–#8) context. -->

## Architecture, Isolation & Safety Boundaries
- [ ] This change fits into canonical existing modules (no unnecessary new top-level directories, nested `v.mod` submodules, or circular DAG dependencies).
- [ ] V `0.5.3+` `vlib` primitives were reused where applicable before adding custom code.
- [ ] Paired `_d_*` / `_notd_*` stubs remain synchronized (if touching conditional backend/FFI code).
- [ ] Security & safety defaults preserved (`vpqc` `dependencies: []` & `libcrypto_count=0` + no unaudited crypto default; `studio`/`science-mcp` no default arbitrary exec; `vsim` simulation-only hardware interlock).

## Verification Checklist
- [ ] `v fmt -verify` passes on changed `.v` files
- [ ] Public doc audit reports `missing_public_docs=0` (`tools/audit_public_docs.vsh` or `scripts/audit_public_docs.vsh`)
- [ ] Targeted `v test` passes locally (one failure mode per `fn test_*`, no chained `or { return }` blocks)
- [ ] Documentation / examples / honest maturity labels updated where public behavior changed
