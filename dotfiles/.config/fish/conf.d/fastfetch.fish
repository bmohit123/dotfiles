# ~/.config/fish/conf.d/fastfetch.fish
#
# fastfetch ships its own fish completion
# (/usr/share/fish/vendor_completions.d/fastfetch.fish). It starts with a
# global `complete -c fastfetch -f` ("this command never takes files") and
# gives --logo/--config the --exclusive flag (-x), so <Tab> after those
# options only ever offers the built-in logo / preset names - and nothing at
# all once you type a path:
#     fastfetch1 --logo .config<Tab>   -> dead end
#
# But both options also accept paths (--logo an image file, --config a config
# file), so re-register them the way the vendor registers its own path-taking
# options (`-r -F`: requires an argument, force file completion), keeping the
# built-in name lists so logos/presets and file candidates show together.
#
# Deliberately NOT in completions/fastfetch.fish: fish sources only the first
# completion file it finds for a command, so a local one would shadow the
# vendor's completion entirely (no logo/preset lists left).
complete -c fastfetch -l logo -o l -r -F -a '(__fastfetch_complete_logo 2>/dev/null)'
complete -c fastfetch -l config -o c -r -F -a '(__fastfetch_complete_config 2>/dev/null)'
