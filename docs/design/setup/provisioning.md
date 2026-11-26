---
status: built
---

# Provisioning

## Summary

One command turns a fresh Mac into my working environment; each machine picks which parts it gets (personal Mac vs company laptop), and adding a package or a config file is a one-line change with no installer code. Tooling: chezmoi + Homebrew Bundle (ADR 0001). This doc holds the requirements every other `setup/` and `tools/` doc implements; the how is in [chezmoi](chezmoi.md), [packages](packages.md), [bootstrap](bootstrap.md) and [git and GitHub](git-and-github.md).

## Requirements

### R1 — Bootstrap

- R1.1 One copy-pasteable command on a fresh Mac installs the prerequisites (Xcode Command Line Tools, Homebrew, chezmoi) and applies the setup.
- R1.2 Re-running it, or `chezmoi apply`, on a provisioned machine is safe and only changes what differs.
- R1.3 No Mac App Store sign-in unless the machine selected the `mas` group.

### R2 — Profiles and groups

- R2.1 Packages, configs and setup steps belong to **groups**: `core`, `dev`, `gui`, `personal`, `mas`, `enterprise`.
- R2.2 A **profile** (`personal`, `work`) only supplies the default for each group.
- R2.3 First run asks for the profile and each group; answers live per machine in `~/.config/chezmoi/chezmoi.toml`, outside the repo, and aren't asked again.
- R2.4 Answers can be changed later and re-applied, adding the newly selected parts.
- R2.5 Configs differ by machine through templates (git identity, enterprise host, CrowdStrike), never by duplicated files.
- R2.6 Deselecting a group uninstalls nothing (removal is explicit, e.g. `brew bundle cleanup`).

### R3 — Packages

- R3.1 Homebrew formulae, casks (fonts included) and Mac App Store apps, each in a group.
- R3.2 Language runtimes through asdf, pinned in `~/.tool-versions`. No global npm packages: language servers, formatters and linters come from Mason inside LazyVim. No Neovim language providers (pynvim, `neovim` npm): plugins are Lua only.
- R3.3 Editor and shell plugins: oh-my-zsh, TPM and its plugins, both Neovim configs' plugins restored from `lazy-lock.json`, VS Code extensions from a list in the repo.
- R3.4 Third-party code is fetched at install time, not vendored.

### R4 — Dotfiles and configs

- R4.1 Managed dotfiles: `.zshrc`, `.zshrc.aliases`, `.zshenv`, `.zprofile`, `.gitconfig`, `.hushlogin`, `.tool-versions`.
- R4.2 Managed config: `~/.config/{nvim,nvim-legacy,tmux,git,karabiner,neovide}`, iTerm2 global prefs (read from the repo) and Dynamic Profiles, VS Code `settings.json`/`keybindings.json`, Claude Code's theme files and settings keys.
- R4.3 Existing files are never silently overwritten: chezmoi shows a diff and asks.
- R4.4 Saving an edited config back to the repo is one documented command. Copies by default; symlinks only for files an app rewrites itself (ADR 0003).
- R4.5 Configs, Neovim's in particular, sync across machines through the git repo. App-rewritten files (`lazy-lock.json`, `karabiner.json`, iTerm prefs) are picked up without a manual re-add.
- R4.6 Two Neovim configs side by side: LazyVim as `nvim`, the previous one as `nvim-legacy`. Both synced, both restored on install.
- R4.7 VS Code settings and extensions come from the repo, never from Settings Sync.
- R4.8 Any machine can push, the work laptop included, without logging in to the personal GitHub account there. Auto-push on personal machines, off on work.

### R5 — Secrets and identity

- R5.1 No secret in the repo, and none to manage: GitHub auth lives in gh; anything needing a token reads `gh auth token`.
- R5.2 One git identity per machine, asked on first run.
- R5.3 GitHub over HTTPS with gh as the credential helper. No `hub`, no SSH keys for GitHub.

### R6 — macOS settings

- R6.1 iTerm2 is the main terminal: Dynamic Profiles plus global settings loaded from a folder in the repo ([iTerm](../tools/iterm.md)).
- R6.2 Italics and true colour in iTerm, tmux and Neovim, using macOS's own terminfo entries (ADR 0009).
- R6.3 Room for more `defaults write` settings, grouped like packages.
- R6.4 iTerm2's generative AI features are off on every machine.
- R6.5 Every font an iTerm profile uses is installed by cask.

### Non-functional

- N1 No custom installer framework or logger: custom scripts are short, idempotent shell. No Ruby.
- N2 `chezmoi diff` shows what would change before applying.
- N3 Both profiles are tested on a clean macOS VM before a release ([test suite](../testing/test-suite.md)).
- N4 The README documents bootstrap, first-run questions, adding a package or dotfile, the work laptop and troubleshooting.

## Out of scope

- Docker and the tools dropped when porting from vizion (git history of this doc's predecessor, `requirements/0.1.0_CHEZMOI_DESIGN.md`, has the table).
- SSH keys (TASK-10 checks whether anything still needs SSH).
- A `~/Developer` directory convention.
- Secrets management (revisit if one appears, e.g. TASK-19's Homebrew token).
- Linux and Intel Macs; pinned package versions; automatic uninstall of deselected groups.
