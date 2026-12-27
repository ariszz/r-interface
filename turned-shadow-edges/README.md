# Turned UIShadows without blur

`shadow-hard`: its sixth row holds the turned shadows. `shadow-turns`: small frames with shadows of both kinds turned by 180, 90, 270, 360, 45 and 179.99 degrees and not at all, and in two rows turned back by as much as their parent is turned. Many of their edges lie exactly on pixel centers. Its last two columns have no shadow, only the frame.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at d3cabda
- `*-this-change.png`: this change, on main at d3cabda

Against `*-studio-edit-1.png`:

- `shadow-hard`: the second Edit take differs in 0 pixels; the client differs in 5 pixels, by at most 1 of 255
- `shadow-turns`: the client differs in 3 pixels, by at most 1 of 255

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of `shadow-turns` there is one):

| scene | before | this change |
| --- | --- | --- |
| `shadow-hard` | 1,210 | 17 |
| `shadow-turns` | 8,704 | 826 |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
