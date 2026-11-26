---
status: built
---

# Shell (zsh)

## Summary

zsh with oh-my-zsh (fetched as a chezmoi external, [chezmoi](../setup/chezmoi.md)). `~/.zshrc` is short and owned by chezmoi; everything else (PATH, exports, aliases, functions) is in `~/.zshrc.aliases`. Machine-specific lines go in `~/.zshrc.aliases.local`, unmanaged.

## Behaviour

- `dot_zshrc`: oh-my-zsh with `robbyrussell` and the `git` plugin, its self-update off (chezmoi refreshes the archive), then `source ~/.zshrc.aliases`. Installers that append to `~/.zshrc` (pnpm, bun…) show as drift in `chezmoi diff`; move what's worth keeping to the `.local` file.
- `dot_zshrc.aliases`:
  - PATH: `~/.local/bin` first (chezmoi, Claude Code win over same-named tools), then asdf's shims.
  - `VISUAL`/`EDITOR` = `nvim`; `FZF_DEFAULT_COMMAND` uses `rg`.
  - Plugins from Homebrew: zsh-syntax-highlighting, zsh-autosuggestions (Ctrl+Space accepts), `source <(fzf --zsh)`.
  - Aliases: `vizion` → `chezmoi cd`, `nvim-legacy` → `NVIM_APPNAME=nvim-legacy nvim`, `vs`/`nvs` (open a file picked with fzf), delta toggles ([git and GitHub](../setup/git-and-github.md)), gh PR helpers.
  - No `TERM` export (ADR 0009) and no tokens.
- `dot_zprofile`: `brew shellenv`. `dot_zshenv`: comments only. `dot_hushlogin`: no login banner.

## Code map

- `dot_zshrc`, `dot_zshrc.aliases`, `dot_zprofile`, `dot_zshenv`, `.chezmoiexternal.toml`
- VM: `zsh -ic` starts without errors and the aliases exist (`test/vm/assert.sh`)

## Open design

- Custom oh-my-zsh themes: `exact` on the external deletes anything in `~/.oh-my-zsh/custom`. Likely fix: `ZSH_CUSTOM` pointing at a chezmoi-managed `~/.config/oh-my-zsh` (TASK-21).
