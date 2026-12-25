# Kitty cheatsheet

Config lives in this directory:

- `kitty.conf` — entry point; includes the files below
- `setting.conf` — fonts, colours, layouts, sane key defaults
- `tmux.conf` — tmux-style prefix mode
- `themes/noctalia.conf` — colour theme

Kitty reloads the config automatically. To reload manually press `Alt+F5`.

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
| `Ctrl+b l` | `last-window` | previous tab (closest equivalent) |
| `Ctrl+b w` | `choose-tree -w` | interactive tab picker |
| `Ctrl+b 1` … `9` | `select-window -t :1` … | go to tab 1–9 |
| `Ctrl+b 0` | `select-window -t :0` | go to tab 10 (kitty tabs start at 1) |

> The tab bar is hidden for a cleaner look. Use `Ctrl+b w` (or `Alt+Shift+W`)
> to see and pick tabs.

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

## Kitty defaults (Alt as the main modifier)

`kitty_mod` is set to **Alt**, so all of kitty's built-in shortcuts use Alt.

### Tabs

| Keys | Action |
|---|---|
| `Alt+T` | new tab (current directory) |
| `Alt+Q` | close tab |
| `Alt+Shift+T` | rename tab |
| `Alt+Shift+W` | tab picker |
| `Alt+←` / `Alt+→` | previous / next tab |
| `Ctrl+Tab` / `Ctrl+Shift+Tab` | next / previous tab |

### Panes / windows

| Keys | Action |
|---|---|
| `Alt+Enter` | new pane (current directory) |
| `Alt+W` | close pane |
| `Alt+[` / `Alt+]` | previous / next pane |
| `Alt+Shift+←` / `Alt+Shift+→` | move pane backward / forward |
| `Alt+1` … `Alt+0` | focus pane 1–10 |

### Scrolling and fonts

| Keys | Action |
|---|---|
| `Alt+↑` / `Alt+↓` | scroll one line |
| `Alt+PageUp` / `Alt+PageDown` | scroll one page |
| `Alt+Home` / `Alt+End` | top / bottom of scrollback |
| `Alt+H` | open scrollback in a pager |
| `Ctrl+=` / `Ctrl+-` | increase / decrease font size |
| `Alt+Shift+0` | reset font size |

### Clipboard

| Keys | Action |
|---|---|
| `Ctrl+Shift+C` | copy selection |
| `Ctrl+Shift+V` | paste clipboard |
| `Ctrl+Shift+S` | paste primary selection |
| `Ctrl+Insert` | copy selection |
| `Shift+Insert` | paste clipboard |

`Alt+C`, `Alt+V`, `Alt+S` and `Alt+O` are deliberately freed so the shell keeps
its normal readline bindings. `Alt+F` / `Alt+B` (forward/backward word) are
freed for the same reason. `Ctrl+Backspace` is left unbound, so the shell gets
its normal delete-word-backward.

---

## Layouts

The startup layout is **splits**, which behaves like tmux panes. Other layouts
are still available through `Ctrl+b Space` or `Ctrl+b Alt+1..5`.

New panes and tabs inherit the current working directory.

---

## Useful non-tmux shortcuts

| Keys | Action |
|---|---|
| `Alt+F2` | edit this config |
| `Alt+F3` | command palette |
| `Alt+F5` | reload config |
| `Alt+U` | insert a Unicode character |
| `Alt+E` | open URL with the keyboard |
| `Alt+F11` | fullscreen |
| `Alt+F10` | maximise |
