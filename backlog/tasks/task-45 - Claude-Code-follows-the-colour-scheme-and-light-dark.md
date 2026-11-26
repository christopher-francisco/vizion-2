---
id: TASK-45
title: Claude Code follows the colour scheme and light/dark
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - claude-code
  - colour-scheme
dependencies: []
ordinal: 40000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Claude Code follows the colour scheme and light/dark: Tokyonight/Everforest palettes, one rewritten custom theme (`custom:vizion`), synced by tmux's theme hook and Claude Code's `SessionStart`/`UserPromptSubmit` hooks; `settings.json` merged with a `modify_` script. ADR 0012, `requirements/0.8.0_CLAUDE_CODE_THEME.md`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Built 2026-10-25: host checks 132/132 (5 planted breaks caught); applied to this Mac (Everforest Light written outside tmux). Left: look at a restarted session, a flip at the next prompt, a tmux attach recolouring a running Claude
<!-- SECTION:FINAL_SUMMARY:END -->
