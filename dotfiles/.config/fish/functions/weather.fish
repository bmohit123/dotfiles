function weather --description 'Show the weather (default city: Kathmandu)'
    set -l city Kathmandu
    test -n "$argv[1]"; and set city $argv[1]
    curl -s "https://wttr.in/$city?F"
end
