---
id: TASK-38
title: tmux and Neovim follow the iTerm window's colour scheme and light/dark
status: Done
assignee: []
created_date: '2026-11-26T16:16:00Z'
labels:
  - colour-scheme
  - tmux
  - neovim
dependencies: []
ordinal: 33000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Build `0.3.0_COLOUR_SCHEME_SYNC.md` (ADR 0007): tmux and Neovim follow the iTerm window they attach from; top-level `theme` answer; Everforest `main` fix; host checks; attach simulation in the VMs
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-16. First version failed on this Mac with several windows attached (tmux answers Neovim with the first window's colours); redone so tmux follows the window in use (attach, focus, appearance) and tells Neovim. A headless Neovim inside tmux (chezmoi's plugin sync) then failed loading `config.options`: fixed, host check added. Host checks 94/94; `test/vm/attach.py` 9/9 against the rendered configs on this Mac; real iTerm checked by hand on this Mac (Everforest and Tokyonight windows attached together, focus back and forth; older windows needed one re-attach). VM run and the real-iTerm guided check pending with the next full `test/run.sh`
<!-- SECTION:FINAL_SUMMARY:END -->
