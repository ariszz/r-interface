# UIShadow strength, corners and hard edges

`shadow-shapes`: shadows without their frames, of boxes thin and small against the blur, with unequal corners, `Spread`, `Offset`, `Transparency` and `Inset`. `shadow-hard`: `BlurRadius` 0 and just above it. `shadow-closing`: `Inset` shadows whose `Spread` closes the hole. `shadow-corners` and `shadow-corner-rules`: one round corner of each shadow, to count the straight segments that draw it. `shadow-limit` and `shadow-limit-2x`: boxes a little less and a little more deep than the shadow reaches; at a device scale of 2 there is one take.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25 (`shadow-limit-2x`: 2), driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-main.png`: main at b3142c0
- `*-this-change.png`: with the change

Against `*-studio-edit-1.png`:

- `shadow-shapes`: the second Edit take differs in 0 pixels; the client differs in 3 pixels, by at most 1 of 255
- `shadow-hard`: the second Edit take differs in 0 pixels; the client differs in 5 pixels, by at most 1 of 255
- `shadow-closing`: the second Edit take differs in 0 pixels; the client differs in 2 pixels, by at most 1 of 255
- `shadow-corners`: the second Edit take differs in 0 pixels; the client differs in 0 pixels
- `shadow-corner-rules`: the second Edit take differs in 0 pixels; the client differs in 0 pixels
- `shadow-limit`: the second Edit take differs in 0 pixels; the client differs in 1,022 pixels, by at most 1 of 255
- `shadow-limit-2x`: there is only the one take

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of the repository's own fixtures there is one):

| scene | main | this change |
| --- | --- | --- |
| `shadow-shapes` | 435,772 | 50 |
| `shadow-hard` | 7,850 | 1,210 |
| `shadow-closing` | 331,175 | 12,778 |
| `shadow-corners` | 5,121 | 4 |
| `shadow-corner-rules` | 4,362 | 6 |
| `shadow-limit` | 166,023 | 344 |
| `shadow-limit-2x` | 207,802 | 260 |
| `fixtures/shadow-probe-i.luau` | 992,112 | 0 |
| `fixtures/shadow-probe-l.luau` | 677,628 | 0 |
| `fixtures/shadow-probe-g.luau` | 414,096 (by at most 13) | 0 |
| `fixtures/shadow-probe-b-clear.luau` | 310,979 | 77 (by at most 3) |
| `fixtures/shadow-probe-c-clear.luau` | 260,913 | 0 |
| `fixtures/shadow-probe-inset.luau` | 114,365 | 55 |
| `fixtures/shadows-sizes.luau` | 142,369 | 0 |

`compare.png` shows Studio, main and this change side by side. The scenes build everything they show themselves and use no one else's assets.
