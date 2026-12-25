# Fish completion for the umbriel Wayland compositor (umbriel 0.1.0).
# Generated from `umbriel --help` and `umbriel msg --help`.
# Re-generate after an umbriel upgrade if new actions appear.

function __umbriel_path_prefix
    set -l tokens (commandline -opc)
    if test (count $tokens) -gt 0
        set -e tokens[1]
    end
    for segment in $argv
        if test (count $tokens) -eq 0; or test $tokens[1] != $segment
            return 1
        end
        set -e tokens[1]
    end
    return 0
end

function __umbriel_exact_path
    set -l tokens (commandline -opc)
    if test (count $tokens) -gt 0
        set -e tokens[1]
    end
    if test (count $tokens) -ne (count $argv)
        return 1
    end
    for segment in $argv
        if test $tokens[1] != $segment
            return 1
        end
        set -e tokens[1]
    end
    return 0
end

function __umbriel_at_pos
    set -l wanted $argv[1]
    set -e argv[1]
    set -l tokens (commandline -opc)
    if test (count $tokens) -gt 0
        set -e tokens[1]
    end
    for segment in $argv
        if test (count $tokens) -eq 0; or test $tokens[1] != $segment
            return 1
        end
        set -e tokens[1]
    end
    set -l seen 0
    for token in $tokens
        if not string match -qr '^-' -- $token
            set seen (math $seen + 1)
        end
    end
    test $seen -eq $wanted
end

function __umbriel_outputs
    umbriel outputs 2>/dev/null | awk '/^[^ \t]/ {print $1}'
end

# --- top-level flags -------------------------------------------------------
complete -c umbriel -n '__umbriel_path_prefix' -s s -r -a '(__fish_complete_command)' -d 'Spawn a command once the compositor starts'
complete -c umbriel -n '__umbriel_path_prefix' -s c -r -F -d 'Use this config file'
complete -c umbriel -n '__umbriel_path_prefix' -s h -l help -d 'Show help'
complete -c umbriel -n '__umbriel_path_prefix' -s v -l version -d 'Print version'

# --- top-level commands ----------------------------------------------------
complete -c umbriel -n '__umbriel_exact_path' -f -a 'msg' -d 'Send an action to the running compositor'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'input-capture-revoke' -d 'Forget capture permission and stop sessions using it'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'output-create' -d 'Create a virtual output (optional mode, e.g. 1920x1080@60)'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'output-destroy' -d 'Destroy a virtual output'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'config-replace' -d 'Load and watch a different config file'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'input-capture-permissions' -d 'List remembered input capture grants'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'effects' -d 'Inspect effect presets, pools, and owner selections'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'windows' -d 'List windows (app id and title)'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'focused-window' -d 'Print the focused window (app id and title)'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'workspaces' -d 'List workspaces and their layouts'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'submap' -d 'Show the active keybind submap'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'layers' -d 'List layer-shell surfaces'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'outputs' -d 'List outputs and modes'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'color' -d 'Show color-management state'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'tearing' -d 'Show tearing-control state'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'keyboard-layouts' -d 'List keyboard layouts'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'subscribe' -d 'Stream events as JSON lines'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'config' -d 'Validate or inspect the configuration'
complete -c umbriel -n '__umbriel_exact_path' -f -a 'help' -d 'Show help'

# --- config subcommands ----------------------------------------------------
complete -c umbriel -n '__umbriel_exact_path config' -f -a 'validate' -d 'Check the config file'
complete -c umbriel -n '__umbriel_exact_path config' -f -a 'schema' -d 'Describe every config key'
complete -c umbriel -n '__umbriel_path_prefix config validate' -l json -d 'List diagnostics as JSON'
complete -c umbriel -n '__umbriel_path_prefix config validate' -s c -r -F -d 'Config file to validate'
complete -c umbriel -n '__umbriel_path_prefix config schema' -l json -d 'Describe keys as JSON'
complete -c umbriel -n '__umbriel_at_pos 0 config-replace' -F -d 'Config file to load'

# --- msg actions -----------------------------------------------------------
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'spawn' -d 'Run a command with a launch activation token'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'screencast-clear' -d 'Pause the screencast and stop following'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'screencast-follow-output' -d 'Follow the focused output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'screencast-follow-stop' -d 'Stop following and keep the current target'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'screencast-follow-window' -d 'Follow the focused window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'screencast-set-output' -d 'Share the focused output, or the selected output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'screencast-set-window' -d 'Share the focused window, or the selected window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-focus-first' -d 'Focus the first column in the workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-focus-last' -d 'Focus the last column in the workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-focus-tab' -d 'Focus a tab of the focused tab group by its position'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-focus-tab-next' -d 'Focus the next tab in the focused tab group'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-focus-tab-previous' -d 'Focus the previous tab in the focused tab group'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-focus-down' -d 'Focus the output below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-focus-left' -d 'Focus the output to the left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-focus-next' -d 'Focus the next output, wrapping around'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-focus-previous' -d 'Focus the previous output, wrapping around'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-focus-right' -d 'Focus the output to the right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-focus-up' -d 'Focus the output above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus' -d 'Focus a window, revealing it from a hidden scratchpad'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-down' -d 'Focus the next window down in the column'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-last' -d 'Focus the previously focused window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-left' -d 'Focus the window to the left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-next' -d 'Focus the next window in layout order'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-or-output-down' -d 'Focus down, or the output below at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-or-output-left' -d 'Focus left, or the output left at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-or-output-right' -d 'Focus right, or the output right at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-or-output-up' -d 'Focus up, or the output above at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-or-workspace-down' -d 'Focus down, or the next workspace at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-or-workspace-up' -d 'Focus up, or the previous workspace at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-previous' -d 'Focus the previous window in layout order'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-right' -d 'Focus the window to the right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-switch-floating' -d 'Focus the last window of the opposite floating state'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-up' -d 'Focus the next window up in the column'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-focus-warp' -d 'Focus or reveal a window and warp the cursor to it'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-focus-last' -d 'Focus the previously active workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-center' -d 'Center the focused column in the viewport'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-left' -d 'Move the focused column one position left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-right' -d 'Move the focused column one position right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-first' -d 'Move the focused column to the first position'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-last' -d 'Move the focused column to the last position'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-output-down' -d 'Move the focused column to the output below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-output-left' -d 'Move the focused column to the output left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-output-right' -d 'Move the focused column to the output right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-output-up' -d 'Move the focused column to the output above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-master-count-decrease' -d 'Demote the last master window to the stack'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-master-count-increase' -d 'Promote the first stack window to master'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-scroll-down' -d 'Scroll the strip toward its end'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-scroll-drag' -d 'Pan the strip while the bound button is held'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-scroll-left' -d 'Scroll the strip toward its start'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-scroll-right' -d 'Scroll the strip toward its end'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-scroll-up' -d 'Scroll the strip toward its start'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'layout-toggle-split' -d 'Toggle the focused tile\'s dwindle split direction'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-center' -d 'Center the focused floating window on its output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-clear-region' -d 'Restore the window\'s normal position and size'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-consume-from-left' -d 'Pull the left column\'s window into the focused column'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-consume-from-right' -d 'Pull the right column\'s window into the focused column'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-consume-left' -d 'Stack the focused window into the column left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-consume-or-expel-left' -d 'Split the window out, or stack it into the column left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-consume-or-expel-right' -d 'Split the window out, or stack it into the column right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-consume-right' -d 'Stack the focused window into the column right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-cycle-primary-extent' -d 'Cycle the focused area\'s primary extent through presets'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-cycle-primary-extent-back' -d 'Cycle the primary extent presets in reverse'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-cycle-secondary-extent' -d 'Cycle the focused area\'s secondary extent through presets'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-cycle-secondary-extent-back' -d 'Cycle the secondary extent presets in reverse'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-modify-height-down' -d 'Resize the focused window from its bottom edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-modify-height-up' -d 'Resize the focused window from its top edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-modify-primary-extent' -d 'Change the focused area\'s primary extent by a fraction'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-modify-secondary-extent' -d 'Change the focused area\'s secondary extent by a fraction'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-modify-width-left' -d 'Resize the focused column from its left edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-modify-width-right' -d 'Resize the focused column from its right edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-by' -d 'Move the floating window by logical pixels'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-down' -d 'Move down in its column, or a float to the bottom edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-left' -d 'Move the focused window left, or a float to the left edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-or-output-down' -d 'Move down, or the column to the output below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-or-output-left' -d 'Move the column left, or to the output left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-or-output-right' -d 'Move the column right, or to the output right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-or-output-up' -d 'Move up, or the column to the output above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-or-workspace-down' -d 'Move down, or to the next workspace at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-or-workspace-up' -d 'Move up, or to the previous workspace at the edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-right' -d 'Move the focused window right, or a float to the right edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to' -d 'Move the floating window to an anchored position'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-output-down' -d 'Move the focused window to the output below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-output-left' -d 'Move the focused window to the output left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-output-next' -d 'Move the focused window to the next output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-output-previous' -d 'Move the focused window to the previous output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-output-right' -d 'Move the focused window to the output right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-output-up' -d 'Move the focused window to the output above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-up' -d 'Move up in its column, or a float to the top edge'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-set-primary-extent' -d 'Set the focused area\'s primary extent fraction'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-set-region' -d 'Place the stacking window in a half or quarter'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-set-secondary-extent' -d 'Set the focused area\'s secondary extent fraction'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-swap-down' -d 'Swap with the window below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-swap-left' -d 'Swap with the window to the left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-swap-next' -d 'Swap with the next window in layout order'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-swap-previous' -d 'Swap with the previous window in layout order'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-swap-right' -d 'Swap with the window to the right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-swap-up' -d 'Swap with the window above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-hide-tab-bar' -d 'Hide the focused tab group\'s bar; its tabs take the space'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-tab-next' -d 'Move the focused tab one place later among its tabs'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-tab-previous' -d 'Move the focused tab one place earlier among its tabs'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-set-display' -d 'Show the rows around the focused window as tabs or stacked'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-show-tab-bar' -d 'Show the focused tab group\'s bar'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-toggle-tab-bar' -d 'Show or hide the focused tab group\'s bar'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-toggle-tabbed' -d 'Tab the rows around the focused window, or stack its tabs'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-close' -d 'Close the focused window, or the given window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-kill' -d 'Kill the process owning the focused or given window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-minimize' -d 'Minimize the focused floating window, or the given window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-restore-minimized' -d 'Restore the latest minimized window on this workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-toggle-floating' -d 'Float or tile the focused window, or the given window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-toggle-fullscreen' -d 'Toggle fullscreen or exit a window covering the focus'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-toggle-maximize' -d 'Toggle full width for the focused column'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-toggle-maximize-to-edges' -d 'Toggle maximize without gaps, struts, or borders'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-toggle-pinned' -d 'Pin the focused window above other windows'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'scratchpad-focus-next' -d 'Focus the next visible scratchpad window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'scratchpad-toggle' -d 'Show or hide the selected scratchpad windows'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'scratchpad-window-show-next' -d 'Show only the next scratchpad window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'scratchpad-window-show-previous' -d 'Show only the previous scratchpad window'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-scratchpad' -d 'Move the focused window into a scratchpad'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-restore-from-scratchpad' -d 'Return a scratchpad window to its saved workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-toggle-scratchpad' -d 'Move the focused window to or from a scratchpad'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-workspace' -d 'Move the focused column to the selected workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-workspace-next' -d 'Move the focused column to the next workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'column-move-to-workspace-previous' -d 'Move the focused column to the previous workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-workspace' -d 'Move the focused window to the selected workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-workspace-next' -d 'Move the focused window to the next workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-workspace-previous' -d 'Move the focused window to the previous workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-workspace-silent' -d 'Move the focused window to the selected workspace silently'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-workspace-silent-next' -d 'Move the focused window to the next workspace silently'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'window-move-to-workspace-silent-previous' -d 'Move the focused window to the previous workspace silently'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-down' -d 'Move the focused workspace down the list'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output' -d 'Move the active or selected workspace to an output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output-down' -d 'Move the workspace to the output below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output-left' -d 'Move the workspace to the output left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output-next' -d 'Move the workspace to the next output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output-previous' -d 'Move the workspace to the previous output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output-right' -d 'Move the workspace to the output right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-to-output-up' -d 'Move the workspace to the output above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-move-up' -d 'Move the focused workspace up the list'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-next' -d 'Switch to the next workspace on this output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-previous' -d 'Switch to the previous workspace on this output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-set-layout' -d 'Set the active workspace\'s layout mode'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-swap-active-output-down' -d 'Swap active workspace windows with the output below'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-swap-active-output-left' -d 'Swap active workspace windows with the output left'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-swap-active-output-next' -d 'Swap active workspace windows with the next output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-swap-active-output-previous' -d 'Swap active workspace windows with the previous output'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-swap-active-output-right' -d 'Swap active workspace windows with the output right'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-swap-active-output-up' -d 'Swap active workspace windows with the output above'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-switch' -d 'Switch to the selected workspace'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'workspace-toggle-show-desktop' -d 'Minimize or restore the workspace\'s floating windows'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'overview-close' -d 'Close the workspace overview'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'overview-open' -d 'Open the workspace overview'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'overview-toggle' -d 'Open or close the workspace overview'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'cheatsheet-close' -d 'Hide the keybind cheatsheet'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'cheatsheet-open' -d 'Show the keybind cheatsheet'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'cheatsheet-toggle' -d 'Show or hide the keybind cheatsheet'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'config-reload' -d 'Reload the configuration file'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'cursor-hide' -d 'Hide the cursor until pointer activity'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'cursor-show' -d 'Show the cursor and restart its inactivity timeout'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'dpms-off' -d 'Power off one output, or every output when bare'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'dpms-on' -d 'Power on one output, or every output when bare'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-border-cycle' -d 'Cycle the current or named border pool'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-border-reset' -d 'Clear runtime state and resolve configuration'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-border-set' -d 'Select a border preset/pool, or suppress with off'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-border-toggle' -d 'Toggle border-slot suppression'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-cursor-cycle' -d 'Cycle the current or named cursor pool'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-cursor-reset' -d 'Clear runtime state and resolve configuration'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-cursor-set' -d 'Select a cursor preset/pool, or suppress with off'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-cursor-toggle' -d 'Toggle cursor-slot suppression'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-screen-cycle' -d 'Cycle the current or named screen pool'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-screen-reset' -d 'Clear runtime state and resolve configuration'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-screen-set' -d 'Select a screen preset/pool, or suppress with off'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-screen-toggle' -d 'Toggle screen-slot suppression'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-window-cycle' -d 'Cycle the current or named window pool'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-window-reset' -d 'Clear runtime state and resolve configuration'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-window-set' -d 'Select a window preset/pool, or suppress with off'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'effect-window-toggle' -d 'Toggle window-slot suppression'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'keyboard-layout-next' -d 'Switch one keyboard to its next configured layout'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-disable' -d 'Remove an output from the desktop'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-enable' -d 'Add an output to the desktop'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-sdr-white' -d 'Set an output\'s live SDR reference white in cd/m2'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'output-toggle' -d 'Add or remove an output from the desktop'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'session-quit' -d 'Quit the session, confirming first unless told to skip'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'shortcuts-inhibit-toggle' -d 'Toggle shortcuts inhibition for the focused surface'
complete -c umbriel -n '__umbriel_exact_path msg' -f -a 'submap' -d 'Enter a submap layer, or leave one with \'reset\''

# --- flags accepted after a msg action -------------------------------------
complete -c umbriel -n '__umbriel_path_prefix msg' -l window -r -d 'Window id'
complete -c umbriel -n '__umbriel_path_prefix msg' -l output -r -a '(__umbriel_outputs)' -d 'Output name'

# --- msg action arguments --------------------------------------------------
complete -c umbriel -n '__umbriel_at_pos 0 msg spawn' -f -a '(__fish_complete_command)'
complete -c umbriel -n '__umbriel_at_pos 0 msg column-focus-tab' -f -a '1 2 3 4 5 6 7 8 9' -d 'Tab position'
complete -c umbriel -n '__umbriel_at_pos 0 msg column-set-display' -f -a 'normal tabbed'
complete -c umbriel -n '__umbriel_at_pos 0 msg window-set-region' -f -a 'left right top bottom top_left top_right bottom_left bottom_right'
complete -c umbriel -n '__umbriel_at_pos 0 msg workspace-set-layout' -f -a 'scrolling dwindle master stacking toggle'
complete -c umbriel -n '__umbriel_at_pos 0 msg submap' -f -a 'reset' -d 'Leave the active submap'
complete -c umbriel -n '__umbriel_at_pos 0 msg session-quit' -f -a 'skip-confirmation'
complete -c umbriel -n '__umbriel_at_pos 0 msg input-capture-revoke' -f -a 'all' -d 'Revoke every capture grant'
complete -c umbriel -n '__umbriel_at_pos 0 msg subscribe' -f -a 'theme overview keyboard_layout windows workspaces submap screencast layers outputs' -d 'Event type'
complete -c umbriel -n '__umbriel_at_pos 0 msg output-create' -f -a 'HEADLESS-1 HEADLESS-2' -d 'Virtual output name'
complete -c umbriel -n '__umbriel_at_pos 1 msg output-create' -f -a '1920x1080@60 2560x1440@60 3840x2160@60' -d 'Mode'
complete -c umbriel -n '__umbriel_at_pos 0 msg output-destroy' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg output-disable' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg output-enable' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg output-toggle' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg dpms-off' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg dpms-on' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg screencast-set-output' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg workspace-switch' -f -a '1 2 3 4 5 6 7 8 9'
complete -c umbriel -n '__umbriel_at_pos 0 msg column-move-to-workspace' -f -a '1 2 3 4 5 6 7 8 9'
complete -c umbriel -n '__umbriel_at_pos 0 msg window-move-to-workspace' -f -a '1 2 3 4 5 6 7 8 9'
complete -c umbriel -n '__umbriel_at_pos 0 msg window-move-to-workspace-silent' -f -a '1 2 3 4 5 6 7 8 9'
complete -c umbriel -n '__umbriel_at_pos 0 msg workspace-move-to-output' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 1 msg workspace-move-to-output' -f -a '1 2 3 4 5 6 7 8 9'
complete -c umbriel -n '__umbriel_at_pos 0 msg window-move-to' -f -a 'top_left top top_right left center right bottom_left bottom bottom_right' -d 'Anchor'
complete -c umbriel -n '__umbriel_at_pos 0 msg effect-border-set' -f -a 'off'
complete -c umbriel -n '__umbriel_at_pos 0 msg effect-cursor-set' -f -a 'off'
complete -c umbriel -n '__umbriel_at_pos 0 msg effect-screen-set' -f -a 'off'
complete -c umbriel -n '__umbriel_at_pos 0 msg effect-window-set' -f -a 'off'
complete -c umbriel -n '__umbriel_at_pos 0 msg effect-screen-reset' -f -a '(__umbriel_outputs)'
complete -c umbriel -n '__umbriel_at_pos 0 msg effect-screen-toggle' -f -a '(__umbriel_outputs)'
