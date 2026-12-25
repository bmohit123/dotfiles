# =========================================================
# Keybindings
# =========================================================
 
# zsh-vi-mode resets all bindings on init, so custom bindings
# must be registered via this hook to survive.
zvm_after_init() {
  # Ctrl+Right -> move forward one word (^[[1;5C is the terminal escape code)
  bindkey '^[[1;5C' forward-word

  # Ctrl+Left -> move backward one word (^[[1;5D is the terminal escape code)
  bindkey '^[[1;5D' backward-word

  # Ctrl+F -> fzf file picker (no hidden files)
  bindkey '^F' _fzf_file_no_hidden

  # Ctrl+\ -> toggle autosuggestions (useful for screen recordings)
  bindkey '^\' autosuggest-toggle

  # Up/Down -> history search by substring (^[[A/^[[B are up/down arrow escape codes)
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
}

# =========================================================
# Cursor Movement
# =========================================================

# Ctrl+Right -> move forward one word (^[[1;5C is the terminal escape code)
bindkey '^[[1;5C' forward-word

# Ctrl+Left -> move backward one word (^[[1;5D is the terminal escape code)
bindkey '^[[1;5D' backward-word

# Right Arrow -> move right one character (^[[C is the terminal escape code)
bindkey '^[[C' forward-char




# =========================================================
# Delete / Kill
# =========================================================

# Delete -> delete character under cursor (^[[3~ is the terminal escape code)
bindkey '^[[3~' delete-char

# Backspace -> delete character before cursor (^? is the terminal escape code)
bindkey '^?' backward-delete-char

# Ctrl+Backspace -> delete previous word (^H is the terminal escape code; may vary by terminal)
bindkey '^H' backward-kill-word

# Ctrl+Delete -> delete next word (^[[3;5~ is the terminal escape code; may vary by terminal)
bindkey '^[[3;5~' kill-word

# =========================================================
# History
# =========================================================

# Up Arrow -> previous command (^[[A is the terminal escape code)
bindkey '^[[A' up-history

# Down Arrow -> next command (^[[B is the terminal escape code)
bindkey '^[[B' down-history

# Ctrl+F -> fzf file picker (hidden files excluded by default in fzf >= 0.5x)
bindkey '^F' fzf-file-widget


# =========================================================
# Editing
# =========================================================

# Ctrl+L -> clear screen (^L is the terminal escape code)
bindkey '^L' clear-screen

# =========================================================
# Word Navigation (Alt)
# =========================================================


# Alt+. -> insert last argument from previous command (^[. is the terminal escape code)
bindkey '^[.' insert-last-word
