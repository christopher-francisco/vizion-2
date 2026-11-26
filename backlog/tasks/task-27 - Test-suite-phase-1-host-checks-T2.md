---
id: TASK-27
title: 'Test suite phase 1: host checks (T2)'
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - test-suite
dependencies: []
ordinal: 24000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Test suite phase 1: host checks (T2): fixtures, `test/run.sh --host-only`, stub-based tests for `50-gh-auth` and `55-work-push-token`; `.chezmoiignore` `test/`, gitignore `test/out/`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. 52 checks, ~15 s. First-run questions answered for real by `test/lib/init.exp` (reusable for the VMs); snapshots in `test/expected/` (`--update`). Mutation-checked: 8 deliberate breaks (TTY check, token env, skip/store paths, unknown cask, renamed group, profile default, syntax error) each caught. `50-gh-auth` now uses a `gh` already on PATH so the stub wins. shellcheck added to the `dev` group; it also lints `test/` itself (68 checks)
<!-- SECTION:FINAL_SUMMARY:END -->
