---
id: TASK-35
title: 'iTerm profiles: Base, theme, size layout with a per-machine default'
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - iterm
dependencies: []
ordinal: 30000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
iTerm profiles: Base → theme → size layout (Tokyonight + Everforest only, sizes tagged by monitor), one profile for light and dark, drop `THEME`, per-machine `This Mac` default. ADR 0006, `requirements/0.2.0_ITERM_PROFILES.md`
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Verified in a VM 2026-10-16, then built: generated profiles (round-trip checked against HEAD), `iTerm defaults` regular parent in the slim plist, `zz-default.json.tmpl`, first-run choice, `exact_DynamicProfiles`, `THEME` lines out of both Neovim configs, `45-iterm.sh` rewritten (81 host checks; 9 planted breaks all caught). Unattended VM suite passes (`out/20261016-130715`: 42/42, This Mac → Tokyonight 11 personal / 16 work), after fixing `test/vm.sh`'s source snapshot (it kept files deleted or renamed in the index, and their empty folders). This Mac switched 2026-10-16 (`chezmoi init` + apply, This Mac → Tokyonight 16; plist restored after iTerm's save, see task 37). Done 2026-10-16. Light/dark checked by Christopher on this Mac; the VM guided checks (This Mac size, light/dark) run with the next full `test/run.sh`
<!-- SECTION:FINAL_SUMMARY:END -->
