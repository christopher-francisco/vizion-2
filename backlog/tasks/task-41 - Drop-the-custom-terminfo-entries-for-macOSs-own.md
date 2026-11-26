---
id: TASK-41
title: Drop the custom terminfo entries for macOS's own
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - tmux
  - shell
  - iterm
dependencies: []
ordinal: 36000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Drop the custom terminfo entries (`xterm-256color-italic`, `tmux-256color`) and the `TERM` export: macOS's own entries have italics now (ADR 0009)
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Found 2026-10-19 on this Mac (15.7.4, ncurses 6.0): `/usr/share/terminfo` `xterm-256color` and `tmux-256color` have `sitm`/`ritm`, and every other capability the custom files added. iTerm's Base profile reports `xterm-256color`; zsh no longer exports `TERM` in `.zshrc.aliases` or `.zshenv` (both were overriding tmux's `tmux-256color` inside panes); tmux keeps only `Tc`. VM assert checks the system entries have italics. Done 2026-10-19: host checks 103/103; on a private tmux server panes get `tmux-256color` and pass `\e[3m` through. VM run and an italics look in real iTerm + tmux + Neovim pending with the next full `test/run.sh` / `chezmoi apply`
<!-- SECTION:FINAL_SUMMARY:END -->
