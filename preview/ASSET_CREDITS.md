# Emerald Valley preview — temporary asset credits

The browser prototype uses temporary external GLB models so we can test the look and scale before replacing them with final production art.

## CC0 models

Source catalog: [Touhid-HZ/shooter-asset-library](https://github.com/Touhid-HZ/shooter-asset-library), a single-file GLB library cataloguing Kenney and Quaternius assets. Its README identifies the included packs as CC0 / public domain and points to the original creators. See its [LICENSE](https://github.com/Touhid-HZ/shooter-asset-library/blob/main/LICENSE) and [ATTRIBUTION](https://github.com/Touhid-HZ/shooter-asset-library/blob/main/ATTRIBUTION.md).

Models currently loaded by `preview/index.html`:

- Kenney Mini Forest: tree-high, rocks-high, plant, building-structure, building-roof.
- Kenney Nature: purple and yellow flowers.
- Kenney Watercraft: small fishing boat and sailboat.
- Kenney Furniture: bench.
- Kenney Mini Characters: female A and male A resident stand-ins.

All models are loaded at runtime from the upstream repository's `main/assets/` paths. They are temporary prototypes, not final art direction. If the upstream files move or the user is offline, these optional models may fail to load and the procedural fallback scenery remains visible.

## Attribution

CC0 does not require attribution, but we retain this record to credit the original asset creators and make later replacement straightforward. The upstream library's attribution file maps individual files to their original packs and creators.
