---
status: built
---

# Bootstrap and setup scripts

## Summary

A fresh Mac runs one command (in the README):

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply --use-builtin-git true christopher-francisco/vizion-2
```

chezmoi clones the repo, asks the first-run questions ([chezmoi](chezmoi.md)), writes the files and runs the scripts in `.chezmoiscripts/` in number order. Every script is idempotent; `run_onchange_` ones re-run only when what they hash changes, `run_after_` ones on every apply.

## Behaviour

`--use-builtin-git true`: on a new Mac `/usr/bin/git` is a stub that opens the Xcode tools installer, so chezmoi clones with its own git. Everything after `00-prereqs` uses the CLT's git.

| Script | When | Does |
|---|---|---|
| `run_once_before_00-prereqs` | once | Homebrew (its installer also installs the CLT; asks for the admin password) |
| `run_onchange_before_10-brew` | rendered Brewfile changes | `brew bundle` ([packages](packages.md)) |
| `run_onchange_after_20-runtimes` | `.tool-versions` changes | asdf plugin per line + `asdf install` |
| `run_onchange_after_25-vscode-extensions` | extension list changes | `code --install-extension` |
| `run_onchange_after_30-macos` | its render changes | iTerm prefs folder + git clean filter (`gui`, [iTerm](../tools/iterm.md)), then `defaults write` per enabled group from `.chezmoidata/macos.yaml` |
| `run_after_35-iterm-restart` | every apply (`gui`) | says to restart iTerm when its plist changed since iTerm started |
| `run_onchange_after_40-plugins` | `tmux.conf`, either `lazy-lock.json`, `lazyvim.json` change | TPM plugins, `Lazy! restore` for both Neovim configs, Mason tools, treesitter parsers, markdown-preview's server |
| `run_after_50-gh-auth` | every apply | gh login per host until logged in ([git and GitHub](git-and-github.md)) |
| `run_after_55-work-push-token` | every apply (work) | offers to store the push token until stored |

### Plugin restore workarounds (`40-plugins`)

Found testing from a clean home:

- **TPM needs a running tmux server** to find its plugin dir. The script starts a private one (`TMUX` unset, its own `TMUX_TMPDIR`), so it never reaches the user's sessions, even when chezmoi runs inside tmux.
- **TPM clones from `https://git::@github.com/…`**, which hands a junk credential to the Keychain helper (can hang); `credential.helper` is cleared for TPM.
- **lazy.nvim's first start on an empty data dir** installs some plugins at latest and rewrites `lazy-lock.json` (a symlink into the repo). The script saves the lock, does one bootstrap start, restores it, runs `Lazy! restore`, and warns if the lock still changed.
- **mason-lspconfig skips `ensure_installed` headless**: the script calls the install step itself and waits.
- **Treesitter parsers** are only installed by LazyVim on the bootstrap start, which quits early: the script installs them and waits.
- **markdown-preview.nvim's build** downloads its server in a terminal job a headless run quits before it ends: the script runs `mkdp#util#install_sync` and waits.

### macOS settings

`.chezmoidata/macos.yaml` lists `defaults write <domain> <key> -<type> <value>` entries per group (Dock, Finder, key repeat… go there). iTerm settings belong in the repo's plist instead: at launch iTerm replaces every syncable setting with the plist's, so a `defaults write` to iTerm only lasts if the plist has it too. No terminfo is compiled (ADR 0009).

### Shell startup

- `dot_zprofile`: `brew shellenv` (Homebrew's installer only prints the line).
- `dot_zshrc`: owned by chezmoi (oh-my-zsh comes as an external, not its installer), loads oh-my-zsh then `~/.zshrc.aliases` ([shell](../tools/shell.md)).
- `dot_zshenv`: doesn't set `TERM` (iTerm and tmux do).

## Code map

- `.chezmoiscripts/*`, `.chezmoidata/macos.yaml`, `dot_tool-versions`
- `test/host/20-render.sh` (every script renders, `bash -n`, shellcheck); `test/vm/assert.sh` (second apply quiet, plugins at locked commits, Mason list, parsers, asdf versions)
