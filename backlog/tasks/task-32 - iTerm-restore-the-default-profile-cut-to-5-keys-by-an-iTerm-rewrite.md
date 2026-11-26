---
id: TASK-32
title: 'iTerm: restore the default profile cut to 5 keys by an iTerm rewrite'
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - iterm
dependencies: []
ordinal: 27000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
iTerm: the default profile `Tokyonight (Night) - 4k small` had been cut to 5 keys by an iTerm rewrite on this Mac (no parent, colours or font; swept into commit 84f3978), so fresh Macs got Option as Normal and no word jumps. Restored from e437d52 (+ `Use Separate Colors for Light and Dark Mode` false, which iTerm added) and guarded by `test/host/45-iterm.sh`. Left: verify in a VM (Option+Left/Right, colours, font) and find what makes iTerm strip a rewritable profile (ADR 0004 assumed override-only rewrites)
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
This Mac's iTerm kept the old profile in memory, so it looked fine here. Likely cause found in task 35's VM run: `Base` has no parent, so on a reload it inherits from the default profile, its own child; fixed by task 35's design (regular parent for `Base`). 2026-10-16 11:04: this Mac's iTerm rewrote `tokyonight.json` on its own with no UI edit (`- 5k` lost six keys equal to iTerm's defaults); restored with `git restore` Done 2026-10-16: Option+Left/Right checked by Christopher on another machine with the new profiles (task 35)
<!-- SECTION:FINAL_SUMMARY:END -->
