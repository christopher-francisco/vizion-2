---
id: TASK-33
title: Move test output out of the chezmoi source dir
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - test-suite
  - setup
dependencies: []
ordinal: 28000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
chezmoi merges every `.chezmoidata/` in the source tree, including the copies under `test/out/<run>/…/src/`, which override the real one (stale package lists on this Mac; `.chezmoiignore` does not stop it). Move test output out of the source dir (T1.4)
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-16. Found adding task 34 (`chezmoi --debug data` listed the `test/out` reads). Results now go to `~/.cache/vizion-2-test/out/<timestamp>/`; `test/.gitignore` dropped; new host check (T2.4) fails on any `.chezmoidata` outside the root (mutation-checked with a planted copy). Host suite: 76 passed. Host `chezmoi data` now shows the 6 personal casks
<!-- SECTION:FINAL_SUMMARY:END -->
