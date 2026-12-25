# ~/.config/fish/prompt.fish
# Fish port of ~/.config/zsh/prompt.zsh
#
# Starship renders the prompt for both shells and both read the same
# starship.toml (STARSHIP_CONFIG), so the prompt is pixel-for-pixel identical.
# If starship is not installed, fish falls back to the plain prompt in
# functions/fish_prompt.fish.
if type -q starship
    starship init fish | source
end
