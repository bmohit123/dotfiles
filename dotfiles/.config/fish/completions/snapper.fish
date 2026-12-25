# ~/.config/fish/completions/snapper.fish
#
# snapper ships bash and zsh completions but no fish one, so fish used to fall
# back to plain file completion after `snapper <Tab>`. This mirrors the
# commands/options from /usr/share/bash-completion/completions/snapper.

# ---------------------------------------------------------------------------
# helpers
# ---------------------------------------------------------------------------

function __fish_snapper_configs
    for file in /etc/snapper/configs/*
        test -f $file; and string replace -r '^.*/' '' -- $file
    end
end

function __fish_snapper_templates
    for file in /etc/snapper/config-templates/*
        test -f $file; and string replace -r '^.*/' '' -- $file
    end
end

# ---------------------------------------------------------------------------
# commands
# ---------------------------------------------------------------------------

complete -c snapper -f

complete -c snapper -n '__fish_use_subcommand' -a list-configs -d 'List configs'
complete -c snapper -n '__fish_use_subcommand' -a create-config -d 'Create config'
complete -c snapper -n '__fish_use_subcommand' -a delete-config -d 'Delete config'
complete -c snapper -n '__fish_use_subcommand' -a get-config -d 'Get config'
complete -c snapper -n '__fish_use_subcommand' -a set-config -d 'Set config'
complete -c snapper -n '__fish_use_subcommand' -a list -d 'List snapshots'
complete -c snapper -n '__fish_use_subcommand' -a ls -d 'List snapshots'
complete -c snapper -n '__fish_use_subcommand' -a create -d 'Create snapshot'
complete -c snapper -n '__fish_use_subcommand' -a modify -d 'Modify snapshot'
complete -c snapper -n '__fish_use_subcommand' -a delete -d 'Delete snapshot'
complete -c snapper -n '__fish_use_subcommand' -a remove -d 'Delete snapshot'
complete -c snapper -n '__fish_use_subcommand' -a rm -d 'Delete snapshot'
complete -c snapper -n '__fish_use_subcommand' -a mount -d 'Mount snapshot'
complete -c snapper -n '__fish_use_subcommand' -a umount -d 'Umount snapshot'
complete -c snapper -n '__fish_use_subcommand' -a status -d 'Compare snapshots'
complete -c snapper -n '__fish_use_subcommand' -a diff -d 'Compare snapshots'
complete -c snapper -n '__fish_use_subcommand' -a xadiff -d 'Compare extended attributes'
complete -c snapper -n '__fish_use_subcommand' -a undochange -d 'Undo changes'
complete -c snapper -n '__fish_use_subcommand' -a rollback -d 'Rollback'
complete -c snapper -n '__fish_use_subcommand' -a setup-quota -d 'Setup quota'
complete -c snapper -n '__fish_use_subcommand' -a cleanup -d 'Cleanup snapshots'

# ---------------------------------------------------------------------------
# global options
# ---------------------------------------------------------------------------

complete -c snapper -s q -l quiet -d 'Suppress normal output'
complete -c snapper -s v -l verbose -d 'Increase verbosity'
complete -c snapper -l logger-type -r -f -d 'Set logger type'
complete -c snapper -l debug -d 'Turn on debugging'
complete -c snapper -l utc -d 'Display dates and times in UTC'
complete -c snapper -l iso -d 'Display dates and times in ISO format'
complete -c snapper -s t -l table-style -r -f -d 'Table style (integer)'
complete -c snapper -l abbreviate -d 'Allow abbreviating table columns'
complete -c snapper -l machine-readable -r -f -a 'csv json' -d 'Machine-readable output format'
complete -c snapper -l csvout -d 'Set CSV output format'
complete -c snapper -l jsonout -d 'Set JSON output format'
complete -c snapper -l separator -r -f -d 'CSV separator'
complete -c snapper -l no-headers -d 'Omit CSV headers'
complete -c snapper -s c -l config -r -f -a '(__fish_snapper_configs)' -d 'Config name'
complete -c snapper -l no-dbus -d 'Operate without DBus'
complete -c snapper -s r -l root -r -F -d 'Target root path'
complete -c snapper -s a -l ambit -r -f -d 'Operate in ambit'
complete -c snapper -l version -d 'Print version and exit'
complete -c snapper -l help -d 'Show help'

# ---------------------------------------------------------------------------
# per-command options
# ---------------------------------------------------------------------------

# list-configs
complete -c snapper -n '__fish_seen_subcommand_from list-configs' -l columns -r -f -a 'config subvolume' -d 'Columns to show'

# create-config
complete -c snapper -n '__fish_seen_subcommand_from create-config' -s f -l fstype -r -f -a 'btrfs ext4 lvm\(xfs\) lvm\(ext4\)' -d 'Filesystem type'
complete -c snapper -n '__fish_seen_subcommand_from create-config' -s t -l template -r -f -a '(__fish_snapper_templates)' -d 'Config template'
complete -c snapper -n '__fish_seen_subcommand_from create-config' -F

# delete-config
complete -c snapper -n '__fish_seen_subcommand_from delete-config' -a '(__fish_snapper_configs)'

# get-config
complete -c snapper -n '__fish_seen_subcommand_from get-config' -l columns -r -f -a 'config subvolume' -d 'Columns to show'
complete -c snapper -n '__fish_seen_subcommand_from get-config' -a '(__fish_snapper_configs)'

# set-config
complete -c snapper -n '__fish_seen_subcommand_from set-config' -a '(__fish_snapper_configs)'

# list
complete -c snapper -n '__fish_seen_subcommand_from list ls' -s t -l type -r -f -a 'all single pre-post' -d 'Type of snapshots'
complete -c snapper -n '__fish_seen_subcommand_from list ls' -l disable-used-space -d 'Disable showing used space'
complete -c snapper -n '__fish_seen_subcommand_from list ls' -s a -l all-configs -d 'List snapshots from all configs'
complete -c snapper -n '__fish_seen_subcommand_from list ls' -l columns -r -f \
    -a 'config subvolume number default active type date user used-space cleanup description userdata pre-number post-number post-date read-only' -d 'Columns to show'

# create
complete -c snapper -n '__fish_seen_subcommand_from create' -s t -l type -r -f -a 'single pre post' -d 'Type for snapshot'
complete -c snapper -n '__fish_seen_subcommand_from create' -l pre-number -r -f -d 'Corresponding pre snapshot number'
complete -c snapper -n '__fish_seen_subcommand_from create' -s p -l print-number -d 'Print number of created snapshot'
complete -c snapper -n '__fish_seen_subcommand_from create' -s d -l description -r -f -d 'Description for snapshot'
complete -c snapper -n '__fish_seen_subcommand_from create' -s c -l cleanup-algorithm -r -f \
    -a 'empty-pre-post timeline number' -d 'Cleanup algorithm'
complete -c snapper -n '__fish_seen_subcommand_from create' -s u -l userdata -r -f -d 'Userdata for snapshot'
complete -c snapper -n '__fish_seen_subcommand_from create' -l command -r -f -d 'Run command with pre/post snapshots'
complete -c snapper -n '__fish_seen_subcommand_from create' -l read-only -d 'Create read-only snapshot'
complete -c snapper -n '__fish_seen_subcommand_from create' -l read-write -d 'Create read-write snapshot'
complete -c snapper -n '__fish_seen_subcommand_from create' -l from -r -f -d 'Create from snapshot number'
complete -c snapper -n '__fish_seen_subcommand_from create' -l empty -d 'Create an empty snapshot'

# modify
complete -c snapper -n '__fish_seen_subcommand_from modify' -s d -l description -r -f -d 'Description for snapshot'
complete -c snapper -n '__fish_seen_subcommand_from modify' -s c -l cleanup-algorithm -r -f \
    -a 'empty-pre-post timeline number' -d 'Cleanup algorithm'
complete -c snapper -n '__fish_seen_subcommand_from modify' -s u -l userdata -r -f -d 'Userdata for snapshot'
complete -c snapper -n '__fish_seen_subcommand_from modify' -l read-only -d 'Set snapshot read-only'
complete -c snapper -n '__fish_seen_subcommand_from modify' -l read-write -d 'Set snapshot read-write'
complete -c snapper -n '__fish_seen_subcommand_from modify' -l default -d 'Set snapshot as default'

# delete / remove / rm
complete -c snapper -n '__fish_seen_subcommand_from delete remove rm' -s s -l sync -d 'Sync after deletion'

# status
complete -c snapper -n '__fish_seen_subcommand_from status' -s o -l output -r -F -d 'Save status to file'

# diff
complete -c snapper -n '__fish_seen_subcommand_from diff' -s i -l input -r -F -d 'Read files to diff from file'
complete -c snapper -n '__fish_seen_subcommand_from diff' -l diff-cmd -r -f -d 'Command used for comparing files'
complete -c snapper -n '__fish_seen_subcommand_from diff' -s x -l extensions -r -f -d 'Extra options passed to diff'
complete -c snapper -n '__fish_seen_subcommand_from diff' -F

# xadiff
complete -c snapper -n '__fish_seen_subcommand_from xadiff' -F

# undochange
complete -c snapper -n '__fish_seen_subcommand_from undochange' -s i -l input -r -F -d 'Read files to undo from file'
complete -c snapper -n '__fish_seen_subcommand_from undochange' -F

# rollback
complete -c snapper -n '__fish_seen_subcommand_from rollback' -s p -l print-number -d 'Print number of second created snapshot'
complete -c snapper -n '__fish_seen_subcommand_from rollback' -s d -l description -r -f -d 'Description for snapshots'
complete -c snapper -n '__fish_seen_subcommand_from rollback' -s c -l cleanup-algorithm -r -f \
    -a 'empty-pre-post timeline number' -d 'Cleanup algorithm'
complete -c snapper -n '__fish_seen_subcommand_from rollback' -s u -l userdata -r -f -d 'Userdata for snapshots'

# cleanup
complete -c snapper -n '__fish_seen_subcommand_from cleanup' -l path -r -F -d 'Cleanup all configs affecting path'
complete -c snapper -n '__fish_seen_subcommand_from cleanup' -l free-space -r -f -d 'Try to make space available'
complete -c snapper -n '__fish_seen_subcommand_from cleanup' -a 'empty-pre-post timeline number' -d 'Cleanup algorithm'
