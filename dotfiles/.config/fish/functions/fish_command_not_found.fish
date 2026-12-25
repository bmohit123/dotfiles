function fish_command_not_found
    set -l cmd $argv[1]

    set -l insults \
        "'$cmd'? That's exactly why she left you." \
        "Typing '$cmd' with that confidence... no wonder she left." \
        "She didn't leave because of the distance. She left because of '$cmd'." \
        "'$cmd' not found. Just like your girlfriend." \
        "Command not found. Like your relationship, it never existed." \
        "You mistype commands the way you mistyped her name in your texts." \
        "'$cmd'? She saw this side of you and ran." \
        "Even your terminal left you on read." \
        "This is why your ex blocked you everywhere." \
        "Error 404: partner not found. Also '$cmd' not found." \
        "You get commands wrong the same way you got the anniversary wrong." \
        "Your shell doesn't understand you either. Relatable, huh?" \
        "'$cmd' isn't a command. 'Single' is your status though." \
        "She said she needed space. You gave her '$cmd'." \
        "Even Linux can't find what you're looking for. Neither could she." \
        "You have 99 problems and '$cmd' is the least of them." \
        "'$cmd'... and you wonder why nobody texts back." \
        "The only thing you've successfully executed is your own love life." \
        "Your typing has the same energy as your dating profile: confusing and unsuccessful." \
        "Retry. Maybe the command will stay longer than she did."

    set -l pick $insults[(random 1 (count $insults))]

    set_color red --bold
    echo $pick
    set_color normal
    # echo "fish: Unknown command: $cmd"
    echo "" >&2
end
