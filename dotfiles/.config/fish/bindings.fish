# ~/.config/fish/bindings.fish
#
# Policy: stock fish where it already matches bash/readline; explicit binds
# only where fish 4.9 leaves the readline key unbound or sends it elsewhere.
# Verified against fish 4.9.3 (2026-10-25).
#
# Terminal-first rule: Alacritty consumes these before fish sees them, so
# never bind them here (they would be dead keys). Current list:
#
#   Ctrl+Shift+V / C / S      paste, copy, paste-selection
#   Ctrl+Shift+K / J / H      scroll line up/down, vi mode
#   Ctrl+Shift+Up / Down / 0  font size up/down/reset
#   Ctrl+Shift+Home / End     scroll to top/bottom
#   Ctrl+Shift+PageUp/PageDn  scroll page up/down
#   Shift+Insert              paste selection
#
# Everything below is a plain Ctrl/Alt combo, so it reaches fish intact.
#
# Keys where fish deliberately stays non-bash (all stock behaviour):
#   Ctrl+R   history pager            (bash: reverse-search-history)
#   Ctrl+S   pager fuzzy search       (bash: forward-search-history)
#   Ctrl+X   copy to system clipboard (bash: prefix key)
#   Ctrl+V   paste from clipboard     (bash: quoted-insert)
#   Ctrl+Z   undo                     (bash: suspend is job control, not readline)
#   Ctrl+\   toggle autosuggestions   (fish-only)
#   Ctrl+Bksp kill one path component (fish default kills the whole argument)

# Ctrl+\ toggles autosuggestions (fish's answer to zsh's autosuggest-toggle).
# fish_autosuggestion_enabled=0 hides suggestions, any other value shows them.
function __toggle_autosuggestion --description 'Toggle fish autosuggestions'
    if test "$fish_autosuggestion_enabled" = 0
        set -g fish_autosuggestion_enabled 1
    else
        set -g fish_autosuggestion_enabled 0
    end
end

function fish_user_key_bindings
    # --- readline parity: gaps in fish's preset keymap --------
    bind ctrl-a beginning-of-line
    bind ctrl-e end-of-line          # fish 4.9 preset opens the `bind` pager here
    bind ctrl-h backward-delete-char # ASCII BS; unbound in the preset keymap
    bind ctrl-k kill-line
    bind ctrl-l clear-screen
    bind ctrl-t transpose-chars
    bind ctrl-y yank
    bind ctrl-_ undo                 # bash undo
    bind ctrl-/ undo
    # bash Ctrl+W = unix-word-rubout, i.e. whitespace-delimited ("big") word.
    # fish stock Ctrl+W kills one path component; Ctrl+Backspace below keeps
    # that finer-grained behaviour.
    bind ctrl-w backward-kill-bigword
    # bash Ctrl+D = delete char, EOF only on an empty line. The preset maps
    # Ctrl+D to plain `exit`, which quits mid-line instead.
    bind ctrl-d delete-or-exit

    # --- fish-only additions ----------------------------------
    bind \x1c __toggle_autosuggestion # Ctrl+\
    # Delete one path component at a time
    # (fish stock Ctrl+Backspace takes out the whole .config/fastfetch/hbd.txt).
    bind ctrl-backspace backward-kill-path-component
end
