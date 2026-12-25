# Kitty cheatsheet

Config lives in this directory:

- `kitty.conf` — entry point; includes the files below
- `setting.conf` — fonts, colours, layouts, sane key defaults
- `tmux.conf` — tmux-style prefix mode
- `themes/noctalia.conf` — colour theme

Kitty reloads the config automatically. To reload manually press `Ctrl+Shift+F5`.

`kitty_mod` is left at its default (**Ctrl+Shift**), so every `Alt` key stays
free for fish.

---

## tmux mode (prefix = `Ctrl+b`)

Press `Ctrl+b`, release it, then press the command key. The mode exits after one
command, and an unknown key cancels it — just like tmux.

### Panes

| Keys | tmux command | What it does |
|---|---|---|
| `Ctrl+b %` | `split-window -h` | split side by side |
| `Ctrl+b "` | `split-window` | split top / bottom |
| `Ctrl+b ←/→/↑/↓` | `select-pane` | move to the pane in that direction |
| `Ctrl+b Alt+←/→/↑/↓` | `resize-pane` | resize pane (small step) |
| `Ctrl+b Ctrl+←/→/↑/↓` | `resize-pane` | resize pane (large step) |
| `Ctrl+b x` | `kill-pane` | close the current pane |
| `Ctrl+b z` | `resize-pane -Z` | zoom / unzoom the pane |
| `Ctrl+b q` | `display-panes` | show pane numbers and pick one |
| `Ctrl+b o` | `select-pane -t :.+` | next pane |
| `Ctrl+b ;` | `last-pane` | previous active pane |
| `Ctrl+b {` / `}` | `swap-pane -U/-D` | swap pane with previous / next |
| `Ctrl+b !` | `break-pane` | pull the pane out into another window |

### Windows / tabs

| Keys | tmux command | What it does |
|---|---|---|
| `Ctrl+b c` | `new-window` | new tab (same directory) |
| `Ctrl+b ,` | `rename-window` | rename the tab |
| `Ctrl+b &` | `kill-window` | close the tab |
| `Ctrl+b n` / `p` | `next-window` / `previous-window` | next / previous tab |
| `Ctrl+b l` | `last-window` | previously active tab |
| `Ctrl+b w` | `choose-tree -w` | interactive tab picker |
| `Ctrl+b 1` … `9` | `select-window -t :1` … | go to tab 1–9 |
| `Ctrl+b 0` | `select-window -t :0` | go to tab 10 (kitty tabs start at 1) |

> The tab bar is hidden while only one tab exists. Use `Ctrl+b w` to see and
> pick tabs.

### Layouts

| Keys | tmux command | What it does |
|---|---|---|
| `Ctrl+b Space` | `next-layout` | cycle layouts |
| `Ctrl+b Alt+1` | `select-layout even-horizontal` | horizontal layout |
| `Ctrl+b Alt+2` | `select-layout even-vertical` | vertical layout |
| `Ctrl+b Alt+3` | `select-layout main-horizontal` | fat layout |
| `Ctrl+b Alt+4` | `select-layout main-vertical` | tall layout |
| `Ctrl+b Alt+5` | `select-layout tiled` | grid layout |
| `Ctrl+b Ctrl+o` | `rotate-window` | rotate panes |
| `Ctrl+b Shift+E` | `select-layout -E` | spread panes evenly |

### Copy / general

| Keys | tmux command | What it does |
|---|---|---|
| `Ctrl+b [` | `copy-mode` | open scrollback |
| `Ctrl+b PageUp/PageDown` | `copy-mode -u` | scroll the scrollback |
| `Ctrl+b ]` | `paste-buffer` | paste from clipboard |
| `Ctrl+b ?` | `list-keys` | searchable command palette |
| `Ctrl+b :` | `command-prompt` | kitty shell (command prompt) |
| `Ctrl+b Ctrl+b` | `send-prefix` | send `Ctrl+b` to the shell |

> `Ctrl+b` is also fish's `backward-char`. Use the Left arrow for that, or
> press `Ctrl+b Ctrl+b` to send it to fish.

### tmux commands kitty cannot emulate

| tmux | Why |
|---|---|
| `d` `detach-client` | kitty has no server/client split; closing the OS window ends the session |
| `s` `choose-tree -s` | no tmux sessions |
| `(` `)` `switch-client` | no tmux clients |
| `$` `rename-session` | no tmux sessions |
| `#` `=` `-` buffers | kitty has no buffer chooser |
| `t` `clock-mode`, `~` `show-messages` | no equivalent |
| `f` `find-window`, `.` `move-window`, `'` `select-window` | no equivalent |
| `M` `select-pane -m`, `D` `choose-client`, `L` `switch-client -l` | no equivalent |

---

## Kitty defaults (Ctrl+Shift as the main modifier)

Kitty's built-in shortcuts use `Ctrl+Shift`. Fish does not use these, so there
are no conflicts. You can mostly ignore them and use the `Ctrl+b` mode instead.

### Tabs

| Keys | Action |
|---|---|
| `Ctrl+Shift+T` | new tab (current directory) |
| `Ctrl+Shift+Q` | close tab |
| `Ctrl+Shift+Alt+T` | rename tab |
| `Ctrl+Shift+←` / `Ctrl+Shift+→` | previous / next tab |
| `Ctrl+Tab` / `Ctrl+Shift+Tab` | next / previous tab |
| `Ctrl+Shift+1` … `9` | go to tab 1–9 |

### Panes / windows

| Keys | Action |
|---|---|
| `Ctrl+Shift+Enter` | new pane (current directory) |
| `Ctrl+Shift+W` | close pane |
| `Ctrl+Shift+[` / `Ctrl+Shift+]` | previous / next pane |
| `Ctrl+Shift+B` / `Ctrl+Shift+F` | move pane backward / forward |

### Scrolling and fonts

| Keys | Action |
|---|---|
| `Ctrl+Shift+↑` / `Ctrl+Shift+↓` | scroll one line |
| `Ctrl+Shift+PageUp` / `PageDown` | scroll one page |
| `Ctrl+Shift+Home` / `End` | top / bottom of scrollback |
| `Ctrl+Shift+H` | open scrollback in a pager |
| `Ctrl+=` / `Ctrl+-` | increase / decrease font size |
| `Ctrl+0` | reset font size |

### Clipboard

| Keys | Action |
|---|---|
| `Ctrl+Shift+C` | copy selection |
| `Ctrl+Shift+V` | paste clipboard |
| `Ctrl+Shift+S` | paste primary selection |
| `Ctrl+Insert` | copy selection |
| `Shift+Insert` | paste clipboard |

All `Alt` keys (`Alt+C/V/S/O/F/B/T/W/E/U/L`, `Alt+←/→/↑/↓`, `Alt+Enter`,
`Alt+Backspace`, ...) belong to fish. `Ctrl+Backspace` is left unbound, so the
shell gets its normal delete-word-backward.

---

## Layouts

The startup layout is **splits**, which behaves like tmux panes. Other layouts
are still available through `Ctrl+b Space` or `Ctrl+b Alt+1..5`.

New panes and tabs inherit the current working directory.

---

## Useful non-tmux shortcuts

| Keys | Action |
|---|---|
| `Ctrl+Shift+F2` | edit this config |
| `Ctrl+Shift+F3` | command palette (also `Ctrl+b ?`) |
| `Ctrl+Shift+F5` | reload config |
| `Ctrl+Shift+U` | insert a Unicode character |
| `Ctrl+Shift+E` | open URL with the keyboard |
| `Ctrl+Shift+F11` | fullscreen |
| `Ctrl+Shift+F10` | maximise |
