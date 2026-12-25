# Guard: never load twice (e.g. login shell + interactive shell).
[[ -n "${BASH_XDG_CONFIG_SOURCED:-}" ]] && return
 BASH_XDG_CONFIG_SOURCED=1

# Main Bash configuration.
# This file intentionally keeps the settings together, like a simple .zshrc.

# ---------- Environment and PATH ----------
# Rust/Cargo (kept out of $HOME; see ~/.config/environment.d/10-dev-tool-dirs.conf)
export CARGO_HOME="${CARGO_HOME:-$HOME/.local/share/cargo}"
export RUSTUP_HOME="${RUSTUP_HOME:-$HOME/.local/share/rustup}"
export BUN_INSTALL="${BUN_INSTALL:-$HOME/.local/share/bun}"
export DENO_INSTALL="${DENO_INSTALL:-$HOME/.local/share/deno}"
export PNPM_HOME="${PNPM_HOME:-$HOME/.local/share/pnpm}"
export ANDROID_USER_HOME="${ANDROID_USER_HOME:-$HOME/.local/share/android}"
export ANDROID_AVD_HOME="${ANDROID_AVD_HOME:-$HOME/.local/share/android/avd}"
export NODE_REPL_HISTORY="${NODE_REPL_HISTORY:-$HOME/.local/state/node/repl_history}"

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$HOME/.local/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":$CARGO_HOME/bin:"*) ;;
    *) PATH="$CARGO_HOME/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":$BUN_INSTALL/bin:"*) ;;
    *) PATH="$BUN_INSTALL/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":$DENO_INSTALL/bin:"*) ;;
    *) PATH="$DENO_INSTALL/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":$PNPM_HOME:"*) ;;
    *) PATH="$PNPM_HOME:$PATH" ;;
esac

export PATH
export EDITOR=/usr/bin/helix
export VISUAL=/usr/bin/helix
export SYSTEMD_EDITOR=/usr/bin/helix
export QT_QPA_PLATFORMTHEME=qt6ct
export GTK_THEME_PATH="$HOME/.local/share/themes"
# ---------- History ----------
HISTFILE="$HOME/.local/state/shell/history.bash"
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoredups:erasedups
shopt -s histappend
mkdir -p "${HISTFILE%/*}"

# ---------- Aliases ----------
alias ls='lsd'
alias ll='ls -lah'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias cat_run='xz -T0 -c /dev/zero > /dev/null'
alias fastfetch1='fastfetch -c "$HOME/.config/fastfetch/config1.jsonc"'
alias Up='sudo pacman -Syu --noconfirm && flatpak update'
if command -v bat >/dev/null 2>&1; then
    alias cat='bat --style header --style snip --style changes --style header'
fi

if ! command -v yay >/dev/null 2>&1 && command -v paru >/dev/null 2>&1; then
    alias yay='paru'
fi

alias update-grub='sudo grub-mkconfig -o /boot/grub/grub.cfg'


# ---------- Functions ----------
# "nano" opens Helix. A function (rather than an alias) keeps normal argument
# handling and lets the sudo wrapper below recognise the command word.
nano() {
    if ! command -v helix >/dev/null 2>&1; then
        echo 'nano: helix is not installed' >&2
        return 127
    fi
    command helix "$@"
}

# Functions and aliases are not expanded after sudo, so `sudo nano file` would
# fail. Skip sudo's options, and if the command word is nano, swap it for helix.
# Every other sudo invocation is passed through unchanged.
sudo() {
    local -a args=("$@")
    local i=0

    while (( i < ${#args[@]} )); do
        case ${args[i]} in
            --) i=$((i + 1)); break ;;
            -u|--user|-g|--group|-p|--prompt|-C|--close-from|-T|--command-timeout|\
            -r|--role|-t|--type|-U|--other-user|-h|--host|-D|--chdir|-R|--chroot)
                i=$((i + 2)) ;;
            -*) i=$((i + 1)) ;;
            *)  break ;;
        esac
    done

    if [[ ${args[i]:-} == nano ]]; then
        args[i]=/usr/bin/helix
    fi

    command sudo "${args[@]}"
}

# Open a file selected with fzf in Helix.
hx-select() {
    # Helix is the editor; fzf is an optional fuzzy file picker.
    if ! command -v helix >/dev/null 2>&1; then
        echo 'hx-select: helix is not installed' >&2
        return 1
    fi
    if ! command -v fzf >/dev/null 2>&1; then
        command helix "$@"
        return
    fi

    local file
    file=$(find . -type f -print0 | fzf --read0 --preview 'bat --color=always --style=numbers --line-range=:200 {}') || return
    [[ -n "$file" ]] && command helix "$file"
}
alias hx='hx-select'

# Yazi: change the shell's working directory after exiting Yazi.
y() {
    local tmp cwd
    tmp="$(mktemp -t 'yazi-cwd.XXXXXX')"
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(cat -- "$tmp")" && [[ -n "$cwd" ]] && [[ "$cwd" != "$PWD" ]]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# Suspend the computer after a delay, for example: stop 30m.
stop() {
    local delay=${1:-5m}
    nohup bash -c "sleep '$delay' && systemctl suspend" >/dev/null 2>&1 &
    echo "System will suspend in $delay"
}








if command -v starship >/dev/null 2>&1; then
    export STARSHIP_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/bash/starship.toml"
    eval "$(starship init bash)"
    fi

