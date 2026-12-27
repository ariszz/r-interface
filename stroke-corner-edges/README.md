# The edges of UIStrokes around rounded and turned frames

White strokes on black in every position, with every join, around frames with a `UICorner` (corners alike and not) and without, thinner and thicker than the radii, with sides at different places between pixels, turned and not. The `limit` scenes find the reach from which a stroke draws past its box, at device scales of 1, 1.25 and 2; there is one Edit take of each.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25 (the `limit` scenes: the one in their names), driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at d3cabda
- `*-this-change.png`: this change (commit 14ea2a9, on main at d3cabda)

Against `*-studio-edit-1.png`:

- `stroke-corners-round`: the second Edit take differs in 54 pixels, by at most 1 of 255; the client differs in 26 pixels, by at most 1 of 255
- `stroke-corners-joins`: the second Edit take differs in 48 pixels, by at most 1 of 255; the client (its first 1450 rows) differs in 8 pixels, by at most 1 of 255
- `stroke-corners-turned`: the second Edit take differs in 630 pixels, by at most 255 of 255, 1 of them by more than 2; the client differs in 74 pixels, by at most 1 of 255
- `stroke-corners-margin`: the second Edit take differs in 184 pixels, by at most 2 of 255; the client differs in 207 pixels, by at most 2 of 255
- `stroke-square-margin`: the second Edit take differs in 143 pixels, by at most 255 of 255, 4 of them by more than 2; the client differs in 31 pixels, by at most 2 of 255
- `stroke-square-limit-1x`: there is only the one take
- `stroke-square-limit-125x`: there is only the one take
- `stroke-square-limit-2x`: there is only the one take
- `stroke-round-limit-1x`: there is only the one take
- `stroke-round-limit-125x`: there is only the one take
- `stroke-round-limit-2x`: there is only the one take
- `stroke-border-offset-radii`: the second Edit take differs in 0 pixels; the client differs in 22 pixels, by at most 1 of 255

`stroke-border-offset-radii` is here for two of its frames only, `3_Inner_Miter_-2` and `3_Inner_Bevel_-2` (the two `Offset` strokes in the recording), so it has no renders: `BorderOffset` itself is not part of this change.

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of the `limit` scenes there is one):

| scene | before | this change |
| --- | --- | --- |
| `stroke-corners-round` | 19,753 | 4 |
| `stroke-corners-joins` | 42,959 | 113 |
| `stroke-corners-turned` | 36,473 | 154 |
| `stroke-corners-margin` | 34,055 | 144 |
| `stroke-square-margin` | 633 | 10 |
| `stroke-square-limit-1x` | 1,481 | 1 |
| `stroke-square-limit-125x` | 1,379 | 18 |
| `stroke-square-limit-2x` | 1,297 | 20 |
| `stroke-round-limit-1x` | 23,949 | 55 |
| `stroke-round-limit-125x` | 22,931 | 91 |
| `stroke-round-limit-2x` | 21,010 | 490 |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
