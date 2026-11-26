---
status: built
---

# Packages

## Summary

Every Homebrew formula, cask, Mac App Store app and VS Code extension is listed once, under its group, in `.chezmoidata/packages.yaml`. A script renders the enabled groups into a Brewfile and runs `brew bundle`; adding a name is the whole change.

## Behaviour

- `run_onchange_before_10-brew.sh.tmpl` loops over the enabled groups and pipes a rendered Brewfile into `brew bundle --file=/dev/stdin`. chezmoi hashes the rendered script, so adding a package or enabling a group re-runs it. Tap formulae and casks are rendered `trusted: true` (Homebrew's tap trust would otherwise stop the bundle).
- `run_onchange_after_25-vscode-extensions.sh.tmpl` runs `code --install-extension` for each ID under `packages.gui.vscode`. After installing one from the UI, add its ID (`code --list-extensions`).
- The `mas` group carries the `mas` CLI and App Store apps by ID; it needs an Apple ID sign-in, so it's off on work.
- Deselecting a group removes nothing (`brew bundle cleanup` is manual).
- Not in this file: language runtimes (asdf, from `dot_tool-versions`, [bootstrap](bootstrap.md)) and language tools (Mason in LazyVim). No global npm packages, no Neovim providers. `nvim-legacy` used global LSP and formatter binaries and so lacks them; accepted for the fallback config.
- The admin password is asked twice on a fresh Mac: Homebrew's installer and the `karabiner-elements` cask.

## Data

- `.chezmoidata/packages.yaml`: `packages.<group>.{brews,casks,vscode,apps}`. The groups' meaning: `core` CLI tools every machine needs (LazyVim's `fd`, `lazygit`, `tree-sitter-cli` included, and asdf for the runtimes LazyVim's Mason tools build with); `gui` terminal, editors, Karabiner, Nerd Font casks for the iTerm profiles, VS Code extensions; `personal` personal apps; `mas` App Store apps.
- `test/expected/<profile>/Brewfile`: the rendered Brewfile per profile.

## Code map

- `.chezmoiscripts/run_onchange_before_10-brew.sh.tmpl`, `run_onchange_after_25-vscode-extensions.sh.tmpl`
- `test/host/30-brewfile.sh` (snapshot, `brew bundle list` parses it, every name exists), `40-data.sh` (every group exists in the first-run config)
- VM: `test/vm/assert.sh` runs `brew bundle check`

## Open design

- `HOMEBREW_GITHUB_API_TOKEN`: Homebrew runs unauthenticated; decide whether `export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)` is worth it (TASK-19).
- The Meslo font cask stays although no profile uses it now.
