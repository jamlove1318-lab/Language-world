# Emerald Valley Preview — Visual Quality Audit and First Correction Pass

**Branch:** `emerald-valley-prototype`  
**Baseline preserved:** `preview/baseline-2026-12-10.html`  
**Status:** first correction pass committed; not production-ready and not yet Android-validated.

## Why the previous preview looked below the blueprint

The earlier browser scene was a placement prototype. Its landmark shells were mostly single boxes with cone roofs, its foliage library was a small starter set, several canonical locations were represented only by markers, and it drew only part of the authored route network. The same generic room was used for every interior. Player movement had no building-footprint collision.

That did not meet the adopted village art direction, which explicitly rejects repeated box houses, sparse attraction hubs, generic suburban rows and unrelated theme-park buildings.

## Changes in this pass

1. **Canonical routes:** replaced the hand-authored partial route ribbons with `test/data/route-network.js`, containing all 23 route IDs and waypoint sequences parsed from the canonical atlas. Route widths come from the dimensioned route schedule; trails and village routes receive separate preview materials.
2. **Modular landmark architecture:** selected four textured Quaternius Medieval Village MegaKit Standard pieces (plaster wall, window wall, door wall and tiled roof) and assembled them into the landmark shells. Original procedural shells remain as fallback and are preserved in Git history and the explicit baseline file.
3. **Richer nature assets:** selected four tree variants, flowering bush, flower cluster, rock and tall grass from Quaternius Stylized Nature MegaKit Standard. Textures are optimized at build time to max 1024 px.
4. **Pinned asset build:** added `tools/fetch-preview-assets.sh` and updated the Pages workflow to fetch the selected CC0 assets from a pinned GitHub source commit. Assets are copied into the published site; browser runtime does not hotlink the external source.
5. **First physical boundary pass:** added rectangular collision bounds for authored building footprints so the preview player cannot simply walk through the landmark/residential shells.
6. **Language flow correction:** the first choice is now the learner's preferred Emerald Valley language; Cassidy then asks which language to learn, with French as the first/default target choice.
7. **World orientation:** added a landscape-orientation prompt for portrait phone use.

## Source and licensing

The selected preview additions are Quaternius Standard assets, CC0 1.0, from the pinned mirror commit `db3df04d1e4714298a09510b26fb6de6645138a2` in [agentkaerf/FreeModels](https://github.com/agentkaerf/FreeModels). Original pack pages:

- https://quaternius.itch.io/medieval-village-megakit
- https://quaternius.itch.io/stylized-nature-megakit

Only the selected model files, their referenced base-colour textures and included Standard license files are fetched. Normal/roughness maps are stripped from the browser-only build and base-colour maps are reduced to 1024 px. This is a preview optimization, not a final mobile asset pipeline decision.

## Remaining gaps — do not call these complete

- The procedural terrain still needs to be rebuilt and validated against all 16 GEO envelopes, elevation bands, drainage, estuary, harbour basin, coast and headland dimensions.
- Although all 23 route centerlines now render, the preview does not yet enforce every route segment's grade, access class, surface, alternate accessible route, cliff setback or operational closure.
- Not all 56 places have complete authored buildings, footprints, entrances, surrounding street grain, access rules and unique interaction spaces.
- The modular architecture kit is only a candidate. Its medieval visual character must be carefully reconciled with the adopted coastal-village identity; it must not be used indiscriminately or treated as final art.
- The generic interior preview is still not a place-specific, fully furnished building system. Interior walls, doors, stairs, furniture and props need collision and accessible navigation.
- Building-footprint collision is only a first pass. It does not yet provide full mesh collision, door openings, stair/ramp traversal, water/cliff boundaries, prop collision or navigation/pathfinding.
- No production LOD, occlusion, world streaming, batching, animation simulation, memory budget, battery/thermal test or low-end Android profile has been completed.
- This is a Three.js browser preview, not the final Unity/Godot Android world. No production engine decision is implied.

## Acceptance gate for the next visual pass

Before claiming the preview matches the blueprint, review a full-village overview and close-up views of the village centre, residential lanes, Brookside, culture quarter, station/harbour, beach and both scenic overlooks. Confirm real spacing and organic village grain, distinctive building families, continuous landscape, clear water geography, all 23 routes, and readable silhouettes at overview/street/close camera distances. Then test on representative Android devices.

The baseline file is retained for comparison. Do not delete or overwrite source specifications to make the preview appear compliant.


## Follow-up GitHub asset research — candidates not yet integrated

The first visual pass should not become an excuse to stop searching. The following sources were inspected after the preview correction:

### Mint CC0 3D model catalog
- Repository: https://github.com/mintdotgg/free-3d-models
- Current catalog snapshot: 8,529 CC0 GLB models across 38 categories, including 983 buildings/architecture entries.
- The catalog exposes each model's style, GLB size, triangle count, material/texture count, dimensions, preview image and direct GLB URL.
- Many original models are AI-generated. This gives broad coverage and useful measurable metadata, but does **not** guarantee coherent topology, architectural consistency, or a shared art direction.
- Candidate use: individually selected hero props/buildings, coastal details and distinctive landmarks after preview inspection. Do not bulk-import the catalog.

### OmniMod CC0 3D Asset Library
- Repository: https://github.com/Mcamento8/omnimod-3d-library
- 5,952 CC0 models sourced from Kenney and KayKit; 1,554 building models and 4,924 textured models according to its engine-measured catalog.
- Format is OBJ + MTL + PNG, not GLB. The repository provides measured triangles, dimensions, material/texture presence and preview thumbnails.
- Candidate use: furniture, street props, modular details, service interiors and small environment pieces. Selected assets would need conversion and a fresh Unity/GLTF material/axis check before use.

### Kayquer Low Poly City Kit
- Repository: https://github.com/kayquer/kit-cidade-lowpoly
- 129 CC0 GLB models, flat-colour materials and a stated maximum of 1,500 triangles per model.
- Candidate use: low-end fallback, service props, road/terrain tiles or secondary prototypes.
- Not selected for hero buildings because the flat-colour low-poly style is below the current premium visual target and its Brazilian vegetation/urban language is not a direct match for the coastal valley.

### Individual CC0 coastal building candidate
- Blue Seaside Cottage: https://mint.gg/free-3d-models/blue-seaside-cottage
- 19,428 triangles, about 2.2 MB, one mesh, one material and three embedded textures; its published style is realistic.
- Candidate only. It is a static exterior with no furnished interior or animation, and the realistic style must be compared against Emerald Valley's stylized visual identity before use.

### Coastal lighthouse candidate
- Tevy Lighthouse: https://tevy.dev/models/lighthouse
- CC0, 19,140 triangles, about 2.7 MB, with three published LODs and separate moving parts.
- Candidate only; this is a useful coastal-landmark benchmark, but it is not part of the currently integrated GitHub asset pipeline.

**Selection rule:** free + CC0 + high triangle count is not enough. Every chosen asset must be visually inspected, measured against its intended place envelope, checked for interior/collision suitability, and tested for Android memory/draw-call cost. No candidate above has been added to the current preview except the two Quaternius packs documented earlier.


## Validation record

- Preview module JavaScript syntax check: passed.
- Asset fetch/optimization step: passed.
- GitHub Pages artifact upload and deployment: passed in [workflow run 56](https://github.com/jamlove1318-lab/Language-world/actions/runs/48526745560).
- Main branch: unchanged.
- Android device rendering, frame time, memory, thermal behaviour and visual acceptance: not yet tested.
