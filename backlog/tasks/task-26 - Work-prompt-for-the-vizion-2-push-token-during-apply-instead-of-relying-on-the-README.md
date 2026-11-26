---
id: TASK-26
title: >-
  Work: prompt for the vizion-2 push token during apply instead of relying on
  the README
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - git
  - work
dependencies: []
ordinal: 23000
---

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. `run_after_55-work-push-token` (work only, empty on personal): while the Keychain item is missing, prints the GitHub steps and waits; Enter → `security add-generic-password` (re-asks on a mismatched retype), `s` → skip; no TTY → prints only; never fails the apply. Tested the work render in a pty: skip, store, mismatch then store, already stored (silent), no terminal; dummy items deleted. Not yet run on the real laptop
<!-- SECTION:FINAL_SUMMARY:END -->
