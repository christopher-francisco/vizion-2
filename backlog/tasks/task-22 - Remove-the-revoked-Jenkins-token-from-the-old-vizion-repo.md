---
id: TASK-22
title: Remove the revoked Jenkins token from the old vizion repo
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - git
dependencies: []
ordinal: 19000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Remove the revoked Jenkins token and company Jenkins URLs from the public vizion repo (find it with `git log --all -S jenkins.pipeline.linter` in the old repo): delete the branch or make the repo private, before archiving
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15 by making the repo private (no history rewrite); the token was already revoked. Found during task 18
<!-- SECTION:FINAL_SUMMARY:END -->
