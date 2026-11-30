# Emerald Valley — Path Network and Traversal Register

**Status:** Proposed greybox route data. No routes are validated until connected terrain, bridge and navigation geometry are walked in-engine.  
**Structured data:** `data/worlds/emerald-valley/routes.v1.json`

## 1. Purpose

The spatial placement register defines where buildings and entrances may sit. This register defines how a learner reaches them. It records stable route IDs, centre-line nodes, intended surface, target clear width, crossings, destination links and unresolved route gaps.

The route JSON is the structured planning source. Coordinates are provisional and must be reconciled with the terrain, river, building footprints, entrance approach points and camera sightlines.

## 2. Initial route families

| Route ID | Route | Purpose | Status |
|---|---|---|---|
| EV-RT-01 | Home Meadow → Village Square → River Gardens → Station | Main community and transport route | Proposed continuous route |
| EV-RT-02 | Village → Cassidy's Lane → Forest Edge → Emerald Rise | Woodland exploration | Return connection still requires validation |
| EV-RT-03 | Village Square → Cassidy's Lane | Residential/character-home connection | Proposed |
| EV-RT-04 | Village Bridge → River Gardens → Garden Footbridge | Waterside exploration | Proposed |
| EV-RT-05 | Waterside return connection | Complete a second-bank loop | Unresolved; not yet a closed loop |

## 3. Route geometry rules

- Route nodes are centre-line waypoints, not road-edge coordinates.
- Target clear widths are greybox starting points only. Final widths must account for the learner character, companion/resident passing, camera behaviour, mobility alternatives and any multiplayer decision.
- Curves should be authored as smooth splines through the nodes; do not connect them as sharp straight-line segments.
- Every route needs a walkable surface, terrain conformity, collision, navigation data, lighting, wayfinding and recovery behaviour.
- Paths must not pass through building footprints, door swing volumes, private plots, protected habitat or river flood zones.
- Keep route approaches clear at entrances and bridge ends.
- A route must support turning around and retracing the path.
- Essential destinations need an accessible route. Numeric maximum slopes, cross-slopes, ramp dimensions and pinch-point limits remain open for accessibility review rather than being guessed here.

## 4. River crossings

The two crossing IDs are retained from the geography proposal:

- **EV-X01 Village Bridge** connects the square-side route to River Gardens.
- **EV-X02 Garden Footbridge** connects the lower garden route toward the station approach.

Bridge deck height must be solved together with both bank elevations and approach ramps. The bridge needs collision, navigation continuity, suitable edge protection, camera clearance and safe turning space. A point crossing a river spline on a map is not a functioning bridge.

## 5. Important unresolved loop

The woodland path's alternate ridge return and the waterside loop still need actual terrain-based connection work. In particular, the waterside return is explicitly represented as **EV-RT-05 unresolved**. Do not label it a completed loop, draw an implied connection, or allow a route planner to treat it as connected until the greybox proves it.

The woodland path must also reconnect to the lane/valley network with a safe alternative if the ridge return is too steep or narrow. A learner should never be forced to descend a dangerous slope just to return.

## 6. Navigation and accessibility acceptance

For each essential route:
1. Walk from both endpoints in both directions.
2. Confirm the character cannot leave the intended surface or become trapped at bends.
3. Test passing, turning, stopping and interaction reach.
4. Confirm bridges and thresholds join navigation surfaces without gaps.
5. Validate slopes, cross-slopes, steps and accessible alternatives.
6. Test camera collision and visibility at narrow turns, under trees and near buildings.
7. Check night lighting, weather readability and landmarks.
8. Confirm recovery after pause/resume and scene streaming.
9. Test on the supported Android device matrix.
10. Record measured segment lengths, travel times and final clear widths after the greybox exists.

## 7. Next validation order

1. Terrain and river channel.
2. Primary route EV-RT-01.
3. Village Bridge and Garden Footbridge approaches.
4. Building pads and entrance clearances.
5. Cassidy/forest connection and safe ridge return.
6. Waterside return route closure.
7. Camera, accessibility, streaming and Android performance validation.

