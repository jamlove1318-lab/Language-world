# Emerald Valley — Spatial Placement and Building Entry Register

**Status:** Proposed greybox authoring specification. No placement is approved for production and no Unity implementation is authorized by this document.  
**Data source:** `data/worlds/emerald-valley/placements.v1.json`  
**Coordinate basis:** metres; X east-positive, Y elevation, Z north-positive; yaw 0° faces north (+Z).

## 1. Purpose

The coordinate plan established district anchors, but an anchor alone is not enough to build a believable, traversable place. This register turns the first important Emerald Valley buildings into testable placement records: footprint estimates, orientation, entrance thresholds, approach points, access tier, interior plan, physical collision expectations and connected paths.

The JSON file is the structured greybox source for these records. The prose document explains how to use and validate it. Stable semantic IDs must survive renaming, art replacement and scene restructuring.

## 2. How to interpret a placement

- **Pivot:** the centre of the estimated footprint at the building's ground-contact elevation. It is not the doorway.
- **Footprint:** local width and depth before yaw rotation. These are initial greybox estimates; fit them to terrain, routes and camera sightlines.
- **Yaw:** 0° faces north (+Z), 90° east (+X), 180° south (-Z), 270° west (-X). Diagonal values are allowed.
- **Entrance:** an explicit threshold coordinate, facing and exterior approach point. The doorway must connect outdoor and indoor navigation; it is not a decorative door texture.
- **Access tier:** states whether the learner can enter a complete interior, walk through an open structure, or interact only from outside.
- **Connections:** path IDs indicate intended access relationships, not proof of a valid navmesh connection.

All positions and dimensions remain provisional until a terrain/path/building greybox is assembled and walked in both directions.

## 3. First placement set

| ID | Location | Approx. footprint (m) | Facing | Access tier | Initial interior |
|---|---|---:|---:|---|---|
| EV-B01 | Bakery | 18 × 14 | South-east | Fully explorable | Shop and optional back prep room |
| EV-B02 | Café | 22 × 18 | South-west | Fully explorable | Main room and service counter |
| EV-B03 | Market Hall | 26 × 18 | West | Open walk-through | Covered open market; no enclosed interior |
| EV-B04 | Community Library | 22 × 18 | North-east | Fully explorable | Entry, reading room, stacks, quiet room |
| EV-B05 | Noticeboard | 2 × 0.6 | West | Exterior interaction | No interior |
| EV-B06 | Cassidy's House | 24 × 20 | South-east | Fully explorable | Entry, living room, kitchen, library, bedroom and garden thresholds |
| EV-B07 | Learner Starter Home | 20 × 18 | East | Fully explorable | Entry, main room, kitchen, rest area and bounded personalization zones |
| EV-B08 | Station Building | 34 × 22 | West | Fully explorable | Concourse, waiting area and accessible platform connection |
| EV-B09 | Garden Pavilion | 12 × 10 | West | Open walk-through | Open shelter; no enclosed interior |
| EV-B10 | Forest Lookout Shelter | 10 × 8 | South-east | Open walk-through | Optional open shelter; terrain/sightline dependent |

The table is a quick review aid. Exact provisional transforms, entrances and approach points are in the JSON register.

## 4. Building placement and entrance rules

1. Fit terrain pads and accessible route approaches before locking building footprints.
2. Keep the entrance approach clear of props, benches, market stalls, planters and other collision.
3. Provide enough turning and interaction space outside the door; the initial 3 m clear width is a test target, not a final accessibility standard.
4. Validate threshold elevation against both exterior path and interior floor. Avoid invisible steps or abrupt height changes.
5. Door collision must change with the actual door state. A closed or locked door blocks passage; an open door creates a real traversable opening.
6. Door swing/slide clearance must not intersect the learner, furniture, walls or route.
7. Interior navigation must connect from the threshold through every room presented as accessible and back out again.
8. Building walls, floors, roofs, ceilings and substantial furniture need physical collision. Use simplified collision shapes where appropriate, but do not allow the learner to pass through visible solid structures.
9. Use indoor camera framing, authored room visibility and streaming to manage occlusion. Do not make walls transparent or remove physical walls to reveal rooms.
10. A building shown only as distant 2D/2.5D scenery has no accessible entrance. Promote it to a complete nearby 3D location before allowing entry.

## 5. Access tiers

- **fully_explorable:** complete physical exterior and a traversable, connected interior; real door and threshold; stateful entrance; camera and collision tested.
- **open_walk_through:** open-sided shelter or market with walkable floor and physical supports/props; it is not an enclosed interior.
- **exterior_interaction_only:** visible outdoor object with a clear interaction reach and appropriate collision; no implied entry.

A later content tier may add inaccessible decorative scenery, but its presentation must not mislead learners into expecting a usable doorway.

## 6. Physicality and collision contract

Each placed object must receive an explicit physicality decision. For these building records:

- Exterior structure: solid walls, roof and floor collision.
- Doors: state-dependent collision and animation.
- Interior: walkable floor, room boundaries, stair/ramp/threshold connections and furniture collision.
- Camera: collision-aware follow/orbit, indoor room-aware framing and recovery from tight corners.
- Navigation: connected outdoor and indoor navigation regions, with no gap at the doorway.
- Accessibility: a viable route to essential entrances, with non-stair alternatives where needed.

Decorative leaves and tiny details do not require individual dynamic physics. Static colliders or simplified compound colliders are preferred for architecture. Dynamic physics is reserved for objects that genuinely move.

## 7. Placement review sequence

1. Import the terrain and river greybox.
2. Place district/path centre-lines and confirm loop connectivity.
3. Create flat building pads only where terrain permits.
4. Place footprint bounds and pivots from the JSON file.
5. Add entrance thresholds, approach clearances and door swing volumes.
6. Connect outdoor paths to interior navigation volumes.
7. Walk around each exterior from multiple angles; test doors, room traversal and return.
8. Inspect sightlines from the square, lane, river paths and station approach.
9. Test camera collision, indoor framing, performance and orientation transitions on physical Android devices.
10. Change coordinates only with dependent path, terrain, entrance and sightline records updated together.

## 8. First physical acceptance route

Use the bakery, library, Cassidy's house, learner home and station as the initial full-interior candidates. The learner must be able to:

- Reach each entrance from its connected path.
- Approach without props or route geometry blocking the doorway.
- Walk around the exterior and inspect multiple sides.
- Open and close the door; verify closed/locked states block entry.
- Cross the threshold without snapping, falling or clipping.
- Navigate every room marked accessible without passing through walls or furniture.
- Interact with the intended objects.
- Exit and return to the same connected outdoor route.
- Pause, resume and re-enter with durable world state intact.
- Complete the route using supported Android controls and accessibility alternatives.

The market and pavilion are explicitly open structures, not missing interiors. The lookout shelter remains optional. Do not expand the first physical test to every decorative building before this representative set passes.

## 9. Known open decisions

- Exact building footprints, elevations, wall thicknesses, room dimensions and door widths.
- Whether the bakery back prep room and library quiet room are in the first test slice.
- Whether the station uses a direct platform connection or a separate platform scene chunk.
- Final accessible-route dimensions and movement-control alternatives.
- Final camera profiles, indoor occlusion strategy and Android performance budgets.
- Whether the garden pavilion and lookout shelter remain in the map.

## 10. Change control

Do not rename or recycle IDs when a building's display name or art changes. If a location is removed, retire its ID with a reason rather than silently assigning it to another object. Any change to a pivot, footprint, yaw, entrance or path connection requires a review of collision, route clearance, camera sightlines and connected records.

