# Powerful but minimal fish configuration
# Environment for every shell, interactive or not (the .zshenv equivalent).
source $__fish_config_dir/env.fish

if status is-interactive
    # zsh prints fastfetch instead of a greeting; blank fish's default greeting.
    set -g fish_greeting ''

    source $__fish_config_dir/options.fish
    source $__fish_config_dir/aliases.fish
    source $__fish_config_dir/bindings.fish
    source $__fish_config_dir/prompt.fish

    if type -q fastfetch; and isatty stdout
        fastfetch   -c examples/8.jsonc
    end
end

thefuck --alias | source
