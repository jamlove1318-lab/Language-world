# Emerald Valley — Test Design Workspace

This folder is the implementation workspace on `emerald-valley-prototype`. The main branch is not modified.

## Authoritative source of truth

The existing design documents remain authoritative. This workspace must implement them, not replace them:

- `docs/EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md` — metric anchors, dimensions, site envelopes, terrain extents, heights and visual treatment.
- `docs/EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md` — atlas coordinates and 23 route corridors.
- `docs/EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md` — overall geography and settlement structure.
- `docs/EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md` — canonical place identity and access.
- `docs/EMERALD_VALLEY_3D_GEOMETRY_COLLISION_AND_BUILDING_CONSTRUCTION_SPEC.md` — physical construction and collision.
- `docs/EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md` — integrated world decisions.

## Current test deliverables

- **`assets/`** — 12 locally vendored CC0 GLB starter models for environment, characters, transport and props. See `assets/README.md`, `assets/asset-catalog.json` and `assets/ASSET_RESEARCH.md`.
- **Build-time Quaternius asset set** — selected modular architecture and stylized nature GLTF assets are fetched from a pinned CC0 GitHub source by `tools/fetch-preview-assets.sh`. The Pages workflow places them under the deployed `test/assets/quaternius/` path. They are not runtime hotlinks and are not committed as large binary files.
- **`data/place-anchors.js`** — all 56 canonical place IDs and exact metric anchors generated from the dimensioned specification.
- **`data/landscape-anchors.js`** — all 16 GEO anchors and their documented metric extents.
- **`data/route-network.js`** — all 23 route corridors and their canonical atlas waypoints, generated from the route atlas and dimensioned route schedule.
- **`data/character-spawn-slots.js`** — temporary Cassidy/resident spawns referenced to canonical place IDs, with offsets separate from character models.
- **`dimensioned-site-plan.html`** — dimensioned 2 km × 2 km site plan generated from the existing metric schedule.
- **`emerald-valley-blueprint.html`** — earlier overview map retained for comparison; it is not the authoritative dimensioned implementation.

## Coordinate contract

- Authored world envelope: 2,000 m east–west × 2,000 m north–south.
- Metric origin: north-west; X increases east and Y increases south.
- Metric place anchors are already in metres. Do not multiply them by two again.
- The route atlas uses normalized 0–1000 coordinates; `ROUTE_ATLAS_SCALE_METRES = 2` converts those route waypoints to metres before translating to the preview's centered world origin.
- Site envelope dimensions are distinct from building footprints. Preserve documented building offsets.
- Natural GEO extents and elevations must follow the dimensioned specification.
- Route corridors are curved waypoint paths, not straight lines between place pins.

## Production rules

1. No new or silently moved canonical places.
2. No invented replacement geography, coordinate shifts or arbitrary building scatter.
3. Terrain and drainage first; settlement follows the authored landform and route network.
4. Preserve the separate working harbour, passenger waterfront, estuary and sheltered public beach.
5. Preserve neighbourhood overlap and organic residential grain; no repeated bungalow rows or empty theme-park spacing.
6. Treat asset models as replaceable visual components, never as authority for location or scale.
7. Keep all edits on `emerald-valley-prototype`; never modify `main`.

## Remaining implementation work

The browser preview is still a visual prototype, not the finished Unity/Godot world. It now uses the canonical 23-route waypoint network, modular CC0 landmark shells, richer CC0 foliage, a first collision pass and the intended home-language/target-language sequence. It still needs:

- exact terrain construction from the 16 GEO envelopes, elevation bands, watershed and coast sections;
- all 56 places represented with authored footprints, access classes, entrances and distinctive identities;
- all building interiors authored per place, with wall/door/furniture collision and accessibility;
- route surface classes, grade profiles, safe alternatives, water-edge protection and complete access validation;
- navigation mesh/pathfinding, physical obstacle collision beyond building footprints, streaming/LOD and Android profiling;
- a production-quality architecture/character/prop review against the visual identity, not merely free-license acceptance.

No coordinate or design ambiguity should be resolved by inventing a new layout. Flag the exact source conflict and preserve the documented version until reconciled.
