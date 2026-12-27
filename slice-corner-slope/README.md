# Where two corners of a rounded image or frame meet

White 9-slices under a `UICorner` whose radii differ, unturned. Each part is rounded by itself, and the parts are so small that a block of 2x2 screen pixels can lie across two corners. `slice-corners-odd`: slices and frames whose parts are an odd number of pixels wide or high. Also Studio's take and both renders of the repository's own `image-probe-squarecorner`.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at 9f18d91 with the changes this one builds on (up to commit 230de18)
- `*-this-change.png`: this change (commit c0a9973)

Against `*-studio-edit-1.png`:

- `slice-corners`: the second Edit take differs in 0 pixels; the client differs in 0 pixels
- `slice-corners-odd`: the second Edit take differs in 0 pixels; the client differs in 0 pixels

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of `image-probe-squarecorner` there is one):

| scene | before | this change |
| --- | --- | --- |
| `slice-corners` | 1,362 | 0 |
| `slice-corners-odd` | 1,939 | 0 |
| `fixtures/image-probe-squarecorner.luau` | 371 | 345 |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
