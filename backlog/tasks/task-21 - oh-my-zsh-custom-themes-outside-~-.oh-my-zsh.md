---
id: TASK-21
title: oh-my-zsh custom themes outside ~/.oh-my-zsh
status: To Do
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - shell
dependencies: []
priority: low
ordinal: 6000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
oh-my-zsh custom themes: when needed, keep them outside `~/.oh-my-zsh` (`exact = true` deletes anything not in the archive)

Only when a custom theme is wanted. Likely fix: set `ZSH_CUSTOM` in `dot_zshrc` to a chezmoi-managed dir (e.g. `~/.config/oh-my-zsh`) and put themes in `dot_config/oh-my-zsh/themes/`; alternative: `.oh-my-zsh/custom/**` in `.chezmoiignore` (unmanaged)
<!-- SECTION:DESCRIPTION:END -->
