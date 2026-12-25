# ~/.config/fish/env.fish

# ---------- XDG base directories ----------
set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_CACHE_HOME "$HOME/.cache"
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_STATE_HOME "$HOME/.local/state"

# ---------- npm ----------
# Use the XDG npm config so npm never recreates ~/.npmrc or ~/.npm.
set -gx NPM_CONFIG_USERCONFIG "$HOME/.config/npm/npmrc"

# ---------- Rust (kept out of $HOME) ----------
set -gx CARGO_HOME "$HOME/.local/share/cargo"
set -gx RUSTUP_HOME "$HOME/.local/share/rustup"

# ---------- Other dev tools (kept out of $HOME) ----------
set -gx BUN_INSTALL "$HOME/.local/share/bun"
set -gx DENO_INSTALL "$HOME/.local/share/deno"
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
set -gx ANDROID_USER_HOME "$HOME/.local/share/android"
set -gx ANDROID_AVD_HOME "$HOME/.local/share/android/avd"
set -gx NODE_REPL_HISTORY "$HOME/.local/state/node/repl_history"

# ---------- Editor ----------
set -gx EDITOR /usr/bin/helix
set -gx VISUAL /usr/bin/helix
set -gx SYSTEMD_EDITOR /usr/bin/helix
set -gx TERMINAL alacritty

# ---------- Starship ----------
set -gx STARSHIP_CONFIG "$HOME/.config/fish/starship.toml"

# ---------- PATH ----------
fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.local/share/cargo/bin"
fish_add_path "$HOME/.local/share/bun/bin"
fish_add_path "$HOME/.local/share/deno/bin"
fish_add_path "$HOME/.local/share/pnpm"
