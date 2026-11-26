---
id: TASK-15
title: Port remaining dotfiles and `~/.config` directories
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - setup
  - shell
dependencies: []
ordinal: 14000
---

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. Karabiner as a symlinked folder (`linked/karabiner`, ignore `automatic_backups/`); drop vendored tmux plugins and plug.vim; `.zshrc.aliases` merge per design "Shell" section (incl. `nvim-legacy` alias from task 6); chezmoi-managed `~/.tool-versions`. Added `dot_zprofile` (brew shellenv). `~/.gitignore` merged into `~/.config/git/ignore`. Karabiner = master per design (live machine runs `lazyvim`'s)
<!-- SECTION:FINAL_SUMMARY:END -->
