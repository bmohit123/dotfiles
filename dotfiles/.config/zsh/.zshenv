# ~/.config/zsh/.zshenv

# ---------- XDG base directories ----------
# Centralizes config/cache/data locations
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# ---------- npm ----------
# Use the XDG npm config so npm never recreates ~/.npmrc or ~/.npm.
export NPM_CONFIG_USERCONFIG="$HOME/.config/npm/npmrc"

# ---------- Rust (kept out of $HOME) ----------
export CARGO_HOME="$HOME/.local/share/cargo"
export RUSTUP_HOME="$HOME/.local/share/rustup"

# ---------- Other dev tools (kept out of $HOME) ----------
export BUN_INSTALL="$HOME/.local/share/bun"
export DENO_INSTALL="$HOME/.local/share/deno"
export PNPM_HOME="$HOME/.local/share/pnpm"
export ANDROID_USER_HOME="$HOME/.local/share/android"
export ANDROID_AVD_HOME="$HOME/.local/share/android/avd"
export NODE_REPL_HISTORY="$HOME/.local/state/node/repl_history"

# ---------- Editor ----------
# Default editor used by git, crontab, etc.
export EDITOR=/usr/bin/helix
export VISUAL=/usr/bin/helix
export SYSTEMD_EDITOR=/usr/bin/helix
export TERMINAL=kitty
# ---------- Starship ----------
export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"

# ---------- PATH ----------
# Personal binaries/scripts
export PATH="$HOME/.local/bin:$HOME/.local/share/cargo/bin:$HOME/.local/share/bun/bin:$HOME/.local/share/deno/bin:$HOME/.local/share/pnpm:$PATH"



# For kitty shell integration 

if test -n "$KITTY_INSTALLATION_DIR"; then
    export KITTY_SHELL_INTEGRATION="enabled"
    autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
    kitty-integration
    unfunction kitty-integration
fi   
