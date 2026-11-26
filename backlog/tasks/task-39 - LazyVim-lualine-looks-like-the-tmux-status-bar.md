---
id: TASK-39
title: LazyVim lualine looks like the tmux status bar
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - neovim
  - tmux
dependencies: []
ordinal: 34000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
LazyVim lualine looks like the tmux status bar (as nvim-legacy did): see-through theme from the loaded scheme (coloured mode text, no section backgrounds), tmux-status.nvim colours read from the tmux theme, active tab colour; following scheme and light/dark switches. Legacy left as is. `requirements/0.4.0_NEOVIM_STATUSLINE.md`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Built 2026-10-16: `lualine/themes/vizion.lua`, `config/status_colours.lua` (reads `~/.config/tmux/themes/<scheme>-<bg>.tmux.conf`), `StatusLine` bg cleared. Checked by hand on a private tmux server in all four scheme variants and outside tmux; host check added (95/95, mutation-checked). Done 2026-10-16: tmux-status.nvim fix pushed (a04aabe: string or `{fg,bg}` colours, `colors` as a function, highlights set at setup; backward compatible), `linked/nvim/lazy-lock.json` bumped for that plugin only. Legacy still pins the old version, whose `ColorScheme` callback crashes on legacy's string colours (bumping its lock would fix that)
<!-- SECTION:FINAL_SUMMARY:END -->
