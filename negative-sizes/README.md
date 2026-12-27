# Objects with a negative size

Each kind of object in four rows: the usual size, a negative width, a negative height and both, on the same area. `negative-sizes`: 24 kinds of frame (gradients, corners, borders, strokes, shadows, turned ones, a `CanvasGroup`, a clipping one). `negative-size-kinds`: ten kinds of text, a `CanvasGroup` with a label, six of `ImageLabel` and a `ViewportFrame`; below them frames with a shadow or a border whose width or height is 0 and the other negative or not.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-main.png`: main at 6502821
- `*-this-change.png`: this change, on main at 6502821 with r-interface#68

Against `*-studio-edit-1.png`:

- `negative-sizes`: the second Edit take differs in 0 pixels; the client differs in 2,346 pixels, by at most 2 of 255
- `negative-size-kinds`: there is only the one take

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of `negative-size-kinds` there is one):

| scene | main | this change |
| --- | --- | --- |
| `negative-sizes` | 132,990 | 9,624 |
| `negative-size-kinds` | 203,341 | 2,720 |

`compare.png` shows Studio, main and this change side by side. The scenes build everything they show themselves and use no one else's assets.
