---
status: built
---

# GUI editors for scratch buffers

## Summary

Two hotkeys open a blank buffer as fast as possible, with no intention of saving it but the option to (ADR 0010). Both are in the `gui` group, so every machine gets both:

- **Ctrl+Opt+Cmd+N → Neovide**: the real LazyVim config ([Neovim](neovim.md)) in a GUI window, scratch buffer thrown away on close.
- **Ctrl+Opt+Cmd+V → VS Code** with vscode-neovim: an untitled file that VS Code's hot exit keeps.

The hotkeys are Karabiner rules present in every Karabiner profile (`linked/karabiner/karabiner.json`).

## Behaviour

### Neovide

- Cask `neovide-app`. The hotkey runs `neovide --reuse-instance --new-window` when Neovide is running (hands the request to the app, about 60 ms), else `open -a Neovide`: a new window with its own Neovim, in `~`. A handed-off request drops Neovim arguments after `--`, so a scratch window is recognised by having no files, not by an argument.
- **Scratch window** (`lua/config/neovide.lua`): a Neovide window started without files gets a `buftype=nofile` buffer without a swap file, so closing never asks to save. No dashboard there (`plugins/ui.lua`). A window opened with files (`neovide <file>`, Finder's Open With) is ordinary.
- **Keeping it:** `:Keep [file]`, Cmd+S or `<leader>ww` (buffer-local) ask for a name if none is given, `:saveas`, and turn the buffer into an ordinary file buffer (`buftype` cleared, filetype detected). In ordinary buffers Cmd+S and `<leader>ww` just write.
- **macOS keys:** Cmd+S save, Cmd+W close the window (`confirm qa`: asks only for real unsaved files), Cmd+C copy (visual), Cmd+V paste (all modes). Both Option keys are Meta.
- **Look:** IntoneMono NF 16, 8 px line spacing (close to iTerm's `16` profiles); the `theme` answer's scheme. Neovide sets `'background'` from the macOS appearance itself, so `follow_terminal.lua` does nothing there.
- `~/.config/neovide/config.toml`: `fork = true`, so `neovide <file>` from a shell returns at once.

### VS Code

- The hotkey runs `code -n`: a new window with an untitled file (`workbench.startupEditor: newUntitledFile`). There's no way to add an untitled tab to an existing window from outside (`code --file-uri untitled:…` opens nothing).
- Extension `asvetliakov.vscode-neovim`, `neovimExecutablePaths.darwin` = Homebrew's `nvim`, with the extension host affinity its README recommends. On the Neovim side, LazyVim's `vscode` extra loads only the editing plugins when `vim.g.vscode` is set; `follow_terminal.lua` does nothing there.
- **Scratch behaviour is VS Code's hot exit** (`onExit`): Cmd+Q keeps every untitled file and restores it on the next launch without asking. Closing one window with unsaved untitled files asks to save (Don't Save = Cmd+Delete), since VS Code only hot-exits a closed window that has a folder open.

## Code map

- `linked/karabiner/karabiner.json` (the two rules per profile)
- `dot_config/neovide/config.toml`, `dot_config/exact_nvim/lua/config/neovide.lua`, `lua/plugins/ui.lua`, `lazyvim.json` (`vscode` extra)
- `linked/vscode/settings.json`, `.chezmoidata/packages.yaml` (`neovide-app`, `asvetliakov.vscode-neovim`)
- Host: Brewfile and managed-file snapshots. The VM suite checks nothing beyond those; the hotkeys need real key presses (TASK-46).

## Open design

- Neovide scratch buffers vanish with the window by design; use VS Code when the text should survive by itself.
