# Objects outside their clip

Rows of small objects just inside, at and just outside the edge of a clip, each with something that reaches into it: a `UIStroke`, a `UIShadow`, a border, or a letter larger than its box. `outside-clip`: by what the object has and what clips it. `outside-clip-groups`: objects in a `CanvasGroup` that a clip around it cuts in half (plain, faded, off the pixel grid, turned, nested, in a `ScrollingFrame`, with a clip of its own inside, and a clipping `Frame` to compare), and groups that lie outside a clip with a `UIStroke` or `UIShadow` of their own. `outside-clip-parents`: rounded, scaled and nested clips, and steps of 1/64 px. `outside-clip-turned`: by what is turned between the object and the clip. `outside-clip-negative`: objects with a negative size. `outside-clip-global`: `ZIndexBehavior` Global with a `CanvasGroup` in between, and a clip that is upright but moved, because it takes its parent's turn back round another center.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-main.png`: main at b3142c0
- `*-this-change.png`: this change (commit bdcb82d, on main at c9ef946)

Against `*-studio-edit-1.png`:

- `outside-clip`: the second Edit take differs in 0 pixels; the client differs in 1 pixel, by 1 of 255
- `outside-clip-groups`: the second Edit take differs in 0 pixels; the client differs in 125 pixels, by at most 33 of 255 (soft edges of nested and turned groups; the same objects are drawn)
- `outside-clip-parents`: the second Edit take differs in 0 pixels; the client differs in 18 pixels, by at most 1 of 255
- `outside-clip-turned`: the second Edit take differs in 0 pixels; the client (its first 1455 rows) differs in 0 pixels
- `outside-clip-negative`: the second Edit take differs in 0 pixels; the client differs in 0 pixels

Pixels with a channel more than 2 of 255 off Studio's first Edit take:

| scene | main | this change |
| --- | --- | --- |
| `outside-clip` | 50,649 | 11,883 |
| `outside-clip-groups` | 39,015 | 5,950 |
| `outside-clip-parents` | 77,686 | 13,117 |
| `outside-clip-turned` | 405,074 | 74 |
| `outside-clip-negative` | 59,007 | 59,007 |

`outside-clip-global` is there for what is drawn at all: its takes come from another capture, scaled to the scene's own 1500x640, so its pixels aren't counted. Of its 12 objects Studio draws the first, second, fifth and sixth of the upper row and the first of the lower row, in all three takes. This change draws the same five, main the sixth of the upper row and all of the lower row. In its first cell Studio also shows the bar above the clip: under Global a turned `CanvasGroup`'s content isn't cut off by the clips around the group. That is a rule of its own, which neither main nor this change has.

`compare.png` shows Studio, main and this change side by side. The scenes build everything they show themselves and use no one else's assets.
