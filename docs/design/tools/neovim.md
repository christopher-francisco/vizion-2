---
status: built
---

# Neovim

## Summary

Two configs side by side, both synced through git and both restored on install: **LazyVim** at `~/.config/nvim` (the default, `nvim`) and the previous config at `~/.config/nvim-legacy` (`nvim-legacy`, i.e. `NVIM_APPNAME=nvim-legacy`). They never share plugins or state. LazyVim follows the iTerm window's colour scheme and light/dark ([colour scheme](../systems/colour-scheme.md)), draws a statusline that looks like tmux's bar, and supports Godot projects. Neovide and VS Code run the same LazyVim config ([GUI editors](gui-editors.md)). The legacy config is the fallback and is left as it is.

## Behaviour

### Two configs

- LazyVim sits at the plain `~/.config/nvim` so every caller gets it, including those that don't go through zsh (git's `core.editor`, `$VISUAL` from GUI apps, `sudoedit`).
- Both are copied chezmoi files (`dot_config/exact_nvim/…`, `dot_config/exact_nvim-legacy/…`); every folder is `exact_`, so stray files are removed. Only each `lazy-lock.json` is a symlink into `linked/<config>/`, since lazy.nvim rewrites it.
- Plugins are restored from the locks by `40-plugins`, plus Mason tools and treesitter parsers for LazyVim ([bootstrap](../setup/bootstrap.md)). Language servers and formatters come from Mason (no global npm). `nvim-legacy` has no Mason and expects global binaries, so it lacks formatting, linting and some LSPs: accepted.
- LazyVim extras are in `lazyvim.json` (snacks picker/explorer, luasnip, mini-surround, prettier, go, typescript, json, tailwind, terraform, yaml, markdown, vscode).
- Language servers beyond the extras are in `plugins/lsp.lua`: `lua_ls`, `cssls`, `cssmodules_ls`, `graphql` (no extra exists; it only starts in a project with a GraphQL config such as `.graphqlrc`) and Godot's `gdscript` (below). The Go extra's Mason tools are built with `go install`, so Go comes from asdf (`dot_tool-versions`).
- Diagnostics show in the sign column and on hover (`<leader>cd`), with no virtual text at the end of the line. `list` is off, so tabs and trailing spaces have no markers.
- Both keep the Neovim side of vim-tmux-navigator ([tmux](tmux.md)).

### Statusline (LazyVim)

Inside tmux, tmux-status.nvim hides tmux's bar and lualine takes its place, so it looks like tmux's (`minimal.tmux.conf` + `components/clean.tmux.conf`): same information, colours and spacing, in every scheme, light and dark.

- **Layout** (`plugins/ui.lua`): mode, branch, file on the left; tmux windows in the middle (`%=`); selection, diagnostics, progress, location; then battery, date and time, session, three spaces apart, as tmux's `status-right`. Outside tmux the tmux parts hide and a clock shows.
- **Theme** `lua/lualine/themes/vizion.lua`: the loaded scheme's lualine theme (via `auto`) with no backgrounds and the mode as coloured text, not a block (except `inactive`). Everforest takes section `b`'s foreground for `c`. Lualine re-runs theme files on every `ColorScheme`/`'background'` change.
- **Colours** `lua/config/status_colours.lua` read the tmux theme file of the loaded scheme and background (`~/.config/tmux/themes/<scheme>-<dark|light>.tmux.conf`), so both bars share one source:

  | Part | tmux option |
  |---|---|
  | active window, active tab (`VizionTabActive`) | `@text_selected` |
  | previous window (`-` flag) | `@text_unselected_recent` |
  | other windows | `@text_unselected` |
  | session | `@text_active` |
  | date and time | `@text_secondary` |
  | battery | `@text_main` |

  Handed to tmux-status.nvim as a `colors` function with `bg = "NONE"`, called again on every `ColorScheme`. That needs tmux-status.nvim from a04aabe on (a colour may be a string or `{fg,bg}`, `colors` may be a function, highlights set at setup).
- tmux-status.nvim (from 948a41d) reads tmux on a timer, once a second (battery once a minute); drawing the bar only reads that cache. Older versions spawned 8 processes per redraw, ran out of file descriptors and broke lualine (`Failed to refresh statusline: EMFILE`). Both configs' locks are on 948a41d or later.
- `StatusLine`'s background is cleared on every `ColorScheme`, or Neovim would fill the bar with the scheme's statusline shade. The tabline keeps the scheme's `TabLine` background.

### Godot (LazyVim)

No LazyVim extra exists, and no Godot plugin is used (vim-godot rejected, ADR 0011). Three additions, inert outside a Godot project:

- **Treesitter** (`plugins/treesitter.lua`): `gdscript`, `gdshader`, `godot_resource` (`.tscn`/`.tres` → `gdresource`).
- **LSP** (`plugins/lsp.lua`): lspconfig's `gdscript` with `mason = false`. The server runs inside the Godot editor (TCP `127.0.0.1:6005` or `$GDScript_Port`), so it only works while Godot has the project open; otherwise opening a `.gd` prints `Could not connect to 127.0.0.1:6005`. No `gdshader_lsp` (not in Homebrew).
- **External editor** (`config/autocmds.lua`): Neovim started inside a Godot project (`project.godot` in the cwd or above) listens on `<project>/.godot/nvim.sock`; later Neovims in the project skip it silently. A path over macOS's 104-byte socket limit gives a warning and no socket. Godot's own setting is set by hand (README): exec path `nvim`, flags `--server {project}/.godot/nvim.sock --remote-send "<C-\><C-N>:e {file}<CR>:call cursor({line}, {col})<CR>"`.

## Code map

- `dot_config/exact_nvim/`: `lazyvim.json`, `lua/config/{options,keymaps,autocmds,follow_terminal,status_colours,neovide}.lua`, `lua/config/theme.lua.tmpl`, `lua/plugins/*.lua`, `lua/lualine/themes/vizion.lua`
- `dot_config/exact_nvim-legacy/`, `linked/nvim*/lazy-lock.json`, `dot_zshrc.aliases` (`nvim-legacy` alias)
- `test/host/46-colour-schemes.sh` (statusline colours equal the tmux theme's for every scheme and background); VM: every lock entry at its commit, Mason list (`test/vm/mason-expected.lua`), parsers, `lazy-enabled.lua`

## Open design

- tmux centres its window list on the whole bar; lualine's `%=` centres it between the left and right parts, so it sits off-centre when they differ in width.
- Program name and tmux's mode prompts (Pending/Copy/Sync) aren't shown in Neovim's bar.
- Godot: no DAP, no running scenes from Neovim; Godot doesn't bring the terminal to the front when it opens a script; Godot's editor settings aren't managed.
