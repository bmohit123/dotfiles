# ~/.config/fish/aliases.fish

# ---------- Abbreviations ----------
# Typing the name + Space expands it visibly on your command line, so you can
# still edit the result (add a path, change a flag) and history stores the
# real command. Best for shortcuts.
abbr -a ll 'ls -lA'
abbr -a Up 'sudo pacman -Syu --noconfirm && flatpak update'
abbr -a update-grub 'sudo grub-mkconfig -o /boot/grub/grub.cfg'

# ---------- Aliases ----------
# In fish an alias is literally a one-line function, so it works everywhere
# (interactive, scripts, inside other functions). Best for replacing a real
# command transparently, or for safety like rm -> trash.
alias ls 'lsd'
alias grep 'grep --color=auto'
alias rm 'trash-put'
alias fastfetch1 'fastfetch -c ~/.config/fastfetch/config1.jsonc'

# ---------- yt-dlp ----------
# Old raw yt-dlp aliases removed - yt_downloader replaces them:
#   yt_downloader URL     video up to 1080p, mp4
#   yt_downloader -x URL  audio as mp3 V0 with cover art & tags

# ---------- fzf file picker ----------
# zsh: alias e='helix "$(find | fzf --preview "cat {}")"'
# fish uses ( ) for command substitution, so a function is clearer here.
function hx --description 'edit a file picked with fzf'
    helix (find | fzf --preview 'cat {}')
end

# ---------- colour picker ----------
# Re-implemented as a function so the awk quoting stays sane.
function colorpicker --description 'pick a screen colour and print it as hex'
    dbus-send --print-reply --dest=org.kde.KWin /ColorPicker org.kde.kwin.ColorPicker.pick \
        | awk '/uint32/ { printf "#%06X\n", $2 % 16777216 }'
end
