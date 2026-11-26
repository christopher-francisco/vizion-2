---
id: TASK-29
title: 'Test suite phase 3: guided steps (T4)'
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - test-suite
dependencies: []
ordinal: 26000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Test suite phase 3: guided steps (T4): VM window, gh device login, 1-day push token, y/n GUI checks, cleanup reminders
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-16. `test/guided.sh` + `test/vm/guided-assert.sh`, run by `test/run.sh` after each VM pair (`--unattended` skips): apply in the VM's Terminal (`open` on a `.command` file), Keychain unlocked for the SSH checks, token relayed to the VM clipboard. Real run with Christopher (`test/out/20261015-234411`): 61/63, gh device login, real push token, silent re-applies, iTerm default profile and Karabiner OK. The 2 failures were a real bug: Option+Left/Right typed `DDC` (task 32)
<!-- SECTION:FINAL_SUMMARY:END -->
