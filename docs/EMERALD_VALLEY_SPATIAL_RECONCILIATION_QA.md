# Emerald Valley — Spatial Reconciliation and Pre-Greybox QA

**Draft 0.1 — 30 November 2026**

**Status:** Design QA record. It identifies conflicts and coordination work; it does not approve final terrain, routes, building placement or Unity implementation.

**Purpose:** Bring the coordinate plan, terrain topology, building placement manifest and route network into one consistent working baseline before the first Unity greybox.

## 1. Current working baseline

- Use the axis convention and later river control points in [Coordinate and Orientation Plan](EMERALD_VALLEY_COORDINATE_AND_ORIENTATION_PLAN.md).
- Use the current bridge centres and path node positions in `routes.v1.json`.
- Use stable building IDs, pivots, footprints and entrance records in `placements.v1.json`.
- Treat the terrain document's earlier R0–R8 and bridge candidate coordinates as historical/superseded; its reconciliation addendum records the corrected baseline.
- All coordinates remain provisional greybox anchors. No path, bank, slope, bridge deck or entrance approach is physically validated.

## 2. Resolved document-level conflict: river and bridges

The earlier terrain sketch placed its river and bridge candidates at a different set of coordinates from the later coordinate plan and route manifest.

**Current provisional choice:** adopt the later coordinate plan:
- Village Bridge EV-X01 at (105, -2, 55), crossing river anchor EV-R07 at (105, -6, 55).
- Garden Footbridge EV-X02 at (165, -8, -155), crossing river anchor EV-R09 at (165, -11, -155).

The earlier bridge candidates (+112, -2, +22) and (+72, -1, +92) are retired from current placement work. The old river control-point sequence is superseded by EV-R01–EV-R11 in the coordinate plan. The terrain topology document now records this explicitly.

**Still to prove in greybox:** actual channel width, both bank edges, bridge orientation/span, deck elevation, approach ramps, railings, collision and navigation continuity. Matching the centreline coordinate alone does not prove a bridge works.

## 3. Route-to-building entrance coordination

The current path manifest provides broad route nodes, while several building entrances sit noticeably away from the nearest route centreline. This is acceptable only if short, authored access spurs are added. Do not make learners cut across lawns, building footprints or private plots to reach a door.

| Building | Entrance / approach | Current intended connection | QA action |
|---|---|---|---|
| Bakery EV-B01 | (-36.7, 0, 22.7) / (-35.28, 0, 21.28) | EV-P03–EV-P04 area | Add a clear short spur from the public square path to the bakery approach |
| Café EV-B02 | (25.28, 0, 41.28) / (23.87, 0, 39.87) | EV-P04–EV-P05 area | Add a forecourt spur; preserve outdoor seating and main-path clearance |
| Market EV-B03 | (45.5, -1, -18) / (43.5, -1, -18) | EV-P04–EV-P05 area | Add a broad open forecourt connection; keep the market walk-through |
| Library EV-B04 | (-31.28, -1, -48.28) / (-29.87, -1, -46.87) | EV-P03–EV-P04 area | Add a quiet side-path spur that does not cut through the square's main flow |
| Cassidy's House EV-B06 | (-137.58, 1, 147.58) / (-136.16, 1, 146.16) | EV-W02 / Cassidy's Lane | Refine the lane branch so the front approach is direct and respects the private garden boundary |
| Learner Home EV-B07 | (-195.5, -3, -165) / (-193.5, -3, -165) | EV-P01 | Add a short front path from the home approach node to the door |
| Station EV-B08 | (233.5, -4, -145) / (231.5, -4, -145) | EV-P10–EV-P11 | Add a forecourt approach and connect it to the accessible platform route |

These are access-connection requirements, not instructions to move buildings immediately. Final path spurs must be checked against rotated building footprints, door swing volumes, furniture, landscape and accessible clearances.

## 4. Route and crossing topology

The primary route EV-RT-01 is conceptually connected through the two bridge nodes:
Home Meadow → Village Square → Village Bridge → River Gardens → Garden Footbridge → Station.

The structured node sequence is internally consistent with the later river anchors. It remains a proposal, not a validated navigation graph.

Required checks:
1. The bridge deck crosses the full water channel and reaches stable ground on both banks.
2. Each bridge approach joins the path spline without a gap, abrupt step or excessive gradient.
3. River bank geometry does not overlap the path or flood the route.
4. Garden routes remain on the intended bank between the two crossings.
5. The station route does not rely on a narrow bottleneck.
6. Every essential segment is traversable in both directions.

The woodland return route EV-RT-02 remains unclosed until EV-W06 reconnects safely to EV-W02 or another validated valley route. The waterside return EV-RT-05 remains explicitly unresolved. Neither should be drawn or described as a completed loop.

## 5. Building footprint and district checks still required

The building manifest supplies rectangular greybox footprints and pivots, but final placement cannot be approved from centre points alone. In the terrain greybox, verify:
- Bakery, café, market and library footprints do not overlap each other, the civic landmark or the main walking corridor.
- Every entrance faces a reachable public or private approach appropriate to its ownership.
- Cassidy's house and garden remain distinct from public routes and never become a purchasable plot.
- The learner home and personal plots have clear boundaries and do not block the Home Meadow route.
- The station, forecourt, platforms and train envelope fit the eastern terrace without intruding into the river floodplain.
- Garden pavilion placement remains conditional on a flood-safe terrace and path fit.
- Forest lookout shelter remains conditional on ridge stability, sightlines and an accessible approach.
- Every door swing and open-door state preserves the required route width.

No building should be shifted solely to improve a diagram. Any move must update its entrance, approach, path connections, terrain pad and all dependent records together.

## 6. Authoring sequence after reconciliation

1. Generate terrain-only valley blockout from the current provisional coordinate baseline.
2. Sculpt river channel, banks and floodplain before building pads.
3. Place bridge spans at the current candidate crossings and solve bank-to-bank geometry.
4. Lay the primary route spline and accessible alternatives.
5. Add entrance spurs to every accessible building.
6. Place footprint volumes and test overlap/clearance.
7. Walk the primary route in both directions, including door-to-path and bridge-to-bank transitions.
8. Add the woodland and waterside return routes only after terrain supports safe closure.
9. Record measured route widths, slopes, clearances and traversal time.
10. Version the corrected coordinate, placement and route data as a coordinated release.

## 7. Exit criteria

Spatial planning is ready for the first Unity greybox only when:
- One current river/bridge coordinate set is used consistently.
- The river has a plausible downhill spline, banks and floodplain.
- The primary route is a connected two-way graph.
- Both bridges physically connect their banks and approaches.
- Every accessible building entrance has a direct path spur.
- Footprints, door swings and route clearances do not conflict.
- Accessible alternatives exist for essential destinations.
- Woodland and waterside loops are either physically closed or honestly marked incomplete.
- Coordinate, terrain, placement and route registers agree on stable IDs and locations.

**Implementation status:** Not authorized by this document. This is pre-greybox design reconciliation only.


## 8. Preliminary plan-view footprint check

A geometric check was run against the ten registered building rectangles using their current pivot, width, depth and yaw values.

**Result:** no pairwise overlap was detected among the ten rotated rectangular building footprints in the current placement manifest.

This is a narrow 2D plan-view result only. It does **not** prove:
- that buildings sit on suitable terrain or share compatible ground elevations;
- that the approach paths, door swings, outdoor seating, station platforms or train envelope are clear;
- that the river floodplain or protected landscape is respected;
- that the building footprint dimensions match the eventual art assets;
- that the route graph or entrance spurs are physically connected.

The SVG map now makes these footprints and their pivots visible together with the current route and river proposals. Treat the no-overlap result as an early warning check, not a placement approval.
