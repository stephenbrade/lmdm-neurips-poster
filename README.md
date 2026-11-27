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
