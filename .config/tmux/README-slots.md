# tmux slots (sidecar v2)

One window: a left column (dev, notes) and a right column (Claude, the "sidecar").
Each column normally shows one pane; the rest wait in the `_slots` session.
Right-column panes get `@sidecar`, so they keep the periwinkle border and the `s` marker.

Start: `txs` (alias for `tmuxinator start slots`): ~ on the left, sidecar slot `o` on the
right at 30% width (as in v1). Start Claude yourself.

## Slots
Mode keys come in Dvorak mirror pairs (same finger, other hand): `y` or `f` for slots,
`e` or `t` for split. Tables show the left-hand key.

| Key              | Pane            | Side  |
|------------------|-----------------|-------|
| prefix y u       | ~ (dev)         | left  |
| prefix y e       | notes           | left  |
| prefix y o/k/j/q | Claude sessions | right |
| prefix y p . , ' | more Claude     | right |

A missing slot is created on first press: a shell in ~ (u), a shell in the notes
folder (e), or a plain shell in ~ for the sidecar slots; Claude is never started for you.
Zoom for `. , '` is the shifted key: `> < "`.

## Modes
| Key               | Effect                                           |
|-------------------|--------------------------------------------------|
| prefix y <letter> | fill its own side; the other side stays           |
| prefix y <LETTER> | fill the whole window (zoom)                      |
| prefix e <letter> | split it into its side beside the current pane    |
| prefix e <self>   | bring back what this pane parked or replaced (replaced one returns above) |
| prefix z          | tmux default zoom toggle on the focused pane      |

To expand a pane within its side and contract it again, staying in it: `prefix y o`, then
`prefix e o`. Parked panes come back even without a letter.
After `prefix f k` replaces `o`, `prefix e k` (or `prefix e o`) puts `o` back above `k`.

If a side is empty (its last pane was closed), the slot comes back as a full-height column
(sidecar 30%).

## Unchanged
tmux defaults (incl. `"` and `%` splits), h/j/k/l navigation, H/J/K/L resize,
a (last-window), B (status bar). find-window moved from f to g; the clock (t) is gone.

## Files
- `~/.config/tmux/slots.conf`: v2 bindings
- `~/scripts/slot`: show/zoom/split logic
- `~/.config/tmuxinator/slots.yml`: startup
- `~/.config/tmux/sidecar.conf`: v1 hooks and bindings, moved out of tmux.conf unchanged

## Switching back to v1
In `tmux.conf`, comment `source-file .../slots.conf` and uncomment
`source-file .../sidecar.conf`, restart the tmux server, and use
`txss` (`tmuxinator start session`). Once v2 sticks, drop `txss`,
`session.yml`, `sidecar.conf`, and `sidecar-init.sh`.
