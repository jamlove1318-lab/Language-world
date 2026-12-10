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
