---
status: built
---

# Colour scheme and light/dark

## Summary

One colour scheme (Tokyonight or Everforest), in light or dark, across iTerm, tmux, Neovim and Claude Code, taken from the **iTerm window in use** (ADR 0007). Open a window with another profile or appearance and `tmux attach`: tmux and the running Neovims recolour. Going back to an older window still attached switches back. The first-run answer `theme` is the machine's scheme: `This Mac`'s parent ([iTerm](../tools/iterm.md)), and the fallback until a window says otherwise. No `THEME` variable, no restart.

## Behaviour

### What the tools can learn

- **iTerm announces light/dark, not a scheme.** iTerm 3.7.5+ implements mode 2031: an app that enables it (`CSI ? 2031 h`) gets `CSI ? 997 ; 1|2 n` when the session's *background* crosses dark/light (so Tokyonight Night → Everforest dark sends nothing). The only scheme-change event is the Python API, rejected (ADR 0007).
- **tmux 3.8** enables 2031 on each client at attach, runs `client-dark-theme`/`client-light-theme` hooks on every change (and on every attach: a new client starts "unknown"), and forwards `997` to panes. It can't see a window's exact colour, but iTerm sets `ITERM_PROFILE` per window and `update-environment` copies it into the session on attach. `client-focus-in` fires with `focus-events on`. In hooks, `#{hook_client}` is the client the hook fired for (`#{client_*}` may be another).
- **Neovim 0.12**'s TUI follows `997` by itself, but inside tmux its OSC 11 answer is the *first* attached window's colour, not the one in use. So inside tmux, tmux decides.

### Scheme data, from the iTerm profiles

`.chezmoitemplates/colour-schemes.json` reads `linked/iterm2/DynamicProfiles/*.json` and renders each scheme's dark and light background (`#rrggbb`) and the scheme of every profile (a theme's own name, lower case; a size profile's parent's). A new theme profile reaches tmux, Neovim and Claude Code with no change to them, as long as it gets tmux and Claude palettes (host checks fail otherwise).

### tmux

- Themes in pairs, `dot_config/tmux/themes/<scheme>-dark.tmux.conf` and `-light`, each setting the same `@text_*`/`@bg_*`/`@border_*` options and nothing else; the layout files read them at draw time, so re-sourcing one recolours live ([tmux](../tools/tmux.md)).
- `tmux.conf.tmpl` sources `<theme>-dark` at startup and runs `~/.config/tmux/theme.sh <event> #{q:hook_client} [dark|light]` from four hooks: `client-attached` (`attached`), `client-focus-in` (`focus`), `client-dark-theme`/`client-light-theme` (`appearance`).
- `theme.sh` (rendered), per client:
  - `attached`: stores the session's `ITERM_PROFILE` as `@iterm_profile_<client>` and makes the client active (`@active_client`);
  - `focus`: makes the client active;
  - `appearance`: acts only for the active client (a flip in a window not in use waits for its focus);
  - then applies the active client's scheme (stored profile through the table; `This Mac` or another terminal → `theme`) in its `#{client_theme}`: sources the theme file, records `@theme` (`<scheme>-<dark|light>`), calls Claude Code's `theme.sh`, and tells every Neovim in tmux, unless `@theme` already says so.
- On attach the bar shows the previous colours for under a second, until iTerm answers the light/dark query. tmux options are global: two windows on screen both show the active one's colours.

### Neovim (LazyVim)

- `lua/config/theme.lua` (rendered in both configs from `.chezmoitemplates/nvim-theme.lua`): `{ default = <theme>, backgrounds = { <scheme> = { dark, light } } }`. LazyVim's `opts.colorscheme = theme.default`.
- `lua/config/follow_terminal.lua`, set up from `options.lua`:
  - **Inside tmux:** stores the server address in its pane's `@nvim_server` (removed on exit), reads `@theme` and loads that scheme and background once the UI is up; tmux's `theme.sh` calls `apply(scheme, appearance)` over `nvim --server` on every change, without waiting. Neovim's own `997` following (`nvim.tty` autocmd) is removed there.
  - **Outside tmux:** asks OSC 11 on `UIEnter` and `FocusGained`, and loads the scheme whose background is **nearest** the answer (within 40 per channel; farther means another terminal, keep the scheme). Nearest because iTerm may convert Everforest's P3 background. Light/dark stays Neovim's own.
  - **Headless, Neovide, VS Code:** does nothing (no terminal to ask; Neovide sets `'background'` from macOS).
- No config sets `'background'` at startup: that would delete Neovim's own following for good (host check). Everforest needs `main = "everforest"` in its spec, or lazy.nvim never runs its `setup` and it renders `medium` instead of iTerm's `soft`.
- **nvim-legacy** uses `theme.default` and doesn't follow the window (its lualine and lazy loading assume one scheme).
- The statusline colours follow too ([Neovim](../tools/neovim.md)).

### Claude Code

Follows through one rewritten custom theme, called by tmux's hook and by its own session and prompt hooks ([Claude Code](../tools/claude-code.md)).

## Code map

- `.chezmoitemplates/colour-schemes.json`, `.chezmoitemplates/nvim-theme.lua`, `.chezmoi.toml.tmpl` (`theme`)
- `dot_config/tmux/tmux.conf.tmpl`, `dot_config/tmux/executable_theme.sh.tmpl`, `dot_config/tmux/themes/`
- `dot_config/exact_nvim/lua/config/follow_terminal.lua`, `theme.lua.tmpl`, `lua/plugins/ui.lua`
- `test/host/46-colour-schemes.sh`: schemes from the profiles; tmux pairs set the same options; no `'background'` at startup; `follow_terminal` headless inside tmux raises nothing; `scheme_for` matches 4- and 2-digit OSC 11 answers and rejects others; rendered `theme.lua` and `theme.sh` (against a stub `tmux`) per test profile
- `test/vm/attach.py`: real tmux and Neovim, fake iTerm windows (`997`, OSC 10/11, focus reports, `ITERM_PROFILE`): attach from one scheme, then the other with the first still attached, focus back and forth, a second Neovim, flip the active and the inactive window, re-attach from `This Mac`; after each, `@theme` and every Neovim's `colors_name`/`'background'` match the window in use
- Guided: in the VM's real iTerm, attach from an Everforest window, focus back, flip the appearance

## Open design

- A profile switched *inside* an attached window (Edit Session, or a same-darkness profile change) isn't seen: `ITERM_PROFILE` is read on attach. Detach and attach again.
- Remote shells (ssh to another machine's tmux or Neovim) aren't covered.
