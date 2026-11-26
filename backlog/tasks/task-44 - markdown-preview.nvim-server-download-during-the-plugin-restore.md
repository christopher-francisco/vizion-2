---
id: TASK-44
title: markdown-preview.nvim server download during the plugin restore
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - neovim
  - setup
dependencies: []
ordinal: 39000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
markdown-preview.nvim failed ("needs tslib"): its build downloads the prebuilt server in a terminal job that the headless plugin restore quits before it's done, so it fell back to node without its modules. `40-plugins` now runs `mkdp#util#install_sync` and waits
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-19: binary downloaded on this Mac (v0.0.10), second run returns at once; host checks 103/103. New VM check (server downloaded and runs) to run with the next full run
<!-- SECTION:FINAL_SUMMARY:END -->
