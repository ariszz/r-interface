# The glow of a text's UIShadow

The straight stem of an L by `TextSize`, `UIScale` and `BlurRadius`, each with a `UIShadow` whose `Mode` is `Text`. The recorded levels are the median of nine rows of the stem. The outline they are measured from is placed once per row, where the glows of `BlurRadius` 1, 2 and 4 are at half their strength (within 0.02 px of each other).

This Studio's Preferred Text Size is Large, which draws every text 4 px larger, after its `UIScale`. `text-glow` takes that off its `TextSize`, so its letters are drawn at the same size in every Studio and in r-interface: 90, 45, 90 and 180 px. r-interface has no such setting, so for the counts of the four fixtures below their texts were drawn 4 px larger (not the `TextScaled` ones), like Studio's.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, device scale 1.25, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture:

- `*-studio-edit-1.png`, `*-studio-edit-2.png`: Edit mode, two separate sessions
- `*-studio-client.png`: a play test's client, cut to the scene

r-interface at the same size and scale (each scene's options are in its first lines):

- `*-before.png`: main at d3cabda
- `*-this-change.png`: this change, on main at d3cabda

Against `*-studio-edit-1.png`:

- `text-glow`: the second Edit take differs in 4 pixels, by at most 1 of 255; the client differs in 3 pixels, by at most 1 of 255

Pixels with a channel more than 2 of 255 off Studio's first Edit take (of the four fixtures there is one):

| scene | before | this change |
| --- | --- | --- |
| `text-glow` | 172,894 | 41,414 (by at most 5) |
| `fixtures/shadow-probe-field-a.luau`, texts 4 px larger | 1,425,205 | 978,532 (by at most 9) |
| `fixtures/shadow-probe-glow-sizes.luau`, texts 4 px larger | 281,031 | 88,969 |
| `fixtures/shadow-probe-glow-corners.luau`, texts 4 px larger | 16,710 | 5,800 |
| `fixtures/shadow-probe-e.luau`, texts 4 px larger | 9,475 | 5,652 (by at most 12) |

`compare.png` shows Studio, before and this change side by side. The scenes build everything they show themselves and use no one else's assets.
