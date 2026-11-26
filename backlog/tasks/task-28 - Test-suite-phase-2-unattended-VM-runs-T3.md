---
id: TASK-28
title: 'Test suite phase 2: unattended VM runs (T3)'
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - test-suite
dependencies: []
ordinal: 25000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Test suite phase 2: unattended VM runs (T3) for `personal` and `work` from the working tree, `assert.sh` replacing `~/.cache/vizion-2-vmtest/verify.sh` (fix tmux path and parser checks), two VMs in parallel; then retire `~/.cache/vizion-2-vmtest/`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. `test/run.sh`: 68 host + 40 VM checks pass (20 per profile), ~40 min. Re-checked task 13's numbers properly: tmux 9 personal / 8 work, nvim 40 enabled (bufferline is disabled but stays in the lock), nvim-legacy 46, Mason 15, every available parser (LazyVim still asks for `jsonc`, which nvim-treesitter dropped). Suite fixes on the way: answering the prompts reliably (keys only reach a drawn field; choice fields submit themselves), coloured Homebrew/gh prompts. `~/.cache/vizion-2-vmtest/` left for Christopher to delete
<!-- SECTION:FINAL_SUMMARY:END -->
