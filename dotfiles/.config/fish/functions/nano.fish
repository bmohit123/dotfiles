# ~/.config/fish/functions/nano.fish
# "nano" opens Helix. A function works from anywhere (not just command
# position), so `sudo nano file` can be handled by the sudo wrapper too.
function nano --wraps helix --description 'open Helix (nano replacement)'
    if not type -q helix
        echo 'nano: helix is not installed' >&2
        return 127
    end
    command helix $argv
end
