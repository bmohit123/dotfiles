# ~/.config/fish/functions/sudo.fish
# Wrapper that adds two conveniences:
#   1. `sudo !!` re-runs the previous command from history with sudo in front
#      (fish has no bash/zsh history expansion).
#   2. `sudo nano file` runs Helix instead. Functions are not expanded by sudo,
#      and the old `nano` abbreviation only expanded in command position.
# Every other sudo invocation is passed through untouched.
function sudo --wraps sudo --description 'sudo, plus "sudo !!" and nano -> helix'
    if test (count $argv) -eq 1
        and test "$argv[1]" = '!!'
        set argv $history[1]
    end

    # Walk past sudo's own options to find the command word.
    set -l i 1
    while test $i -le (count $argv)
        set -l arg $argv[$i]
        if test "$arg" = --
            set i (math $i + 1)
            break
        else if string match -qr -- '^-' $arg
            if contains -- $arg -u --user -g --group -p --prompt \
                    -C --close-from -T --command-timeout -r --role \
                    -t --type -U --other-user -h --host -D --chdir -R --chroot
                set i (math $i + 2)
            else
                set i (math $i + 1)
            end
        else
            break
        end
    end

    if test $i -le (count $argv); and test "$argv[$i]" = nano
        set argv[$i] /usr/bin/helix
    end

    command sudo $argv
end
