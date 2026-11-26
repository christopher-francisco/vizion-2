---
status: built
---

# iTerm2

## Summary

iTerm2 is the main terminal. Its profiles are Dynamic Profiles in three levels, Base → theme → size, with light and dark colours in one profile, and a per-machine default `This Mac` (ADR 0002, 0006). The profile files are symlinks into the repo and rewritable, so edits made in iTerm's UI land in git (ADR 0004). Its global settings load straight from a folder in the repo, and a git clean filter keeps iTerm's saved copies of the dynamic profiles out of that plist (ADR 0008). Generative AI features are off.

## Behaviour

### Profile layout

```
iTerm defaults     regular profile in the slim plist, fixed GUID, no settings; tag "base"
Base               keyboard, terminal, behaviour, every key no profile varies; tag "base"
├─ Tokyonight      light + dark colours, font; tag "base"
│  └─ Tokyonight 11, 13, 13 tight, 16, 16 tight, 20
└─ Everforest      same shape
This Mac           rendered per machine; parent = one size profile
```

- **`iTerm defaults`** exists only to be `Base`'s parent. A dynamic profile without a parent inherits from the *default* profile; with a dynamic default, `Base` would inherit from its own descendant on every reload and every profile would take the default's settings. Being regular, it's there before any dynamic file loads, and it stops iTerm creating its own `Default` profile with a random GUID.
- **Every profile names its parent by both `Dynamic Profile Parent Name` and `Dynamic Profile Parent GUID`.** With the name only, the child inherits its parent's parent GUID, and iTerm's rewrite diffs against the wrong profile (copying theme colours into a size profile).
- **Parents load first**: files by name (`00-base.json` first, `zz-default.json` last), and in a file the theme before its sizes. Otherwise iTerm shows a "Dynamic profile error" dialog.
- **Theme profiles** hold the colours, both sets (`Use Separate Colors for Light and Dark Mode` true, `… Color (Light)`/`(Dark)` keys), and the font; iTerm switches live with the macOS appearance. Tagged `base` to sit out of the way with `Base`.
- **Size profiles** set `Normal Font` (family and size share one string, so each theme has its own sizes) and `Vertical Spacing`, no colours. Named by point size; `tight` is the less spaced variant. Tagged with their theme and the monitors they're for, which drives the Profiles menu (`Profiles > retina > Tokyonight 13`, `Profiles > tokyonight`).
- Line spacing is tuned per monitor (it decides the band left under the last line, e.g. under tmux's bar), so a size is shared between monitors only where the spacing matches too. Every monitor has exactly a small and a big size per theme:

  | Monitor tag | Small | Big |
  |---|---|---|
  | `retina` (MacBook) | 13 | 16 tight |
  | `2k` | 13 tight | 20 |
  | `4k` | 11 | 16 |
  | `studio-display` | 13 | 16 tight |

  Everforest's sizes match Tokyonight's exactly (font IntoneMonoNF and spacing): the themes differ only in colours. Fonts and spacing are in the profile files; tune them in iTerm's UI.
- No profile sets `Initial Text` (the old `THEME` variable is gone; tmux, Neovim and Claude Code follow the window themselves, [colour scheme](../systems/colour-scheme.md)).
- Profiles made in the UI go to the main plist, not to `DynamicProfiles`, which is `exact_` in chezmoi.

### Default per machine

- `This Mac` is a dynamic profile with a fixed GUID (`B45E0000-0000-4000-8000-000000000002`) and no settings of its own; the shared plist's `Default Bookmark Guid` always points at it, so the value never flips between machines. Not called `Default`, which clashes with iTerm's own regular profile in name lookups.
- `zz-default.json.tmpl` is a rendered copy (not a link), `Rewritable: false`, `Tags: []` (keeps it out of the inherited monitor menus). Its parent is the size profile of the `theme` answer tagged with `iterm.monitor`, the lower point size of the two for `small`, the higher for `big`; anything other than exactly two matches fails the render with a message.
- The theme and monitor choices in the first-run questions are read from the profile files, so a new theme or monitor tag needs no template change. Font and colours are changed on the size or theme profile, which stay rewritable and synced. Changing the parent while iTerm runs is picked up live.
- Following the monitor on the fly isn't done (Automatic Profile Switching can't match displays; a Python API script was rejected, ADR 0006). On an undocked day, pick `Profiles > retina > …`.

### Global settings and the slim plist

- The macOS settings script sets `LoadPrefsFromCustomFolder` and `PrefsCustomFolder` = `<source>/linked/iterm2` ([bootstrap](../setup/bootstrap.md)). iTerm reads the plist there at launch and saves over it on quit ("when quitting" save mode, `NoSyncNeverRemindPrefsChangesLostForFile_selection` = 0: it asks before overwriting a plist that changed since launch, where "automatically" would overwrite without asking).
- `linked/iterm2/com.googlecode.iterm2.plist` holds global settings only: `New Bookmarks` is just `iTerm defaults`, no `AI*` keys, no window or panel state. `GenerativeAIAllowed` is false there and also written by `defaults` (`.chezmoidata/macos.yaml`); the API server stays off.
- **Clean filter:** every iTerm save writes a resolved copy of each dynamic profile into `New Bookmarks` (it saves on quit when a non-dynamic setting changed, and a save writes the whole domain). `.gitattributes` sets `filter=iterm-plist` on the plist; `bin/iterm-plist-clean.sh` drops entries with `Is Dynamic Profile` true and converts to plutil's XML layout, which is also the stored layout (a fixed point of the filter). The macOS script sets `filter.iterm-plist.clean` and `.required` in the source repo. `bin/iterm-plist-clean.sh FILE…` cleans in place (quit iTerm first). After a copies-only save, `git status` lists the plist until `git add` refreshes it; `git diff` shows nothing.
- **Restart notice:** iTerm only reads the plist at launch, so after a pull that changes it iTerm must be restarted. `run_after_35-iterm-restart` prints to stderr, when iTerm runs and the plist's mtime is later than iTerm's start, to restart iTerm and choose Discard Local Changes if it asks. It also shows after iTerm wrote the plist itself (Save Now) or an in-place clean; harmless.
- If iTerm starts before the first `chezmoi apply` (no `This Mac` yet), it falls back and may save a bloated plist; the README's troubleshooting section has the restore steps.

### Fonts and keys

- IntoneMono Nerd Font (`IntoneMonoNF`) for every profile; the cask is in `gui` ([packages](../setup/packages.md)).
- `Base` sends Option as Esc+ (left), so Option+Left/Right jump by word in the shell, tmux and Neovim.

## Data

- `linked/iterm2/DynamicProfiles/{00-base,tokyonight,everforest}.json`
- `private_Library/Application Support/iTerm2/exact_DynamicProfiles/`: one `symlink_<file>.json.tmpl` per profile file, `zz-default.json.tmpl`
- `linked/iterm2/com.googlecode.iterm2.plist`, `.gitattributes`, `bin/iterm-plist-clean.sh`

## Code map

- `.chezmoi.toml.tmpl` (`iterm.monitor`, `iterm.size`, theme choices), `.chezmoiscripts/run_onchange_after_30-macos.sh.tmpl`, `run_after_35-iterm-restart.sh.tmpl`
- `test/host/45-iterm.sh`: the layout rules above (one regular profile, both parent keys pointing at an earlier-loaded profile, theme and size profile contents, two sizes per monitor per theme, no `Initial Text`, `Default Bookmark Guid`), `zz-default.json` for every theme × monitor × size, the plist read through the filter, the filter applied (`check-attr`) and dropping planted dynamic profiles.
- VM: prefs-folder keys, profile links, `This Mac`'s parent, filter set up; guided: `This Mac` size, live light/dark, Option+Left/Right ([test suite](../testing/test-suite.md)).

## Open design

- What made iTerm strip a rewritable profile on its own (TASK-32) is likely the old parentless `Base`; watch for it recurring.
