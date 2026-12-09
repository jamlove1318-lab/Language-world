# Emerald Valley — Test Design Workspace

This folder is a separate design/test workspace on branch `emerald-valley-prototype`. It does not change the main branch or overwrite the earlier interactive preview.

## First deliverable

- `emerald-valley-blueprint.html` — a north-up spatial design map based on the adopted 2 km × 2 km coordinate atlas.
- Shows the northern highlands, western/eastern upland shoulders, watershed, Brookside, village centre, garden/orchard lanes, culture quarter, station/harbour quarter, lower estuary, navigable harbour and separate sheltered public beach.
- Includes all 50 PLA anchors currently listed in the coordinate atlas, plus terrain, water, neighbourhood and route layers.
- Tap a place marker to inspect its stable ID, atlas coordinates, metric anchor and design intent.

## Coordinate contract

- Atlas origin: north-west.
- X increases east; Y increases south.
- 1 atlas unit = 2 metres.
- World envelope: 2,000 m × 2,000 m.
- This map is a planning visualization, not surveyed geography or final engine transforms.
- The dimensioned world specification is authoritative for footprints, elevations, terrain extents, route widths and built form.

## Important honesty note

The integrated world baseline describes 56 places, 16 landscape anchors and 23 routes. The current coordinate atlas/register lists 50 mapped PLA anchors. The six not yet assigned coordinates are deliberately not invented here. The map's terrain/water curves are a first spatial composition pass and must be reviewed against the route waypoint schedule before becoming engine geometry.

## Next design passes

1. Reconcile all 23 route corridors and the complete GEO-01–GEO-16 landscape geometry.
2. Design the five neighbourhoods at street/block scale with residential grain and realistic spacing.
3. Produce separate visual boards for the village centre, Brookside, Cassidy's residential setting, gardens/culture quarter, station/harbour, beach/headland, highlands and key interiors.
4. Only after spatial approval, rebuild the interactive 3D preview from these authored coordinates.
