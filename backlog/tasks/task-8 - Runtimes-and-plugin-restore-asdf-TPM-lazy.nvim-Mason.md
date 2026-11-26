---
id: TASK-8
title: Runtimes and plugin restore (asdf, TPM, lazy.nvim, Mason)
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - setup
  - neovim
  - tmux
dependencies: []
ordinal: 8000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Runtimes and plugins: asdf (`.tool-versions`), plugin restore (TPM, lazy.nvim for both configs, Mason tools)
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. No global npm, cargo, yarn, pynvim. Tested from clean in a temp home: asdf node, 8 tmux plugins, both nvim configs on locked commits, 16 Mason packages; re-run is a no-op. Workarounds: private tmux server for TPM, credential helper off, lock guard on first nvim start, headless mason-lspconfig install
<!-- SECTION:FINAL_SUMMARY:END -->
