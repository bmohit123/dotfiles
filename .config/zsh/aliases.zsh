#  Useful aliases
alias ls='lsd'
alias grep='grep --color=auto'
alias ll='ls -lA'

# My personal aliases
alias nano='helix'
alias fastfetch1='fastfetch -c ~/.config/fastfetch/config1.jsonc'
alias Up='sudo pacman -Syu --noconfirm && flatpak update '
alias ls='lsd'
alias rm='trash-put'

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


# Download YouTube audio as MP3
alias ytmp3='yt-dlp -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --add-metadata'

# Download YouTube video in best 1080p
alias ytmp4='yt-dlp -f "bv*[height<=1080]+ba/b[height<=1080]" --merge-output-format mp4'


# To run the roation script
alias r='~/.local/bin/rotate-screen.sh'



weather() {
    local city="${1:-Kathmandu}"
    curl -s "https://wttr.in/${city}?F"
}
