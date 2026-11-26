---
id: TASK-23
title: Retire ~/.zshrc.tokens
status: Done
assignee: []
created_date: '2026-11-26T16:15:00Z'
labels:
  - git
  - shell
dependencies: []
ordinal: 20000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Retire `~/.zshrc.tokens` once this Mac runs vizion-2: revoke the tokens it holds (Homebrew, rhubarb cloud/enterprise, the ones `useCloudGitHub`/`useEnterpriseGitHub` export) and delete the file
<!-- SECTION:DESCRIPTION:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Done 2026-10-15. Tokens revoked by Christopher (`HOMEBREW_GITHUB_API_TOKEN`, `VIM_RHUBARB_CLOUD_TOKEN`, `useCloudGitHub`'s `GITHUB_TOKEN`). `~/.zshrc.tokens`, `~/.netrc` and `~/.gitignore` are gone; no token env vars in the shell; no copies in the migration backups. gh is logged in via Keychain only (`gist`, `read:org`, `repo`), token-free `git push` works. Migration: config from the clone, backup `~/vizion-2-migration-backup-2026-10-15.tgz`; `~/.config` symlink into old vizion replaced by a real copy; old nvim leftovers in `~/vizion-2-migration-backup/nvim-leftovers/`, both nvim trees `exact_`; bun/pnpm `.zshrc` lines dropped
<!-- SECTION:FINAL_SUMMARY:END -->
