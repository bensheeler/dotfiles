# tmux popup shell

Press Ctrl+b then Shift+p to open a centered shell at 90% width and height in the active pane's directory. Close the popup on shell exit.

## Approaches

Use the approved native `display-popup` binding in `tmux/.tmux.conf`. The prefix keeps ordinary typing unchanged, and `#{pane_current_path}` follows the split bindings. A separate persistent session would add state and could reopen in a stale directory.
