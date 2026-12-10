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

- **`assets/`** — 12 locally vendored CC0 GLB models for environment, characters, transport and props. They are loaded through `preview/asset-manifest.js`, not hardwired into place definitions. See `assets/README.md`, `assets/asset-catalog.json` and `assets/ASSET_RESEARCH.md` for provenance, replacement rules and the free-asset quality gate.

- **`data/place-anchors.js`** — all 56 canonical place IDs and their exact metric anchors generated from the dimensioned specification.
- **`data/landscape-anchors.js`** — all 16 GEO anchors and their documented metric extents.
- **`data/character-spawn-slots.js`** — temporary Cassidy/resident spawns referenced to canonical place IDs, with offsets separate from character models.
- **`dimensioned-site-plan.html`** — dimensioned 2 km × 2 km site plan generated from the existing metric schedule. It displays all 56 PLA anchors with their authored site envelopes and all 16 GEO anchors. Select a place to inspect its stable ID, metric anchor, source dimensions and design brief.
- **`emerald-valley-blueprint.html`** — earlier overview map retained for comparison; it is not the authoritative dimensioned implementation.

## Coordinate contract

- Authored world envelope: 2,000 m east–west × 2,000 m north–south.
- Metric origin: north-west; X increases east and Y increases south.
- The dimensioned specification's table already gives metric anchor coordinates in metres. Do not multiply those metric values by two again.
- Site envelope dimensions are distinct from building footprints. Where the source specifies an offset building centre (for example PLA-053), preserve that offset in detailed building placement.
- Natural GEO extents and elevations must follow the dimensioned specification.
- Route corridors must follow the 23-route waypoint schedule; do not draw straight lines between place pins.

## Production rules

1. No new or silently moved canonical places.
2. No invented replacement geography, coordinate shifts or arbitrary building scatter.
3. Terrain and drainage first; settlement follows the authored landform and route network.
4. Preserve the separate working harbour, passenger waterfront, estuary and sheltered public beach.
5. Preserve neighbourhood overlap and organic residential grain; no repeated bungalow rows or empty theme-park spacing.
6. Treat asset models as replaceable visual components, never as authority for location or scale.
7. Keep all edits on `emerald-valley-prototype`; never modify `main`.

## Remaining implementation work

The dimensioned site plan is a placement inspection tool, not the finished visual world. Next passes must use the existing route waypoint schedule and detailed geometry contracts to build:
- terrain and water geometry from the 16 GEO envelopes and documented drainage sequence;
- all 23 route corridors;
- block/street-level residential grain and individual building footprints;
- district visual boards and then a coherent Android-first 3D world.

No coordinate or design ambiguity should be resolved by inventing a new layout. Flag the exact source conflict and preserve the documented version until reconciled.
