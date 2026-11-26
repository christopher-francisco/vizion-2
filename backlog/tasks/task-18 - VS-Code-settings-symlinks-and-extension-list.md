---
id: TASK-18
title: 'VS Code: settings symlinks and extension list'
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - vscode
dependencies: []
ordinal: 17000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
VS Code: symlink `settings.json`/`keybindings.json`, rebuild + prune extension list from `code --list-extensions`, extension install script
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. Write-through verified (UI change landed in the link target, same inode). Settings from this Mac minus the dead Jenkins keys (incl. a token) and Live Share; 10 extensions (dropped Solarized, Live Share). Verify VS Code writes through the symlink; Settings Sync stays off
<!-- SECTION:FINAL_SUMMARY:END -->
