---
status: built
---

# tmux

## Summary

tmux with prefix `C-a`, vi copy mode, TPM plugins and a minimal status bar whose colours follow the iTerm window in use ([colour scheme](../systems/colour-scheme.md)). Inside Neovim, the bar is replaced by Neovim's lualine, made to look the same ([Neovim](neovim.md)).

## Behaviour

- Config `dot_config/tmux/tmux.conf.tmpl` (rendered). Plugins (`@plugin` lines): tpm, sessionist, sensible, yank (`@yank_action copy-pipe`, so a copy doesn't scroll to the bottom), copycat, open, pain-control, better-mouse-mode, and vim-tmux-navigator. Installed by `40-plugins` into `~/.config/tmux/plugins` ([bootstrap](../setup/bootstrap.md)).
- `default-command "reattach-to-user-namespace $SHELL"`: works around tmux 3.5a + tmux-sensible not loading the zsh config.
- Terminal: `default-terminal tmux-256color` (macOS's entry has italics, ADR 0009) and `terminal-overrides ',xterm*:Tc'` for true colour.
- **CrowdStrike** (`machine.crowdstrike`, on by default for `work`): CrowdStrike flags vim-tmux-navigator's machine-wide `ps` scan, so the plugin is replaced by inlined `C-h/j/k/l` and `C-\` bindings whose `is_vim` check only looks at the pane's own tty. Both Neovim configs keep the Neovim side of the navigator either way.
- **Theme:** the status bar layout is `themes/minimal.tmux.conf` + `components/clean.tmux.conf`; they read `@text_*`/`@bg_*`/`@border_*` options at draw time. Those come from a pair per scheme, `themes/<scheme>-dark.tmux.conf` and `-light`, sourced at startup (the `theme` answer, dark) and re-sourced by `theme.sh` from the attach, focus and light/dark hooks ([colour scheme](../systems/colour-scheme.md)). `focus-events on`; `ITERM_PROFILE` in `update-environment`.
- Other theme files in `themes/` (`reiji-s2`, `rigel`, `simple`) and `components/slanted.tmux.conf` are unused alternatives.

## Code map

- `dot_config/tmux/tmux.conf.tmpl`, `executable_theme.sh.tmpl`, `themes/`, `components/`
- `.chezmoiexternal.toml` (TPM)
- `test/host/46-colour-schemes.sh` (theme pairs, `theme.sh`); VM: plugins match the `@plugin` lines, `test/vm/attach.py`
