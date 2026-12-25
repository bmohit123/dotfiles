# ~/.config/fish/conf.d/theme.fish
# Makes fish's syntax highlighting / autosuggestions look like the zsh setup.

# --- base ---
set -g fish_color_normal normal

# --- commands / keywords ---
set -g fish_color_command green
set -g fish_color_keyword yellow

# --- text ---
set -g fish_color_quote yellow
set -g fish_color_param magenta
set -g fish_color_option cyan
set -g fish_color_comment brblack
set -g fish_color_escape cyan
set -g fish_color_operator blue --bold

# --- redirection / separators ---
set -g fish_color_redirection normal
set -g fish_color_end normal

# --- errors / valid paths ---
set -g fish_color_error red --bold
# modifiers only: fish adds these to the parameter colour, so existing paths
# render as underlined magenta (FSH path-to-dir = magenta,underline).
set -g fish_color_valid_path --underline

# --- matching / selection ---
set -g fish_color_match --background=blue
set -g fish_color_selection --background=brblack
set -g fish_color_search_match --background=blue

# --- autosuggestion (zsh-autosuggestions fg=8) ---
set -g fish_color_autosuggestion brblack

# --- misc (only used by the built-in prompt, which starship replaces) ---
set -g fish_color_cwd green
set -g fish_color_cwd_root red
set -g fish_color_user green
set -g fish_color_host normal
set -g fish_color_host_remote yellow
set -g fish_color_status red
set -g fish_color_cancel red
set -g fish_color_gray brblack
set -g fish_color_history_current blue --bold

# --- completion pager (zsh: compinit "menu select", default list colours) ---
set -g fish_pager_color_prefix cyan
set -g fish_pager_color_completion normal
set -g fish_pager_color_description brblack
set -g fish_pager_color_progress brblack
set -g fish_pager_color_selected_background --background=blue
set -g fish_pager_color_selected_prefix normal
set -g fish_pager_color_selected_completion normal
set -g fish_pager_color_selected_description normal
