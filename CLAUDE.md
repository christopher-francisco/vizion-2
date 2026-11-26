# Vizion 2

Rewrite of [vizion](../vizion), the script that provisions a brand new Mac with all my tools and dotfiles. Vizion is hand-written Ruby (Rake tasks, a custom installer, linker and logger) and installs everything or nothing. Vizion 2 replaces the custom code with off-the-shelf tooling (proposed: chezmoi + Homebrew Bundle) and adds profiles so a machine, such as a company laptop, can get only a subset of the setup.

## Core constraints

- macOS only (Apple Silicon first).
- No hand-written installer framework: lean on the tool's features and keep custom scripts small and idempotent.
- Selective install: every package and config belongs to a group, and each machine picks its groups.
- No Ruby. Shell for scripts, YAML for data, chezmoi (Go) templates.
- No secrets in the repo. Today none are needed: GitHub auth lives in gh. Git identity is chosen per machine.
- Neovim config must stay in sync across all machines via git. LazyVim is the default config (`~/.config/nvim`); the old one is `nvim-legacy`.
- Must work on a locked-down company laptop (no personal Apple ID; the account is a permanent admin, needed by the Homebrew install and the Karabiner cask).

## Current focus

Setup, test suite, iTerm profiles, colour-scheme following (tmux, Neovim, Claude Code), GUI editors and Godot support are built (ADRs 0001–0012; current state in `docs/design/`). Docs moved from the v1 layout (`docs/BOARD.md`, `docs/requirements/`) to this one on 2026-11-26; Backlog task numbers match the old board's. Next: `backlog task list --plain` — TASK-46 (hand and VM checks left from tasks 35–45, with the next full `test/run.sh`), then TASK-30 (more scenarios).

## Docs

- `docs/README.md` is the map: start there rather than listing docs here.
- Tasks live in Backlog.md (`backlog/`), the only task list (no TODO comments or side lists). Use the `backlog` CLI rather than editing task files by hand: `backlog task list --plain` to see open work, `backlog task edit <id> -s "In Progress"` when starting, `-s Done` when finished. Keep task status current whenever work starts or finishes; priority and ordinal set the order. Run `backlog instructions` for the full workflow.
- Technical decisions go in `docs/adr/`, not Backlog.md's `decisions/`; specs go in `docs/design/`, not Backlog.md's `docs/`.
- `docs/design/`: one living doc per subject, current state only (rules in `docs/README.md`). A change edits its subject's doc; history lives in git and done Backlog.md tasks.
- Drafts: one about a subject that has a design doc lives with it (a short one in its Open design section, a big one as a file beside it with `status: draft`). `docs/ideas/` holds only drafts with no subject yet. When a draft is agreed it becomes or joins its subject's design doc and the draft is deleted, never kept "as the record".
- `docs/adr/NNNN_TOPIC.md`: record each significant technical decision (template in `docs/adr/TEMPLATE.md`). Never rewrite an accepted ADR; supersede it with a new one.
