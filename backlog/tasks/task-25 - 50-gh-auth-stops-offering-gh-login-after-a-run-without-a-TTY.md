---
id: TASK-25
title: 50-gh-auth stops offering gh login after a run without a TTY
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - git
dependencies: []
ordinal: 22000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`50-gh-auth` is recorded as done after any run that skips the login (no TTY), so gh login is never offered again on that machine
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15: now `run_after_50-gh-auth` (every apply). Logged-in check is `gh auth token --hostname` (Keychain, no network, ~40 ms); no terminal → prints the command, failed login → warns; never fails the apply. Rename also re-runs it on machines that recorded the old run_once. Tested rendered for both profiles against a stub gh (logged out with/without TTY, failed login, login, already logged in; env tokens never reach gh) and against the real gh on this Mac (silent)
<!-- SECTION:FINAL_SUMMARY:END -->
