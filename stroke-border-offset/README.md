# UIStrokes with a BorderOffset, or inside a square frame

Strokes with a `BorderOffset` from below 0 to above it, around round, square and mixed corners, turned and not. `stroke-border-offset-bars`: strokes inside and outside a square frame, see-through and with a `UIGradient`. `stroke-border-offset-thin`: strokes inside frames too small for them. `stroke-border-offset-groups`: such strokes in a plain `Frame` and in `CanvasGroup`s, unresampled, resampled and turned.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at 9f18d91 with the changes this one builds on (up to commit 97b24cc)
- `*-this-change.png`: this change (commit fe2e7c4)

Against `*-studio-edit-1.png`:

- `stroke-border-offset-radii`: the second Edit take differs in 0 pixels; the client differs in 22 pixels, by at most 1 of 255
- `stroke-border-offset-mixed`: the second Edit take differs in 0 pixels; the client differs in 25 pixels, by at most 1 of 255
- `stroke-border-offset-square`: the second Edit take differs in 0 pixels; the client differs in 13 pixels, by at most 255 of 255, 1 of them by more than 2
- `stroke-border-offset-gradient`: the second Edit take differs in 0 pixels; the client differs in 3 pixels, by at most 255 of 255, 1 of them by more than 2
- `stroke-border-offset-bars`: the second Edit take differs in 0 pixels; the client differs in 3,645 pixels, by at most 1 of 255
- `stroke-border-offset-thin`: the second Edit take differs in 0 pixels; the client differs in 14 pixels, by at most 1 of 255
- `stroke-border-offset-groups`: the second Edit take differs in 0 pixels; the client differs in 42 pixels, by at most 2 of 255

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of the `fixtures/` files there is one):

| scene | before | this change |
| --- | --- | --- |
| `stroke-border-offset-radii` | 8,317 | 30 |
| `stroke-border-offset-mixed` | 8,585 | 504 |
| `stroke-border-offset-square` | 15,248 | 38 |
| `stroke-border-offset-gradient` | 2,305 | 68 |
| `stroke-border-offset-bars` | 2,241 | 19 |
| `stroke-border-offset-thin` | 11,666 | 0 |
| `stroke-border-offset-groups` | 29,842 | 11,878 |
| `fixtures/stroke-modes.luau` | 919 | 9 |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
