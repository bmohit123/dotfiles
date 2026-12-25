# Dotfiles backup

Personal dotfiles/config backup (public-safe).  
It uses **one shared config** for both backup and restore, so you only edit one place when adding/removing settings.

## Main idea (important)

- Shared config lives in: `scripts/dotfiles.py`
- Edit `INCLUDE` / `EXCLUDE_PATTERNS` there
- Both backup and restore use that same config

That means: if you add a new config path to `INCLUDE`, the sync script will back it up and the restore script can restore it too.

## What's included (by default)

The config currently includes:

- Shell/env: `.bashrc`, `.profile`, `.nvidia-settings-rc`, `.config/bash`, `.config/zsh`, `.config/fish`, `.config/environment.d`, `.config/npm/npmrc`, `.config/git/config`
- Terminal/editor/tools: `alacritty`, `kitty`, `wezterm`, `helix`, `zed` (settings/themes), `opencode` (non-secret config), `btop`, `cava`, `fastfetch`, `yazi`, etc.
- Desktop/theming: `gtk-*`, `qt*ct`, `fontconfig`, `kdeglobals`, `mimeapps.list`, `autostart`, `noctalia`, `nwg-look`, `xsettingsd`
- App configs: `mpv`, `zathura`, `sioyek`, and selected others
- Local user stuff: `.local/bin` scripts/binaries you keep there, `.local/share/applications`, selected Noctalia data, craft fonts previews

## What's intentionally excluded

To keep this public-safe and clean:

- Secrets/keys: `.ssh/`, `.gnupg/`, tokens, `service.json`, key files, `.env*`
- Histories/state/cache: shell history, zcompdump, browser/app caches, logs, Trash, GVFS metadata
- Large/personal app profiles: Brave/Ferdium/Freebuff/Union/craft-anything app data (not copied)
- Browser profile backups from Noctalia theme export
- `starship.toml` and `starship.yazi` (excluded by default)

Always review before pushing:

```bash
git status
git diff --stat
```

## Scripts

### Main script (recommended)

```bash
# See configured items
python3 scripts/dotfiles.py list

# Preview backup/sync changes (no writes)
python3 scripts/dotfiles.py sync --dry-run

# Backup/sync changed files into ./dotfiles
python3 scripts/dotfiles.py sync

# Preview restore (no writes)
python3 scripts/dotfiles.py restore --dry-run

# Restore missing + changed files
python3 scripts/dotfiles.py restore

# Restore only missing files (don't overwrite existing)
python3 scripts/dotfiles.py restore --only-missing

# Restore only one file/folder
python3 scripts/dotfiles.py restore --path .config/kitty
```

### Compatibility wrappers (same shared config)

```bash
python3 scripts/sync_dotfiles.py --dry-run
python3 scripts/sync_dotfiles.py

python3 scripts/restore_dotfiles.py --dry-run
python3 scripts/restore_dotfiles.py --only-missing
python3 scripts/restore_dotfiles.py --path .config/kitty
```

## Typical workflow

```bash
# after changing configs on your machine
python3 scripts/dotfiles.py sync
git add -A
git commit -m "Update dotfiles"
git push
```

```bash
# after deleting/breaking configs
python3 scripts/dotfiles.py restore --dry-run
python3 scripts/dotfiles.py restore
```

## Add a new config to backup

1. Open `scripts/dotfiles.py`
2. Add the path (relative to `$HOME`) to `INCLUDE`
3. Run `python3 scripts/dotfiles.py sync`

No need to update restore separately (it uses the same config / same backup contents).

## Notes

- `dotfiles/` mirrors paths relative to your home directory (e.g. `dotfiles/.config/kitty/...`).
- Sync copies only new/changed files.
- Restore copies only missing/changed files.
- Sync prunes backup files that are no longer selected (use `--no-prune` to disable).
