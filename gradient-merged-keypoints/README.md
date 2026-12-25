# UIGradient colors at keypoints of the other list

Twelve strips, each a white frame with a `UIGradient` on black. Strips 2 to 6 have a `Transparency` keypoint between two `Color` ones but are opaque, strips 7 to 9 have two `Color` keypoints closer than 1/256, strips 10 to 12 fade.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-main.png`: main at b3142c0
- `*-this-change.png`: with the change

Against `*-studio-edit-1.png`:

- `gradient-merged-keypoints`: the second Edit take differs in 0 pixels; the client differs in 15,651 pixels, by at most 1 of 255

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of the repository's own fixtures there is one):

| scene | main | this change |
| --- | --- | --- |
| `gradient-merged-keypoints` | 245,638 | 90 (by at most 6) |
| `fixtures/gradient-probe-close.luau` | 405,000 | 0 |
| `fixtures/gradient-probe-lut.luau` | 123,754 | 0 |
| `fixtures/gradient-probe-cut.luau` | 84,422 | 6 (by at most 3) |
| `fixtures/gradient-probe-elliptical.luau` | 70,935 | 2,346 |
| `fixtures/gradient-probe-keys.luau` | 22,500 | 0 |
| `fixtures/gradient-probe-table.luau` | 21,898 | 20 (by at most 7) |
| `fixtures/gradient-probe-types.luau` | 19,279 | 9 |
| `fixtures/gradient-probe-ends2.luau` | 13,064 | 0 |
| `fixtures/gradients.luau` | 11,046 (by at most 16) | 3 (by at most 3) |
| `fixtures/group-misc.luau` | 76,768 | 4,891 |

`compare.png` shows Studio, main and this change side by side. The scenes draw nothing but frames, gradients, strokes, shadows and, where a scene has text or an image, what comes with Studio.
