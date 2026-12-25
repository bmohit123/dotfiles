#  Useful aliases
alias ls='lsd'
alias grep='grep --color=auto'
alias ll='ls -lA'

# My personal aliases
alias nano='helix'
alias fastfetch1='fastfetch -c ~/.config/fastfetch/config1.jsonc'
alias Up='sudo pacman -Syu --noconfirm && flatpak update '
alias rm='trash-put'
alias e='helix "$(find | fzf --preview "cat {}")"'
alias colorpicker='dbus-send --print-reply --dest=org.kde.KWin /ColorPicker org.kde.kwin.ColorPicker.pick | awk "/uint32/ { printf \"#%06X\\n\", \$2 % 16777216 }"'



# For Yazi
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# To sleep after certain minute :

stop() {
    local delay=${1:-5m}
    nohup bash -c "sleep $delay && systemctl suspend" >/dev/null 2>&1 &
    echo "System will suspend in $delay"
}

## Run to  update the grub config 
alias update-grub='sudo grub-mkconfig -o /boot/grub/grub.cfg'


# Old raw yt-dlp aliases removed - yt_downloader replaces them:
#   yt_downloader URL     video up to 1080p, mp4
#   yt_downloader -x URL  audio as mp3 V0 with cover art & tags


weather() {
    local city="${1:-Kathmandu}"
    curl -s "https://wttr.in/${city}?F"
}
