# ~/.bashrc — the only Bash file kept in $HOME.
# All personal settings live in ~/.config/bash/.bashrc (XDG layout).

# System defaults: bash-completion + PS1 fallback (interactive only).
[[ -r /etc/bash.bashrc ]] && . /etc/bash.bashrc

# Personal Bash configuration.
_bash_xdg="${XDG_CONFIG_HOME:-$HOME/.config}/bash/.bashrc"
[[ -r "$_bash_xdg" ]] && . "$_bash_xdg"
unset _bash_xdg

# . "/home/mb41/.local/share/cargo/env"
