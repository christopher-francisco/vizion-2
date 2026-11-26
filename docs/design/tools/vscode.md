---
status: built
---

# VS Code

## Summary

Installed by the `visual-studio-code` cask (`gui`). Settings and extensions come from this repo, never from Settings Sync: on the company laptop VS Code is signed in to the company account. Settings Sync stays off (off unless turned on; the README says so). VS Code is also one of the two scratch-buffer editors ([GUI editors](gui-editors.md)).

## Behaviour

- `settings.json` and `keybindings.json` live in `linked/vscode/` and are symlinked one by one into `~/Library/Application Support/Code/User/` (never the whole folder, which holds caches and state). Changes made in the settings UI land in the repo.
- Extensions: `packages.gui.vscode` in `.chezmoidata/packages.yaml`, installed by `run_onchange_after_25-vscode-extensions` ([packages](../setup/packages.md)). After installing one from the UI, add its ID (`code --list-extensions`). Removing an ID uninstalls nothing.
- `vscode-neovim` runs Homebrew's `nvim` with LazyVim's `vscode` extra ([GUI editors](gui-editors.md)).

## Code map

- `linked/vscode/settings.json`, `keybindings.json`
- `private_Library/Application Support/Code/User/symlink_*.json.tmpl`
- `.chezmoidata/packages.yaml` (`packages.gui.vscode`), `.chezmoiscripts/run_onchange_after_25-vscode-extensions.sh.tmpl`

## Open design

- The extension list could differ per profile if the company restricts extensions; not needed so far.
