---
id: TASK-20
title: Work-laptop push access with a fine-grained token
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - git
  - work
dependencies: []
ordinal: 18000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Work-laptop push access: create fine-grained token (vizion-2 only, Contents RW, expiry), work-only credential entry in `dot_gitconfig.tmpl`, `[git] autoCommit/autoPush` off on work, README section incl. renewal
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15 (company policy OK). Token in its own Keychain item (`security … -s vizion-2-push`), read by a work-only credential helper bound to the repo URL with `helper =` reset; not osxkeychain, which would hand the token to other github.com URLs and erase it after a rejection (tested with a dummy item; design updated). autoCommit/autoPush already off on work. README: create, store, renew. Tested on this Mac with the rendered work gitconfig: only that helper runs, other repos don't get it, dummy token rejected, real token `push --dry-run` OK; test item deleted. Left for the laptop itself: generate the token and run the `security` command
<!-- SECTION:FINAL_SUMMARY:END -->
