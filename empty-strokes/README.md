# UIStrokes of objects without a size

Frames and `CanvasGroup`s of 0 x 0, 0 x 20, 40 x 0, negative and very small sizes, with strokes of every join and place, shadows, borders and text. `stroke-border-offset-groups`: strokes inside square frames, some of them without a size, in a plain `Frame` and in `CanvasGroup`s, unresampled, resampled and turned. `stroke-empty-offset`: strokes with a `BorderOffset` on frames of 0 x 0, 0 x 20 and 40 x 0, straight and turned.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at 9f18d91 with the changes this one builds on (up to commit fe2e7c4)
- `*-this-change.png`: this change (commit 230de18)
- `stroke-empty-offset-main.png`: main at 9f18d91

Against `*-studio-edit-1.png`:

- `stroke-empty`: the second Edit take differs in 0 pixels; the client differs in 297 pixels, by at most 1 of 255
- `stroke-border-offset-groups`: the second Edit take differs in 0 pixels; the client differs in 42 pixels, by at most 2 of 255
- `stroke-empty-offset`: the second Edit take differs in 0 pixels; the client differs in 24 pixels, by at most 1 of 255

Pixels with a channel more than 2 of 255 off Studio's first Edit take:

| scene | before | this change |
| --- | --- | --- |
| `stroke-empty` | 50,774 | 4,089 |
| `stroke-border-offset-groups` | 11,878 | 0 |
| `stroke-empty-offset` | 93,801 (main at 9f18d91: 60,380) | 12,275 |

`compare.png` shows Studio, before and this change side by side, and `compare-offset.png` the unturned strokes of `stroke-empty-offset` by `Inner` offsets of 4, 6 and 8 and `Center` ones of 1, 2 and 3, with main too. The scenes build everything they show themselves and use no one else's assets.
