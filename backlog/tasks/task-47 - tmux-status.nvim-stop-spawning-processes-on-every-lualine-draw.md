---
id: TASK-47
title: 'tmux-status.nvim: stop spawning processes on every lualine draw'
status: Done
assignee: []
created_date: '2026-11-26T17:33:00Z'
updated_date: '2026-11-26T20:15:00Z'
labels: []
dependencies: []
ordinal: 41000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
tmux-status.nvim spawned 8 processes per lualine redraw (~450/s while moving the cursor), exhausting file descriptors: lualine 'Failed to refresh statusline: EMFILE'. Poll tmux on a timer instead; bump both nvim locks (legacy bump also fixes the old ColorScheme 'bg' crash).
<!-- SECTION:DESCRIPTION:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Cause: utils/tmux.lua spawned a process in every getter on every draw (8/redraw, ~450/s on CursorMoved); with a slow tmux, pipes hit the fd limit -> 'lualine: Failed to refresh statusline: EMFILE' raised from show() as cond (not pcalled by lualine). Different from the task-39 ColorScheme 'bg' crash (screenshots from another session), which a04aabe fixed and legacy still pinned.
Fix: plugin 948a41d (timer poll 1 s, battery 60 s, os.date, in-flight guard, pcall, nil-safe getters). Both locks bumped; design doc updated.
Checked: fake-tmux harness 1,370 -> 14 processes in 3 s; ulimit -Hn 256 + 1 s tmux: no errors (was EMFILE); real tmux on a private socket: components, FocusLost/Gained hide/restore, status on after exit; nvim-legacy: :colorscheme ok, components render.
Left: push 948a41d (blocked for Claude), then commit vizion-2; VM lock check on next test/run.sh.
<!-- SECTION:NOTES:END -->
