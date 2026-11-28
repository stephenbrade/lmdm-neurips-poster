# Live Music Diffusion Models: NeurIPS 2026 poster

Two layout options for the LMDM poster, both 140 × 90 cm landscape (NeurIPS main conference size).

| option | print PDF | preview |
|---|---|---|
| Central claim (EvenBetterPoster layout) | [poster-claim.pdf](poster-claim.pdf) | ![central-claim poster](poster-claim.png) |
| Three columns with title band | [poster.pdf](poster.pdf) | ![three-column poster](poster.png) |

Paper: [arXiv 2605.22717](https://arxiv.org/abs/2605.22717)

## Editing

Each poster is one HTML file (`poster-claim.html`, `poster.html`). Rebuild the PDF and PNG preview with
headless Chrome:

```
./render.sh poster-claim
./render.sh poster
```

Equations are rendered with KaTeX, bundled in `katex/`. Institution and conference logos in `logos/` belong to
their respective owners.

## Colour options for the central-claim poster

`poster-claim.html` carries nine palettes; the default (what `poster-claim.pdf` shows) is `white-orange`. Preview all of them in
[`palettes/overview.jpg`](palettes/overview.jpg), or one at a time in `palettes/<name>.png`.

| name | source / principle | field | on-field accent | accent on paper |
|---|---|---|---|---|
| `vert-anglais` | Le Corbusier, Polychromie Architecturale | `#2C695A` | `#F2B573` | `#D15C32` |
| `white` | white ground, Corbusier green as the only accent | `#FFFFFF` | `#2C695A` | `#D15C32` |
| `white-orange` (default) | white ground, claim in orange vif | `#FFFFFF` | `#D15C32` | `#D15C32` |
| `outremer` | Le Corbusier ultramarine with ochre | `#26427A` | `#F2B573` | `#D15C32` |
| `sienne` | Le Corbusier burnt sienna with ochre | `#7A2E26` | `#F4C77B` | `#B8421F` |
| `swiss` | International Typographic Style: black, white, one red | `#111111` | `#FF4B3A` | `#E2231A` |
| `prussian` | Hokusai / ukiyo-e: Prussian blue, washi, vermilion | `#163A5C` | `#EFC27A` | `#C8452F` |
| `braun` | Dieter Rams / Braun: charcoal, off-white, signal orange | `#33322E` | `#F5A623` | `#E0591A` |
| `aubergine` | Albers-style complementary contrast: violet and yellow | `#47294F` | `#F0C75A` | `#C2571E` |

Open `poster-claim.html?palette=<name>` in a browser, or run `./render-palettes.sh` to rebuild `palettes/`
(print PDFs are written there too but not committed). Hex values other than the default are approximations
of the named sources, not official swatches.
