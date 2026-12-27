# The glow of a text's UIShadow

White glows of `UIShadow`s whose `Mode` is `Text`, on black, with the text itself see-through:

- `text-glow`: an L by `TextSize`, `UIScale` and `BlurRadius`
- `text-glow-scales`: the same with small texts (down to 14 px), small enough for a device scale of 2
- `text-glow-3x`: the same, small enough for a device scale of 3
- `text-glow-letters`: other letters, weights and fonts, and sizes about 56 px, where the glow's end changes

This Studio's Preferred Text Size is Large, which draws every text 4 px larger, after its `UIScale`. The scenes take that off their `TextSize`, so their letters are drawn at the same size in every Studio and in r-interface. r-interface has no such setting, so for the counts of the fixtures below their texts were drawn 4 px larger (not the `TextScaled` ones), like Studio's.

Studio 0.751.0.7511605, unmodified, a new empty place, graphics quality level 21, Edit mode, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture. The device scale was set when Studio started, with Qt's environment variables (`QT_ENABLE_HIGHDPI_SCALING=0`, `QT_AUTO_SCREEN_SCALE_FACTOR=0`, `QT_SCALE_FACTOR=1`, `2` or `3`); 1.25 is the PC's own.

The file names are `<scene>-<device scale>x-<what>.png`:

- `*-studio.png`: the take
- `text-glow-1.25x-studio-edit-2.png`, `text-glow-scales-2x-studio-2.png`: a second session. The first differs from the take in 4 pixels, by 1 of 255; the other in none.
- `text-glow-1.25x-studio-client.png`: a play test's client, cut to the scene. It differs in 3 pixels, by 1 of 255.
- `*-before.png`: r-interface's main at d3cabda, at the same size and scale (each scene's options are in its first line)
- `*-this-change.png`: this change, on main at d3cabda

Pixels with a channel more than 2 of 255 off the take:

| scene | device scale | before | this change |
| --- | --- | --- | --- |
| `text-glow` | 1.25 | 172,894 | 0 |
| `text-glow` | 1 | 145,500 | 0 |
| `text-glow-scales` | 1 | 76,792 | 0 |
| `text-glow-scales` | 2 | 204,133 | 0 |
| `text-glow-3x` | 3 | 127,476 | 10 (by at most 9) |
| `text-glow-letters` | 1 | 758,551 | 4 (by at most 10) |

The same for fixtures that r-interface has (their takes aren't here):

| scene | device scale | before | this change |
| --- | --- | --- | --- |
| `fixtures/shadow-probe-field-a.luau` | 1.25 | 1,425,205 | 164,975 (by at most 8) |
| `fixtures/shadow-probe-field-a.luau` | 1 | 1,076,039 | 40,915 (by at most 4) |
| `fixtures/shadow-probe-field-o.luau` | 1.25 | 1,208,513 | 131,618 (by at most 8) |
| `fixtures/shadow-probe-field-o.luau` | 1 | 919,253 | 25,357 (by at most 4) |
| `fixtures/shadow-probe-field-l.luau` | 1.25 | 1,269,699 | 133,274 (by at most 8) |
| `fixtures/shadow-probe-glow-sizes.luau` | 1.25 | 280,927 | 29,862 (by at most 41) |
| `fixtures/shadow-probe-glow-sizes.luau` | 1 | 245,924 | 26,959 (by at most 31) |
| `fixtures/shadow-probe-glow-corners.luau` | 1.25 | 16,710 | 5,800 (by at most 91) |
| `fixtures/shadow-probe-glow-corners.luau` | 1 | 16,789 | 12,998 (by at most 74) |
| `fixtures/shadow-probe-glow-pens.luau` | 1 | 49,570 | 0 |
| `fixtures/shadow-probe-e.luau` | 1.25 | 9,475 | 0 |
| `fixtures/shadow-probe-text.luau` | 1.25 | 329,584 | 56,842 |
| `fixtures/shadow-probe-text2.luau` | 1.25 | 274,831 | 35,543 (by at most 40) |
| `fixtures/shadow-probe-text2.luau` | 1 | 213,619 | 0 |

In `shadow-probe-field-*` every pixel is within 8 levels. What is left in `glow-sizes`, `text` and `text2` is in labels with a `UIScale` or a `TextSize` of 100, where the 4 px can only be added by scaling the label; `text-glow*`, which need no such thing, have labels with a `UIScale` too and are right. One letter is left in `glow-corners`, and it was off before too.

`compare.png` shows cuts of Studio, before and this change side by side. From left to right `BlurRadius` is 1, 2, 4, 8, 16 and 32 (at a device scale of 3: 1, 2, 4, 8 and 16). The scenes build everything they show themselves and use no one else's assets.
