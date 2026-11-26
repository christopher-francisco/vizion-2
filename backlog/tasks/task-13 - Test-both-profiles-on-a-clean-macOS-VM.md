---
id: TASK-13
title: Test both profiles on a clean macOS VM
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - test-suite
dependencies: []
ordinal: 12000
---

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. Tart 2.40.1, vanilla Sequoia 15.7.7 with CLT and passwordless sudo removed, one VM per profile, first run driven over a TTY with expect (`~/.cache/vizion-2-vmtest/`). Fixed: untrusted tap stopped `10-brew` (Homebrew 7 tap trust): `bat-extras` from core, tap formulae/casks rendered `trusted: true`; doubled `??` on the CrowdStrike prompt; treesitter parsers never installed (LazyVim only starts that on the bootstrap start, which quits early): `40-plugins` now installs and waits. Clean one-liner run from GitHub passes on both profiles: second apply only prints the gh notice; `chezmoi status` clean; Brewfile satisfied; asdf node 24.3.0; 8 tmux plugins; nvim 40 / nvim-legacy 46 plugins on locked commits (a timed-out clone was retried by lazy.nvim); 15/15 Mason; 36 parsers; iTerm prefs folder + 8 Dynamic Profiles files; terminfo; git identity and credential helpers per profile. gh reached the device-code prompt (no browser in VM). iTerm checked in the VM GUI: default is the dynamic `Tokyonight (Night) - 4k small`, Option+Left/Right jump by word (inherited from `Base`; task 16's "Ctrl+arrow" was Option+arrow)
<!-- SECTION:FINAL_SUMMARY:END -->
