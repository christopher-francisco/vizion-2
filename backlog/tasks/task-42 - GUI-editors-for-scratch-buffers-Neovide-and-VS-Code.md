---
id: TASK-42
title: 'GUI editors for scratch buffers: Neovide and VS Code'
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - neovim
  - vscode
  - karabiner
dependencies: []
ordinal: 37000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
GUI editors for scratch buffers: Neovide (`neovide-app`, scratch windows, `:Keep`) and VS Code (vscode-neovim, LazyVim `vscode` extra), Karabiner hotkeys Ctrl+Opt+Cmd+N / V. ADR 0010, `requirements/0.6.0_GUI_EDITORS.md`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Built 2026-10-19: host checks 103/103 (snapshots updated); headless checks on this Mac (scratch buffer, `:Keep`, file window, plain and VS Code mode without errors); applied to this Mac (nvim, neovide, extension; Karabiner live). Hotkey commands run with Karabiner's environment on this Mac (Karabiner connected, config loaded): Neovide cold start then a second window in the same app, both scratch (`nofile`, IntoneMono NF 16, first-run scheme); typed text then Cmd+W closed with no prompt; Cmd+S asked for a name, saved, became markdown; VS Code opened `Untitled-1` with vscode-neovim on Homebrew's nvim in `vscode` mode (9 plugins, no errors). Left: pressing the keys themselves, light/dark switch in Neovide, VS Code Cmd+Q restore
<!-- SECTION:FINAL_SUMMARY:END -->
