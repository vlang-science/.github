## Linked Issue
<!--
Required by Danger.js: a closing or reference keyword followed by an issue reference, on its own line.
Accepted: Closes|Fixes|Resolves|Refs|Part of + #123, owner/repo#123, or a full issue URL.
A bare #123 or a PR number in the title does not count. Text inside HTML comments is ignored.
-->
Closes #

## Summary
<!-- Describe what this PR changes, why it is needed, and any relevant GitHub Project context. -->

## Architecture & Module Placement
- [ ] This change fits into canonical existing modules (no unnecessary new top-level directories or nested `v.mod` submodules).
- [ ] Paired `_d_*` / `_notd_*` stubs remain synchronized (if touching conditional backend code).

## Verification Checklist
- [ ] `v fmt -verify` passes on changed `.v` files
- [ ] `python3 tools/audit_public_docs.py --summary` reports `missing_public_docs=0`
- [ ] Targeted `v test` passes locally (no chained `or { return }` blocks inside a single `fn test_*`)
- [ ] Documentation / examples updated where public behavior changed
