---
id: TASK-11
title: macOS settings script (iTerm prefs folder, terminfo, defaults)
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - setup
  - macos
dependencies: []
ordinal: 10000
---

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. `tic` both terminfo entries (`linked/iterm2/terminfo/`), iTerm prefs folder → `<source>/linked/iterm2`, other `defaults` from `.chezmoidata/macos.yaml` per group. Run against a temp `TERMINFO` and plist (real prefs untouched); twice, idempotent. Until task 16 adds the slim plist, don't apply on a real machine: iTerm would start from an empty prefs folder
<!-- SECTION:FINAL_SUMMARY:END -->
