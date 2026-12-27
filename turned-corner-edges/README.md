# The edges of turned shapes with a UICorner

White images, `CanvasGroup`s and frames under a `UICorner` whose radii are all round, all 0, or one of them 0, and without one, turned by seven angles; 9-slices turned by 90, 180 and 270 degrees, whose sizes put pixel centers on the seams between their parts; images of 7,200 px and frames of 1,900 px of which a corner shows. Also Studio's takes and both renders of three of the repository's own fixtures.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at d3cabda with the change to the edges of `UIStroke`s (commit 14ea2a9), which this change builds on
- `*-this-change.png`: this change (commit 9524bf2)

Against `*-studio-edit-1.png`:

- `turned-corners`: the second Edit take differs in 0 pixels; the client differs in 6 pixels, by at most 1 of 255
- `turned-corners-large`: the second Edit take differs in 0 pixels; the client differs in 0 pixels
- `image-probe-roundturned`: the second Edit take differs in 0 pixels; the client differs in 229 pixels, by at most 128 of 255, 1 of them by more than 2
- `image-probe-squarecorner-turned`: the second Edit take differs in 0 pixels; the client differs in 78 pixels, by at most 1 of 255
- `image-probe-turnslice3`: there is only the one take

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of `image-probe-turnslice3` there is one):

| scene | before | this change |
| --- | --- | --- |
| `turned-corners` | 15,836 | 0 |
| `turned-corners-large` | 6,115 | 3 |
| `fixtures/image-probe-roundturned.luau` | 9,845 | 2 |
| `fixtures/image-probe-squarecorner-turned.luau` | 6,525 | 18 |
| `fixtures/image-probe-turnslice3.luau` | 1,227 | 6 |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
