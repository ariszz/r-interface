I compared about 210 small UI scenes with Studio, the repository's fixtures and my own. These nine details differ on main. I have a small fix with a recorded test for each and would send them as one PR at a time, the first two first.

| | what differs on main | scene | pixels off by more than 2 of 255 |
| --- | --- | --- | --- |
| 1 | A `UIGradient` with a `Transparency` keypoint between two `Color` ones is too dark around it, also where it is opaque. | `gradient-merged-keypoints` | 245,638 |
| 2 | A `UIShadow` beside a small, thin or rounded box has another strength. Studio doesn't blur the shape: it draws smaller copies of the outline, each a little stronger. | `shadow-shapes` | 435,772 |
| 3 | The glow around text (`UIShadow` with `Mode = Text`) is too narrow. | `text-glow` | 172,188 |
| 4 | A turned frame with a `UICorner`, and a turned `UIStroke`, leave out their `UIGradient`'s `Scale` and type. | `gradient-turned-fills`, `gradient-turned-strokes` | 146,206 and 131,422 |
| 5 | A `UIStroke` with a `BorderOffset` keeps the wrong corner radius. | `stroke-border-offset-radii` | 19,067 |
| 6 | Border strokes round rounded and turned frames have softer or harder edge pixels, or stop a pixel off. | `stroke-corners-joins` | 42,959 |
| 7 | A turned `UIShadow` without blur has a soft edge, where Studio's is hard. | `shadow-hard` | 7,396 |
| 8 | A turned image or `CanvasGroup` with a `UICorner` is soft past its sides, where Studio draws nothing. | `fixtures/image-probe-roundturned.luau` | 9,845 |
| 9 | On a turned frame with a `UICorner`, the edges beside a corner of radius 0 are soft, where Studio's are hard. | `fixtures/image-probe-squarecorner-turned.luau` | 11,742 |

Studio is on the left, main on the right.

**1. Gradient keypoints**
![Studio and main](https://raw.githubusercontent.com/ariszz/r-interface/c664936eaea75e586592023773f5fb89c6355c2a/ui-differences/gradient-keypoints.png)

**2. Shadows**
![Studio and main](https://raw.githubusercontent.com/ariszz/r-interface/c664936eaea75e586592023773f5fb89c6355c2a/ui-differences/shadow-strength.png)

**3. Text glow**
![Studio and main](https://raw.githubusercontent.com/ariszz/r-interface/c664936eaea75e586592023773f5fb89c6355c2a/ui-differences/text-glow.png)

**4. Turned gradients**
![Studio and main](https://raw.githubusercontent.com/ariszz/r-interface/c664936eaea75e586592023773f5fb89c6355c2a/ui-differences/turned-gradients.png)

**5. `BorderOffset`**
![Studio and main](https://raw.githubusercontent.com/ariszz/r-interface/c664936eaea75e586592023773f5fb89c6355c2a/ui-differences/stroke-border-offset.png)

**9. A square corner on a turned frame**, enlarged
![Studio and main](https://raw.githubusercontent.com/ariszz/r-interface/c664936eaea75e586592023773f5fb89c6355c2a/ui-differences/turned-square-corners.png)

**Question:** is one PR at a time fine for these, or would you rather change some of them yourselves? The rules I measured are in the PRs' texts, so I can also post them here instead.

Found, measured and written with Claude Opus 5.6 in Claude Code.
