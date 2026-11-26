---
id: TASK-17
title: GitHub access via gh (drop hub)
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - git
dependencies: []
ordinal: 16000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
GitHub access via `gh`: login for github.com (+ enterprise on work), `gh auth setup-git`, HTTPS protocol; drop hub, `HUB_PROTOCOL`, `setGithubVersion`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. Helper entries in `dot_gitconfig.tmpl` instead of `gh auth setup-git`; new first-run answer `github.enterpriseHost`; `run_once_after_50-gh-auth` logs in per host, ignoring token env vars. Checked helper per URL with `git config --get-urlmatch` and the script against a stub gh; real `gh auth login` not run. This Mac is only logged in via `GITHUB_TOKEN` from `~/.zshrc.tokens`
<!-- SECTION:FINAL_SUMMARY:END -->
