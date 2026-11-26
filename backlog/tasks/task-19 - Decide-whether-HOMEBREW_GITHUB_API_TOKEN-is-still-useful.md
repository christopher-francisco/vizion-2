---
id: TASK-19
title: Decide whether HOMEBREW_GITHUB_API_TOKEN is still useful
status: To Do
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - packages
  - git
dependencies: []
priority: medium
ordinal: 4000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Look at `HOMEBREW_GITHUB_API_TOKEN`: still useful? If so, `export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)` in the shell

Later. Old token revoked and `.zshrc.tokens` gone (task 23), so Homebrew runs unauthenticated until then
<!-- SECTION:DESCRIPTION:END -->
