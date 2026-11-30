# Emerald Valley — Coordinate-Based Overhead Spatial Map

**Draft 0.1 — 30 November 2026**

**Status:** Generated planning visualization from current proposed coordinate registers. Not a surveyed map, terrain render, approved production layout, or Unity scene.

## Files
- `EMERALD_VALLEY_OVERHEAD_SPATIAL_MAP.svg` — scalable overhead map showing district envelopes, river control spline, building footprints, entrance/approach markers, route lines, bridge candidates and coordinate grid.
- Source coordinates: `data/worlds/emerald-valley/placements.v1.json` and `data/worlds/emerald-valley/routes.v1.json`.
- Coordinate convention: X east-positive, Z north-positive, metres, Village Square origin; north is up.

## How to read it
- Building rectangles use registered greybox footprint dimensions, pivot and yaw. They are approximate footprints, not detailed architectural outlines.
- Black dots mark building pivots. Outlined circles and short dashed lines show registered entrance and approach points.
- The river is a smooth schematic interpolation through EV-R01–EV-R11. It does not calculate bank edges, channel cross-section, flow simulation or terrain.
- Bridge bars are candidate crossing centres only. Their spans, orientation, bank tie-ins and deck heights remain to be solved.
- Route lines use the current route graph. The woodland route remains unclosed; the waterside return route remains unresolved.
- District rectangles are envelopes, not fences or final biome boundaries.
- The map is north-up; it does not constrain the in-world camera or character movement.

## Planning priorities
1. Build landform and river corridor before final building pads.
2. Resolve bridge spans and accessible bank approaches.
3. Add direct access spurs from public routes to every accessible building entrance.
4. Test rotated footprints, door swings, route widths and outdoor seating clearances.
5. Preserve Cassidy's private home, learner-owned plots, shared civic spaces and protected natural land as distinct spatial ownership types.
6. Keep distant 2D / semi-distant 2.5D scenery separate from genuinely explorable 3D locations.

## Greybox exit criteria
Do not treat the layout as ready for production terrain until the Spatial Reconciliation QA exit criteria pass: consistent river/bridge anchors, connected two-way primary route, physically valid bridge spans and bank approaches, direct entrance spurs, footprint/door clearance, accessible alternatives, and explicit treatment of unfinished loops.

**Implementation status:** Not authorized. This map supports review and future greybox planning only.
