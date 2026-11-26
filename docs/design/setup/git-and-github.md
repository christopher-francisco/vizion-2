---
status: built
---

# Git identity and GitHub access

## Summary

One git identity per machine, from the first-run answers. GitHub goes over HTTPS with gh as git's credential helper; gh keeps its tokens in the Keychain. The work laptop isn't logged in to the personal GitHub account: it pushes this repo with a fine-grained token scoped to it alone. No secrets in the repo, none to manage (no `.zshrc.tokens`, no 1Password integration, no `hub`, no SSH keys for GitHub).

## Behaviour

### Identity and shared config

`dot_gitconfig.tmpl` writes `[user]` from `name`/`email`, plus the shared settings (delta, `core.editor`, LFS). `~/.gitconfig` is a rendered copy: change shared settings with `chezmoi edit ~/.gitconfig`, not `git config --global` (that would be drift). The global ignore is `~/.config/git/ignore` (git's default path, so no `core.excludesfile`). The `dnav`/`dnonav`/`dvsp`/`dsp` aliases toggle delta per machine in `~/.config/git/delta-toggles`, an unmanaged file the template includes last.

### gh

- The template holds the credential-helper entries `gh auth setup-git` would write (`helper =` then gh's helper, per host), since the command itself would edit the rendered file. Personal machines: `github.com`, `gist.github.com`. With `enterprise`: `github.enterpriseHost`.
- `run_after_50-gh-auth` runs `gh auth login --hostname <host> --git-protocol https --web` for each host with no stored login. The check is `gh auth token --hostname` (Keychain, no network); `GITHUB_TOKEN`/`GH_TOKEN` in the environment don't count as a login and are kept from gh. On every apply until logged in; without a terminal it prints the command; a failed login (enterprise host off VPN) warns. Never fails the apply.
- Tools needing a raw token read `gh auth token [--hostname …]`.

### Pushing from the work laptop

- Token: fine-grained PAT for `christopher-francisco/vizion-2` only, "Contents: read and write", with an expiry. If the laptop is lost, it touches nothing else.
- Stored in its own Keychain item (generic password, service `vizion-2-push`) with `security add-generic-password -U -s vizion-2-push -a christopher-francisco -w`. `run_after_55-work-push-token` (work only) checks for it on every apply: while missing it prints how to create the token and, on a terminal, waits (Enter → the `security` command, re-asking on a mismatched retype; `s` → skip). Without a terminal it only prints. Silent once stored; never fails the apply.
- The work gitconfig adds a credential entry bound to the repo URL (`useHttpPath`, exact match, so the remote must end in `.git`) whose helper reads that item. `helper =` drops the system `osxkeychain` helper first.
- Why not `osxkeychain` with `useHttpPath`: a lookup without a path (any other github.com URL) still returns the item, and after a rejection git's erase deletes it. The generic-password item is invisible to `osxkeychain`.
- Renewal: regenerate on GitHub, run the same `security … -U` command. README "Work laptop" has creation and renewal.
- Company values (enterprise host, work email, CrowdStrike) are first-run answers, never in the repo. Company policy allows pushing this repo from the laptop.

## Code map

- `dot_gitconfig.tmpl`, `dot_config/git/ignore`
- `.chezmoiscripts/run_after_50-gh-auth.sh.tmpl`, `run_after_55-work-push-token.sh.tmpl`
- `test/host/50-gh-auth.sh`, `55-push-token.sh` (stubbed `gh`/`security`, TTY cases with expect); VM: credential helper per URL (`git config --get-urlmatch`); guided: real gh device login and push token ([test suite](../testing/test-suite.md))

## Open design

- Whether anything still needs SSH (non-GitHub servers, commit signing): TASK-10, write-up only.
- A "first apply on the work laptop" README checklist (enterprise login, push token, MDM/CrowdStrike/proxy): TASK-31.
