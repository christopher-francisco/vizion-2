---
status: built
---

# Claude Code

## Summary

Claude Code in the terminal uses the Tokyonight or Everforest colours, light or dark, matching the iTerm window it runs in, like tmux and Neovim ([colour scheme](../systems/colour-scheme.md)). It always loads one custom theme, `custom:vizion`, whose file is rewritten when the window's scheme or appearance changes (ADR 0012). Inside tmux it switches when tmux does; outside tmux, at the next prompt. `~/.claude/settings.json` stays the machine's own; chezmoi only merges two keys into it.

## Behaviour

- **How Claude Code themes work:** custom themes are `~/.claude/themes/<slug>.json` (`name`, `base` preset, `overrides` of colour tokens), selected as `"theme": "custom:<slug>"`. Claude Code watches that folder and reloads every running session on a change (a session started before the folder existed needs one restart). A custom theme resolves to its fixed `base`, so `auto` can't pair two custom themes for light/dark: hence one file, rewritten.
- **Palettes** `~/.claude/vizion/themes/<scheme>-<dark|light>.json`: base `dark` or `light`, about 70 tokens from the same palettes as the tmux themes (`claude` = the scheme's orange; diff and message backgrounds = scheme colours laid over its background). Outside `~/.claude/themes/`, so `/theme` doesn't list them.
- **Active theme** `~/.claude/themes/vizion.json`: created once by chezmoi (`create_`, the answer's dark palette), then owned by `theme.sh`, so an apply never undoes the sync.
- **`~/.claude/vizion/theme.sh [<scheme> <dark|light>]`** copies the palette over `vizion.json` in one rename, only when it differs. Never fails, prints nothing. It picks: its arguments (from tmux's hook); else inside tmux, tmux's `@theme`; else the window's `ITERM_PROFILE` through the profile → scheme table (`This Mac`, other terminals → the `theme` answer) in the macOS appearance (`defaults read -g AppleInterfaceStyle`).
- **Triggers:** tmux's `theme.sh` calls it on every attach/focus/appearance event, before its own "already applied" check (a Claude outside tmux may have taken the file over); Claude Code's `SessionStart` and `UserPromptSubmit` hooks run it with no arguments. A `UserPromptSubmit` hook's stdout joins the conversation, hence the silence.
- **`settings.json` merge** (`modify_settings.json.tmpl`, jq, key order kept): sets `"theme": "custom:vizion"` and adds the two hooks if missing. Missing file → created; no jq yet or not JSON → left alone. Picking another theme in `/theme` lasts until the next apply.

## Code map

- `dot_claude/modify_settings.json.tmpl`, `dot_claude/themes/create_vizion.json.tmpl`, `dot_claude/vizion/executable_theme.sh.tmpl`, `dot_claude/vizion/themes/`
- `dot_config/tmux/executable_theme.sh.tmpl` (calls it), `.chezmoitemplates/colour-schemes.json` (profile table)
- `test/host/47-claude-theme.sh`: palettes per scheme × appearance on the matching base with the same tokens; created `vizion.json`; `theme.sh`'s choice in and outside tmux, with arguments, unknown scheme, silence; tmux's hook passes the window's scheme; the settings merge (keeps other keys, idempotent, missing file, non-JSON, no jq)

## Open design

- Several Claude sessions in windows of different schemes share one theme file: the last window to act wins (tmux has the same limit).
- Outside tmux a light/dark flip shows only at the next prompt: nothing runs on the flip itself.
- Claude Code outside iTerm (VS Code's terminal, Neovide) gets the `theme` answer.
