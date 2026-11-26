# Docs map

| Where | What | Read it when |
|---|---|---|
| [`../backlog/`](../backlog/) | Tasks, managed with the Backlog.md CLI (`backlog task list --plain`, `backlog board`). Its `decisions/` and `docs/` folders go unused | Picking up work, or looking up what a past task did (`backlog task view <id> --plain`) |
| `README.md` (this file) | The map | Looking for anything |
| [`design/`](design/) | Living specs, one per subject, current state only | Changing or asking how something works |
| [`ideas/`](ideas/) | Drafts with no subject in `design/` yet | Starting something new |
| [`adr/`](adr/) | Why significant technical decisions were made (`NNNN_TOPIC.md`, template in `adr/TEMPLATE.md`) | Questioning or revisiting a decision |

## design/

| Doc | Read it when |
|---|---|
| [`setup/provisioning.md`](design/setup/provisioning.md) | The requirements: profiles and groups, what's managed, constraints |
| [`setup/chezmoi.md`](design/setup/chezmoi.md) | Repo layout, copy vs symlink, sync, first-run answers, externals |
| [`setup/packages.md`](design/setup/packages.md) | Adding a formula, cask, App Store app or VS Code extension |
| [`setup/bootstrap.md`](design/setup/bootstrap.md) | The one-liner, setup scripts and their run order, plugin restore, macOS `defaults` |
| [`setup/git-and-github.md`](design/setup/git-and-github.md) | Git identity, gh login, credential helpers, the work push token |
| [`tools/shell.md`](design/tools/shell.md) | zsh, oh-my-zsh, aliases, PATH |
| [`tools/tmux.md`](design/tools/tmux.md) | tmux config, plugins, CrowdStrike variant, theme files |
| [`tools/neovim.md`](design/tools/neovim.md) | LazyVim and nvim-legacy, statusline, Godot |
| [`tools/iterm.md`](design/tools/iterm.md) | iTerm profiles, `This Mac` default, slim plist and its clean filter |
| [`tools/vscode.md`](design/tools/vscode.md) | VS Code settings and extensions |
| [`tools/gui-editors.md`](design/tools/gui-editors.md) | Neovide and VS Code scratch buffers, Karabiner hotkeys |
| [`tools/claude-code.md`](design/tools/claude-code.md) | Claude Code's theme sync and settings merge |
| [`systems/colour-scheme.md`](design/systems/colour-scheme.md) | How iTerm, tmux, Neovim and Claude Code follow the window's scheme and light/dark |
| [`testing/test-suite.md`](design/testing/test-suite.md) | Running or extending `test/run.sh` |

**Writing a design doc:** front matter `status` (`draft`, `agreed`, `built`); sections Summary · Behaviour (or the subject's own headings) · Data · Code map · Checks · Open design. Describe the current state only: a change edits the subject's doc, never adds a new one named after the task. Point at data files, code and tests rather than copying their numbers and assertions. Drafts about a subject live with it: a short one in its Open design section, a big one as a file beside it with `status: draft`; agreed, its status changes and nothing is kept "as the record". Past about 15 KB, a subject becomes a folder with a `README.md` overview. Add every new doc to the table above.

## Old paths

Before the move to this layout, tasks were rows in `docs/BOARD.md` (now Backlog.md, same numbers: board `#38` is `TASK-38`) and specs were versioned files in `docs/requirements/`. Accepted ADRs still cite those files; they live on in git history and their content is now in:

| Old file | Now |
|---|---|
| `requirements/0.1.0_MACHINE_PROVISIONING.md` | `setup/provisioning.md` |
| `requirements/0.1.0_CHEZMOI_DESIGN.md` | `setup/*`, `tools/shell.md`, `tools/tmux.md`, `tools/neovim.md`, `tools/vscode.md`, `tools/iterm.md` |
| `requirements/0.1.0_TEST_SUITE.md` | `testing/test-suite.md` |
| `requirements/0.2.0_ITERM_PROFILES.md`, `0.5.0_ITERM_PLIST_CLEAN.md` | `tools/iterm.md` |
| `requirements/0.3.0_COLOUR_SCHEME_SYNC.md` | `systems/colour-scheme.md` |
| `requirements/0.4.0_NEOVIM_STATUSLINE.md`, `0.7.0_GODOT.md` | `tools/neovim.md` |
| `requirements/0.6.0_GUI_EDITORS.md` | `tools/gui-editors.md` |
| `requirements/0.8.0_CLAUDE_CODE_THEME.md` | `tools/claude-code.md` |
