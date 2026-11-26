---
id: TASK-6
title: 'Port Neovim: LazyVim config and nvim-legacy'
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - neovim
dependencies: []
ordinal: 6000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Port Neovim: LazyVim config (branch `lazyvim`) → `dot_config/nvim`, master's config → `dot_config/nvim-legacy` (copied files), each `lazy-lock.json` symlinked from `linked/`, `nvim-legacy` alias
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. Legacy from local master incl. unpushed WIP 1655940. lazy.nvim verified writing through the symlink (`Lazy! update`, inode unchanged). `nvim-legacy` alias moved to task 15
<!-- SECTION:FINAL_SUMMARY:END -->
