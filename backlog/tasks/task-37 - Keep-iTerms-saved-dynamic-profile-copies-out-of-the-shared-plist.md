---
id: TASK-37
title: Keep iTerm's saved dynamic profile copies out of the shared plist
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - iterm
  - git
dependencies: []
ordinal: 32000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
iTerm saves a resolved copy of every dynamic profile into the shared plist's `New Bookmarks` whenever it saves its settings (seen 2026-10-16 on this Mac: restarting before `chezmoi apply` left the default `This Mac` missing, iTerm fell back to `iTerm defaults`, saved, and the plist grew by ~12k lines). Find out when iTerm saves (only when a setting changes?), and keep the plist slim (`test/host/45-iterm.sh` already fails when `New Bookmarks` holds more than `iTerm defaults`); README step to restore it
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Also: after a pull that adds a first-run question, an existing machine needs `chezmoi update --init` (pull, re-ask only the new questions, apply); a plain `chezmoi update` stops at the first template that needs the answer. README says so since task 38. Found 2026-10-16 (iTerm source + this Mac): on quit iTerm saves if a non-dynamic setting changed (it compares without dynamic profiles), and a save writes the whole local domain, dynamic profiles included. Fixed with a git clean filter (ADR 0008, `requirements/0.5.0_ITERM_PLIST_CLEAN.md`): `bin/iterm-plist-clean.sh`, set up by the macOS settings script; stored plist converted to plutil's layout; host checks added (99 pass); README troubleshooting step. Save mode kept "when quitting" (automatic overwrites a pulled plist without asking); an apply now says to restart iTerm when the plist changed since iTerm started (`run_after_35-iterm-restart`), and the macOS script's comment on `defaults write` vs iTerm is corrected. Done 2026-10-16. The VM check (filter set up) runs with the next full `test/run.sh`
<!-- SECTION:FINAL_SUMMARY:END -->
