---
status: built
---

# Test suite

## Summary

After a batch of changes, one command says whether both profiles still provision a clean Mac (ADR 0005). Every check passes or fails on its own; nothing is read by eye. The steps only a person can do (GitHub logins, token creation, GUI checks) are part of the run: the suite pauses for them and then verifies the result.

Run on demand, as a regression pass: no git hook, no CI (GitHub's macOS runners can't nest VMs). Shell plus `expect` (preinstalled) and Tart; no secrets (the repo is public). It never touches the host's real `$HOME`, Keychain, tmux server or iTerm prefs: temp homes, `unset TMUX` and a private `-S` tmux socket.

## Behaviour

### T1 — Entry point

- T1.1 `test/run.sh [scenario…]` runs the host checks (T2), then the VM scenarios (T3) if they pass, then the guided steps (T4). Default scenarios: `personal`, `work`.
- T1.2 `--host-only` skips the VMs; `--unattended` skips the guided steps (also skipped, with a notice, without a terminal); `--update` rewrites the snapshots in `test/expected/` instead of comparing (review the diff); `--keep` keeps the VMs; `--from-github` bootstraps from GitHub `main`.
- T1.3 Up to two VMs at once (macOS allows two macOS guests), so `personal` and `work` run side by side; their guided steps follow, one VM after the other.
- T1.4 Results go to `~/.cache/vizion-2-test/out/<timestamp>/`, outside the source dir (chezmoi reads every `.chezmoidata` in it): per-scenario logs and a summary of `ok`/`not ok` lines. Non-zero exit if any check failed.

### T2 — Host checks (`test/host/*.sh`, seconds)

- T2.1 `10-config`, `20-render`: the first-run questions answered for real by `test/lib/init.exp` per fixture (`test/fixtures/<scenario>.sh`); every template renders; `chezmoi managed`/`ignored` match `test/expected/<profile>/`.
- T2.2 `20-render`: `bash -n` and shellcheck on every rendered script and on `bin/` and `test/` themselves.
- T2.3 `30-brewfile`: the rendered Brewfile matches its snapshot, parses (`brew bundle list`), and every name exists.
- T2.4 `40-data`: `.chezmoidata/*.yaml` loads, every group it names exists in the first-run config, and no other `.chezmoidata` exists in the source tree.
- T2.5 `50-gh-auth`, `55-push-token`: script tests with stubs on `PATH` (`gh`, `security`, `test/lib/stubs/`), TTY cases through `test/lib/tty.exp` ([git and GitHub](../setup/git-and-github.md)).
- T2.6 `45-iterm`, `46-colour-schemes`, `47-claude-theme`: the iTerm profile rules and plist filter ([iTerm](../tools/iterm.md)), scheme data, tmux and Neovim theme logic ([colour scheme](../systems/colour-scheme.md)), Claude Code palettes and settings merge ([Claude Code](../tools/claude-code.md)).

New checks are mutation-checked: plant a break, see it fail.

### T3 — Clean-VM run (`test/vm.sh`, unattended)

- T3.1 Each scenario clones a vanilla Sequoia image pinned by digest (`test/lib/vm.sh`), removes CLT and passwordless sudo, and deletes the VM at the end.
- T3.2 Source under test: the working tree (uncommitted changes included, files deleted from the index left out) copied into the VM as `~/.local/share/chezmoi`; the README one-liner runs without the repo argument (chezmoi's built-in git can't clone a local path without the CLT). `--from-github` runs the full one-liner against `main`.
- T3.3 The first run answers the fixture with `expect` and interrupts the gh browser login (left to T4); a second apply without a terminal finishes.
- T3.4 `test/vm/assert.sh`, expected values read from the repo, not hard-coded:
  - a further apply exits 0 printing only the expected notices; `chezmoi status` empty; the source clone unchanged (locks not rewritten)
  - `brew bundle check`; asdf versions match `.tool-versions`
  - tmux plugins match the `@plugin` lines
  - each nvim config: every `lazy-lock.json` entry installed at its commit (`lazy-enabled.lua`), Mason packages (`mason-expected.lua`), every available treesitter parser (`treesitter-missing.lua`), markdown-preview's server downloaded and running
  - iTerm prefs-folder keys, Dynamic Profiles links, `This Mac`'s parent, plist clean filter set up; macOS's `xterm-256color`/`tmux-256color` have italics
  - colour following through tmux: `test/vm/attach.py`
  - git identity and the credential helper per URL match the profile
  - `zsh -ic` starts clean and the aliases exist

### T4 — Guided steps (`test/guided.sh`, a person in the loop)

- T4.1 The VM stays up with its window open; the suite notifies the host, prints one step at a time, waits for Enter, then checks over SSH (`test/vm/guided-assert.sh`).
- T4.2 The apply that needs a person runs in the VM's Terminal (`open -a Terminal` on a generated `.command` file, recorded with `script`), not over SSH, so the login Keychain is the real one. SSH checks unlock the Keychain first.
- T4.3 gh login (profiles logging in to github.com): device code at github.com/login/device. Verify `gh auth status`, token in the Keychain not `hosts.yml`, git gets it for the repo URL, `git push --dry-run` of a new branch works, `chezmoi verify` clean.
- T4.4 Work: create a fine-grained token (vizion-2 only, Contents RW, 1-day expiry), paste it at `55-work-push-token`'s prompt; the suite can put it on the VM's clipboard (hidden input, `pbcopy` over SSH, cleared). Verify the item, git gets it for the repo URL only, `git push --dry-run` works.
- T4.5 Re-apply in the VM's Terminal: exits 0; gh and token scripts print nothing (on `work`, except the failed login to the fixture's fake enterprise host).
- T4.6 GUI checks (`gui` profiles), y/n with a note on a no: iTerm opens on `This Mac` at the answer's size, colours follow the macOS appearance, tmux and Neovim follow the attached window and appearance, Option+Left/Right jump by word, Karabiner lists its profiles.
- T4.7 Cleanup reminders before the VM is deleted: revoke the gh OAuth grant (GitHub → Settings → Applications; this logs out every gh of the account, so log in again on the host) and delete the test token.

### T5 — Scenarios

| Scenario | Covers | State |
|---|---|---|
| `personal` | Full personal profile | built |
| `work` | Work profile, CrowdStrike on, enterprise host `github.example.com` (unreachable; logs in to github.com only) | built |
| `work-brew-first` | Homebrew installed with its own one-liner before the bootstrap, as on the laptop; passes if the only `sudo` prompts are Homebrew's and `karabiner-elements`' | TASK-30 |
| `upgrade` | A known-good older commit, then the working tree: renamed scripts, `run_onchange` re-runs, `exact_` removals | TASK-30 |

## Code map

- `test/run.sh`, `test/vm.sh`, `test/guided.sh`, `test/lib/` (common, vm, expect scripts, stubs), `test/fixtures/`, `test/expected/`, `test/host/`, `test/vm/`

## Open design

- `--fast`: start from a cached image with CLT and Homebrew installed, rebuilt when the pinned digest or `00-prereqs` changes; the clean run stays the default (TASK-30).
- Not covered by any VM: the real GitHub Enterprise login, MDM and CrowdStrike policies, the corporate network (TASK-31's README checklist), Intel Macs, other macOS versions.
