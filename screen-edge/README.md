# Objects off the screen

Small objects at each edge of the screen: 1/64 px over the edge, touching it, and 1/64 px off it. `screen-edge`: thirteen kinds, each with a `UIStroke`, `UIShadow`, border, overflowing text or child that reaches into the screen. `screen-edge-turned`: bars of 40x12 with a `UIStroke`, turned by 90, 30 and 45 degrees, by themselves or by their parent, and placed by their turned bounds.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-client-1.png`, `*-studio-client-2.png`: two play tests' clients, the whole screen

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: r-interface#66 (commit bdcb82d, on main at c9ef946), which this change builds on
- `*-this-change.png`: this change (commit 903ac97, on r-interface#66)

Against `*-studio-client-1.png`:

- `screen-edge`: the second take differs in 0 pixels
- `screen-edge-turned`: the second take differs in 0 pixels

Pixels with a channel more than 2 of 255 off Studio's first take:

| scene | before | this change |
| --- | --- | --- |
| `screen-edge` | 18,542 | 8,817 |
| `screen-edge-turned` | 11,918 | 5,665 |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
