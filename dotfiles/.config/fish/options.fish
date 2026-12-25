# ~/.config/fish/options.fish

# ---------- History ----------

# bash/zsh history lives in the shared dir ~/.local/state/shell/
# (history.bash, history.zsh). fish's history path is fixed at
# $XDG_DATA_HOME/fish/fish_history and cannot be redirected.

# HIST_IGNORE_SPACE: don't record commands that start with a space.
# fish exposes this as a hook function instead of an option.
function fish_should_add_to_history
    # $argv[1] is the command line; return 1 to skip saving it.
    string match -qr '^[[:space:]]' -- "$argv[1]"
    and return 1
    return 0
end

# ---------- Shell behaviour ----------
# setopt NOBEEP              -> fish never beeps.
# setopt NUMERIC_GLOB_SORT   -> not configurable in fish (globs sort lexically).
# setopt AUTOCD              -> uncomment the line below to enable it.
# set -g fish_cd_... (no equivalent; use an abbr or function if you want autocd)

# ---------- Completion ----------
# zstyle ':completion:*' menu select  -> fish always shows a pager menu
#                                        (Ctrl+S toggles fuzzy search in it).
# zstyle matcher-list 'm:{a-z}={A-Za-z}' -> fish is case-insensitive by default.
# Colours for the pager come from conf.d/fish_frozen_theme.fish.
