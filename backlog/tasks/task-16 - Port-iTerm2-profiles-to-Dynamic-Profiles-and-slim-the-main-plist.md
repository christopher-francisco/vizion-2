---
id: TASK-16
title: Port iTerm2 profiles to Dynamic Profiles and slim the main plist
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - iterm
dependencies: []
ordinal: 15000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Port iTerm2: convert `lazyvim` profiles to Dynamic Profiles (base + per-scheme JSON), rename duplicates, fix stale FiraCode names, slim the main plist, `GenerativeAIAllowed = false`, font casks (prefs folder = `<source>/linked/iterm2` via `PrefsCustomFolder`)
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. 16 profiles in 7 JSON files + `00-base.json` (49 shared keys, parent by GUID and name); round-trip check: 0 mismatches. Fonts mapped to v3 names read from the cask files (incl. plain FiraCode in One Dark/Solarized). Slim plist 57 → 40 keys: no AI, no profiles, no UI state, `GenerativeAIAllowed` false. `Web Browser` profile dropped. All profiles `Rewritable`, files in `linked/iterm2/DynamicProfiles/`, symlinked per file (ADR 0004; write-through and override-only rewrite tested on iTerm 3.7.3). Full profile set not loaded in iTerm yet: check on first apply / task 13 (default profile being dynamic, Ctrl+arrow key maps). ADR 0002
<!-- SECTION:FINAL_SUMMARY:END -->
