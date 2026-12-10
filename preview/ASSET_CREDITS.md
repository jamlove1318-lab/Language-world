# Emerald Valley preview — temporary asset credits

The browser preview now uses a mixed asset pipeline:

- The original 12 GLB starter assets remain vendored in `test/assets/`.
- A selected set of Quaternius Standard CC0 architecture and nature models is fetched at preview-build time from a pinned public GitHub source commit and copied into the Pages artifact. The browser loads those copies from the same deployed site; it does not hotlink third-party asset files at runtime.
- The previous procedural building shells remain as a visible fallback if the modular kit cannot load.

## Quaternius CC0 preview additions

**Source mirror:** [agentkaerf/FreeModels](https://github.com/agentkaerf/FreeModels)  
**Pinned source commit:** `db3df04d1e4714298a09510b26fb6de6645138a2`  
**Original creator:** Quaternius  
**License:** CC0 1.0 Universal, per each pack's included `License_Standard.txt` and original pack pages.

### Modular architecture — Medieval Village MegaKit Standard

- `Wall_Plaster_Straight`
- `Wall_Plaster_Window_Wide_Flat`
- `Wall_Plaster_Door_Flat`
- `Roof_RoundTiles_4x6`

These pieces are assembled into preview landmark shells with plaster, timber trim, windows, entrances and tiled roofs. This is a **visual candidate**, not a final architectural style approval. Use only forms that fit Emerald Valley's authored coastal-village identity; do not turn the whole village into a medieval/fantasy town.

Original pack: https://quaternius.itch.io/medieval-village-megakit  
GitHub Standard mirror: https://github.com/J-Ponzo/gltf-medieval-village-megakit

### Nature — Stylized Nature MegaKit Standard

- `CommonTree_1`, `CommonTree_3`
- `Pine_1`, `TwistedTree_1`
- `Bush_Common_Flowers`, `Flower_3_Group`
- `Rock_Medium_1`, `Grass_Common_Tall`

The preview build strips unused normal/roughness maps and downsizes base-colour textures to a maximum 1024 px for a lighter mobile-browser test. Original geometry and colour textures remain attributable to Quaternius.

Original pack: https://quaternius.itch.io/stylized-nature-megakit  
GitHub Standard mirror: https://github.com/agentkaerf/FreeModels

## Existing vendored starter assets

The original local starter set remains from [Touhid-HZ/shooter-asset-library](https://github.com/Touhid-HZ/shooter-asset-library), with individual Kenney/Quaternius pack provenance recorded in its [ATTRIBUTION.md](https://github.com/Touhid-HZ/shooter-asset-library/blob/main/ATTRIBUTION.md). It includes temporary tree, rock, bush, flower, bench, resident stand-in and watercraft models.

## Build behaviour

`tools/fetch-preview-assets.sh` downloads only the selected GLTF/BIN files, their referenced base-colour textures and each pack's license file. The GitHub Pages workflow runs this script before publishing. The source commit is pinned for repeatability.

CC0 does not require attribution, but this record is retained for traceability. These assets are still candidates for the visual prototype, not a declaration that the final production art set is complete.
