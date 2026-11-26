---
status: built
---

# chezmoi source state

## Summary

The repo is a chezmoi source directory. Files are copied into `$HOME` by default; the few an app rewrites itself are symlinked into `linked/` so the app's changes land in the working tree (ADR 0003). Per-machine differences come from first-run answers and templates. Sync is always through git.

## Layout

```
vizion-2/
├── .chezmoi.toml.tmpl        first-run questions → ~/.config/chezmoi/chezmoi.toml
├── .chezmoidata/             packages.yaml, macos.yaml: lists keyed by group
├── .chezmoiexternal.toml     oh-my-zsh, TPM
├── .chezmoiignore            repo-only paths; files of unselected groups
├── .chezmoiscripts/          setup steps, numbered in run order (bootstrap.md)
├── .chezmoitemplates/        colour-schemes.json, nvim-theme.lua (systems/colour-scheme.md)
├── dot_*                     dotfiles (shell, git, asdf)
├── dot_config/               exact_nvim, exact_nvim-legacy, tmux, git/ignore, neovide, symlink_karabiner.tmpl
├── dot_claude/               Claude Code theme files and settings merge (tools/claude-code.md)
├── private_Library/…         VS Code settings symlinks, iTerm Dynamic Profiles symlinks + zz-default.json.tmpl
├── linked/                   real files of the symlinked targets: nvim, nvim-legacy, karabiner, vscode, iterm2
├── bin/                      repo-only scripts (iterm-plist-clean.sh, ADR 0008)
├── test/                     test suite (testing/test-suite.md)
├── backlog/, docs/           tasks and docs
└── README.md, CLAUDE.md
```

Repo-only paths (`bin`, `docs`, `linked`, `test`, `README.md`, `CLAUDE.md`) are listed in `.chezmoiignore`. chezmoi still merges every `.chezmoidata/` in the source tree, ignored paths included, so nothing may write a copy of the source under it (test output goes to `~/.cache`, TASK-33).

## Behaviour

### Copy vs symlink (ADR 0003)

- **Copied (default):** everything edited by hand, both Neovim configs included. Edit with `chezmoi edit --apply <file>` (`--watch` re-applies on every save), or in place then `chezmoi re-add <file>`. Templates can only be edited with `chezmoi edit`. `chezmoi status`/`diff` show drift; `apply` asks before overwriting a local edit.
- **Symlinked:** a `symlink_<name>.tmpl` containing `{{ .chezmoi.sourceDir }}/linked/<path>`. Used for VS Code `settings.json`/`keybindings.json`, each Neovim config's `lazy-lock.json`, iTerm's Dynamic Profile files (one link per file, ADR 0004), and `~/.config/karabiner` as a whole folder (Karabiner stops noticing changes to a linked `karabiner.json`; `automatic_backups/` is git-ignored). All write through the link (checked when ported).
- **Neither:** iTerm's global settings. iTerm's "Load preferences from a custom folder" points straight at `<source>/linked/iterm2` ([iTerm](../tools/iterm.md)).
- `exact_` folders (both Neovim trees, iTerm's `DynamicProfiles`) make chezmoi delete files that aren't in the repo.

### Sync

Commit and push on one machine; `chezmoi update` (pull + apply) on the others. Personal machines have `git.autoCommit`/`autoPush` on, so `chezmoi edit`/`re-add` pushes at once; the work laptop has both off (edit → `chezmoi diff` → `chezmoi cd` → commit → push). After a pull that adds a first-run question, run `chezmoi update --init`: a plain `update` stops at the first template needing the answer.

### First-run answers

Asked once by `.chezmoi.toml.tmpl` (`prompt*Once`); re-ask with `chezmoi init --prompt`, or edit `chezmoi.toml` and apply. The profile only sets defaults.

| Key | Question | `personal` | `work` |
|---|---|---|---|
| `profile` | Machine profile | | |
| `name`, `email` | Git identity | | |
| `theme` | Colour scheme (iTerm, tmux, Neovim); choices read from the iTerm theme profiles | `tokyonight` | `tokyonight` |
| `groups.core`, `groups.dev` | always on | true | true |
| `groups.gui` | GUI apps | true | true |
| `groups.personal`, `groups.mas` | personal apps, App Store apps | true | false |
| `groups.enterprise`, `github.enterpriseHost` | gh login to a GitHub Enterprise host | false | true |
| `machine.crowdstrike` | inline tmux navigator bindings ([tmux](../tools/tmux.md)) | false | true |
| `iterm.monitor`, `iterm.size` | iTerm default profile (`gui` only; [iTerm](../tools/iterm.md)) | `retina`, `big` | `4k`, `big` |

`git.autoCommit`/`autoPush` are `not work`. `sourceDir` is saved, so a machine initialised from an existing clone (`chezmoi init --source <path>`) keeps using it.

### Per-group files

`.chezmoiignore` is a template: without `gui`, Karabiner, iTerm and VS Code targets are skipped. Packages and `defaults` follow groups through `.chezmoidata/` ([packages](packages.md), [bootstrap](bootstrap.md)).

### Externals

`.chezmoiexternal.toml` fetches oh-my-zsh (archive, `exact`) and TPM (git repo), refreshed every 168h. Because of `exact`, `.oh-my-zsh/cache/**` is ignored and nothing custom can live in `~/.oh-my-zsh/custom` (TASK-21). oh-my-zsh's own updater is off in `dot_zshrc`.

## Code map

- `.chezmoi.toml.tmpl`, `.chezmoiignore`, `.chezmoiexternal.toml`
- `test/host/10-config.sh` (answers per fixture), `20-render.sh` (managed/ignored lists vs `test/expected/`), `40-data.sh` (groups, stray `.chezmoidata`)

## Open design

- Custom oh-my-zsh themes need a home outside `~/.oh-my-zsh` (TASK-21).
