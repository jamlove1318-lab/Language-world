# Emerald Valley Terrain and River Topology
## Draft 0.1 — Greybox terrain proposal

**Status:** Working proposal for product-owner review. These are authored greybox targets, not surveyed terrain, hydrology or approved production coordinates. No implementation is authorized by this document.

**Coordinate convention:** Use the provisional convention in `EMERALD_VALLEY_COORDINATE_AND_ORIENTATION_PLAN.md`: X east/west, Y elevation, Z north/south; Village Square origin at (0, 0, 0); one Unity unit represents one metre for the first greybox.

## 1. Design intent

Emerald Valley is one continuous, walkable valley, not a collection of isolated platforms. Its landforms should explain where water flows, where settlements can safely sit, why paths bend, and where distant landmarks appear. The terrain should support 360-degree return navigation: every important route should be traversable in both directions, with loops where geography allows.

The valley should feel broad and open around the village, more enclosed and intimate in the northern woodland, and gradually more expansive toward the south-east. Avoid a symmetrical bowl, circular arena, flat plane with decorative hills, or a river that acts as a barrier between districts.

## 2. Proposed elevation framework

Elevations below are relative greybox targets in metres above the Village Square datum (Y=0). They are not real-world sea-level elevations.

| Terrain zone | Approximate Y range | Purpose |
|---|---:|---|
| Northern ridge / highland skyline | +65 to +115 | Distant enclosing landform and visual backdrop |
| Upper rocky shoulders | +38 to +70 | Ridge transitions, lookout approaches and stream catchments |
| Forested upper slopes | +18 to +48 | Walkable woodland paths, clearings and tributary channels |
| Cassidy's Lane / village terrace | +3 to +12 | Residential and civic ground, gently rolling |
| Village Square datum | 0 | Reference plane; square itself remains nearly level |
| River terrace / upper bank | -3 to -7 | Garden paths, bridges and river overlooks |
| Floodplain / low river edge | -7 to -12 | Lower riparian ground; not for essential buildings |
| Southern meadow | -2 to -10 | Broad, gently descending open land |
| South-east downstream outlet | -12 to -22 | River continues out of the initial playable basin |

Use smooth transitions rather than abrupt height steps. A ridge may have steep visual faces, but every essential route needs a safe, authored gradient or an alternate accessible route. The valley should not force the learner to climb a mountain to travel between core districts.

### Cross-section concept (west to east)

- Western enclosing hills and wooded shoulder.
- A gradual descent into the central settlement terrace.
- The main river corridor on the east side of the village, below the main civic terrace.
- An eastern rising shoulder beyond the river, with a broad enough saddle for the station approach and future routes.

The river is visible from selected village viewpoints but does not run through the Village Square or cut off the Station Quarter.

## 3. Highland and stream catchment

The northern ridge is a broken, irregular skyline rather than a continuous impassable wall. Use several overlapping ridgelines so distant scenery can be 2D/2.5D while the near woodland edge remains physically explorable.

Proposed water sources:
- **North-west headwater:** a narrow stream begins in a high saddle around (-210, +55, 390), then descends through the western woodland.
- **North-central seep/tributary:** a smaller seasonal-looking channel begins around (-70, +48, 420), follows a shallow forest hollow and joins the north-west stream.
- **North-east tributary:** a smaller stream descends from around (+105, +42, 355), remaining a secondary feature rather than a competing river.

The main northern confluence is proposed around (-105, +15, 275). From here, the joined stream follows the natural low ground south-east toward the main river corridor. Keep stream channels shallow and integrated into terrain; do not use waterfalls unless the height difference and water volume make one geographically credible.

## 4. Main river centreline proposal

The river should pass east of the central village terrace. The following points are approximate centreline anchors, not bank edges. The water surface Y values are relative greybox targets.

| Point | X | Y water | Z | Description |
|---|---:|---:|---:|---|
| R0 | -105 | +8 | 275 | Main northern confluence |
| R1 | -55 | +2 | 205 | Woodland descent and first broad bend |
| R2 | +25 | -3 | 125 | Approaches eastern valley corridor |
| R3 | +85 | -5 | 65 | Upper river bend; candidate footbridge reach |
| R4 | +125 | -7 | 5 | Beside village terrace; candidate primary bridge reach |
| R5 | +165 | -8 | -75 | Garden corridor and downstream bend |
| R6 | +205 | -11 | -165 | South-east meadow / station-side lowland |
| R7 | +245 | -15 | -285 | Continues toward lower southern basin |
| R8 | +285 | -19 | -390 | Leaves initial playable valley toward distant downstream scenery |

Use a spline or equivalent authored curve to produce a natural winding channel. Do not connect the points as straight line segments. The river may shift during blockout to preserve sensible banks, crossings, and paths.

### River form
- Vary width gradually: narrow headwaters, a modest woodland stream, then a wider main river beside the gardens.
- Use shallow shelves and gently sloped banks at designated access points.
- Keep steep or undercut banks away from required pedestrian routes.
- Place riparian trees and vegetation with clear path sightlines and collision envelopes.
- Provide believable upstream/downstream flow direction and sound/visual cues.
- Reserve floodplain space; no essential building foundations, starter homes, or primary station access inside the lowest river corridor.

## 5. Crossings and bridge placement

Two crossings remain the preferred initial arrangement, subject to spline and path tests.

### Village Bridge — primary crossing
Candidate centre: approximately (+112, -2, +22). It should connect the Village Square / eastern village approach to River Gardens and the Station Quarter route. Keep the bridge deck above the ordinary water surface with safe approach gradients and solid parapets where needed.

### Garden Footbridge — secondary crossing
Candidate centre: approximately (+72, -1, +92). This crossing serves a quieter garden loop, not heavy station circulation. It should feel smaller and more intimate, with accessible alternative routing if its form includes steps or a narrow deck.

The two bridges must not be placed merely to match these numbers. Test them against actual banks, river width, approach grades, camera sightlines and route continuity. They should create useful loops rather than duplicate the same crossing.

## 6. District terrain envelopes

These are broad terrain planning envelopes, not building footprints.

| District | Approximate planning envelope (X, Z) | Terrain treatment |
|---|---|---|
| Forest Edge / Emerald Rise | X -285 to -45; Z +155 to +455 | Rolling slopes, wooded gullies, ridge shoulders and lookout shelf |
| Cassidy's Lane | X -205 to -65; Z +75 to +185 | Gentle foothill terrace; stable house/garden pad |
| Village Square / civic core | X -85 to +95; Z -75 to +85 | Broad stable terrace, low slope and clear circulation |
| River and Gardens | X +55 to +235; Z -125 to +145 | Lower river terrace, banks, garden shelves and bridge approaches |
| Home Meadow | X -285 to -75; Z -265 to -75 | Gentle open ground, stable residential pads and accessible paths |
| Station Quarter | X +165 to +315; Z -225 to -65 | Relatively level eastern/south-eastern terrace above flood risk |
| Open Valley / expansion | X -70 to +355; Z -455 to -235 | Broad meadow and downstream transition; reserve future corridors |

Envelopes may overlap where routes, viewsheds or natural transitions connect districts. They are not hard borders.

## 7. Terrain authoring and presentation tiers

- **Distant:** ridge silhouettes, far valley walls and remote forest masses may be 2D or 2.5D scenery.
- **Semi-distant:** layered hills, midground tree groups, distant buildings and selected terrain features may use 2.5D composition with limited 3D depth.
- **Near and walkable:** all ground, banks, slopes, bridges, paths, rocks and vegetation that the learner can approach or traverse must have coherent physical geometry and appropriate collision.
- **Enterable places:** any building represented as accessible must use complete 3D exterior/interior geometry and the established solid-collision rules.

The visual horizon must not imply walkable terrain where none exists. Use natural boundaries, distant haze, ridge silhouettes and authored path endings to communicate the playable area honestly.

## 8. Traversal, accessibility and camera tests

Test each route in both directions, including return journeys:
- Home Meadow ↔ Village Square.
- Village Square ↔ Cassidy's Lane ↔ Forest Edge trailhead.
- Village Square ↔ Village Bridge ↔ River Gardens.
- River Gardens ↔ Garden Footbridge ↔ return route.
- Village Square ↔ Station Quarter.
- Station Quarter ↔ southern meadow loop.

Measure actual path length, gradient, cross-slope, width, turning clearance, bridge approach and resting/interaction points after terrain mesh generation. Provide an accessible route to every essential destination; scenic stairs or narrow trails must have a usable alternative.

Check third-person camera collision, orbit around buildings, bridge railings, tree trunks, indoor/outdoor transitions and visibility of the next route landmark. A learner walking south and then turning around must see a credible return route, not a blocked edge or an abrupt scene boundary.

## 9. Greybox sequence

1. Block the outer valley ridges and broad basin without buildings.
2. Set the central terrace and the river corridor elevations.
3. Sculpt headwaters, confluence and the main river spline.
4. Add floodplain and bank shelves.
5. Place provisional bridge spans and test approach grades.
6. Add only primary path splines and district envelopes.
7. Walk every route in both directions; test accessible alternatives.
8. Add building pads only after terrain and route conflicts are resolved.
9. Test the landscape camera and 360-degree orientation on the target Android device matrix.
10. Revise coordinate anchors and publish a versioned coordinate register after review.

## 10. Acceptance criteria

The terrain topology is ready for a reviewed greybox only when:
- Water consistently flows downhill and the river has a coherent catchment and outlet.
- The river remains east of the central civic terrace and does not divide core districts.
- Both proposed crossings connect real paths with safe approaches.
- No essential building or route is placed in the lowest floodplain.
- Core destinations connect in a continuous two-way path network.
- Accessible alternatives exist for essential routes.
- The learner can turn around and retrace routes without a one-way map boundary.
- Distant scenery, semi-distant scenery and walkable physical geometry are clearly distinguished.
- Camera collision and sightlines work on physical Android devices.
- Product-owner review approves the revised topology before production terrain work.

## 11. Open decisions

- Exact outer boundary and total playable area.
- Final ridge silhouette, stream source locations and river spline.
- Whether the distant southern outlet eventually opens into a wider basin, wetlands or another landscape; the initial proposal is a lower meadow basin, not a coastline.
- Final bridge design and accessible crossing solutions.
- Measured route gradients, widths, lengths and accessible alternatives.
- Exact playable/distant terrain boundary and Android rendering budgets.
- Whether a small natural pond or wetland is justified by the final drainage design; neither is assumed in this draft.

**Next dependency:** review this topology with the overhead blockout and coordinate plan, then create a terrain-only greybox. Do not begin detailed building placement until the terrain, river and route network pass traversal and accessibility review.


---

## Reconciliation addendum — coordinate baseline alignment (Draft 0.2)

**Purpose:** Resolve conflicts between the earlier terrain sketch and the later coordinate/orientation register before any Unity terrain or bridge greybox is authored.

**Working precedence:** For the next greybox planning pass, use the river and crossing coordinates in [Emerald Valley Coordinate and Orientation Plan](EMERALD_VALLEY_COORDINATE_AND_ORIENTATION_PLAN.md) as the current provisional spatial baseline. This is a planning reconciliation, not surveyed hydrology or final approval.

### Superseded river control points

The R0–R8 centreline table in Section 4 above is retained as historical design material but is **superseded for current placement work**. Use the following later control points from the coordinate plan:

| Point | X | Water Y | Z | Role |
|---|---:|---:|---:|---|
| EV-R01 | -45 | +42 | +455 | Western/north-west source stream |
| EV-R02 | +65 | +38 | +435 | Eastern source stream |
| EV-R03 | +5 | +25 | +370 | Tributary junction / woodland stream |
| EV-R04 | +35 | +12 | +315 | Main confluence zone |
| EV-R05 | +65 | +5 | +235 | Upper forest river |
| EV-R06 | +88 | -1 | +145 | River bend north of village |
| EV-R07 | +105 | -6 | +55 | Village Bridge crossing zone |
| EV-R08 | +132 | -8 | -45 | East-side garden corridor |
| EV-R09 | +165 | -11 | -155 | Garden Footbridge crossing zone |
| EV-R10 | +205 | -15 | -255 | Lower valley bend |
| EV-R11 | +235 | -20 | -355 | Southern drainage continuation |

These remain spline/control anchors, not a rendered polyline. Terrain shaping must establish the actual banks, floodplain, flow direction and water surface.

### Superseded bridge candidates

The earlier candidates in Section 5 (+112, -2, +22 and +72, -1, +92) are **retired from the current placement baseline**. They conflict with the later river and route registers.

Use these provisional crossing centres instead:

- **EV-X01 Village Bridge:** (+105, -2, +55), crossing EV-R07.
- **EV-X02 Garden Footbridge:** (+165, -8, -155), crossing EV-R09.

The bridge centres intentionally coincide in X/Z with the corresponding river centreline anchors. Their Y values are provisional deck/approach targets, not confirmed bank or deck elevations. Final bridge geometry must be solved from both bank surfaces and accessible approach grades.

### Direction and connectivity correction

The Garden Footbridge is now the **downstream/southern** crossing relative to the Village Bridge. The older description of it as an upstream/northern garden crossing is no longer current. Route EV-RT-01 and the structured route manifest provide the intended sequence: Village Square → Village Bridge → River Gardens → Garden Footbridge → Station approach.

### Greybox reconciliation rule

Do not mix the retired bridge coordinates or old R0–R8 river anchors with the current coordinate plan. If terrain sculpting proves the current anchors unsuitable, revise the coordinate plan, this document, bridge records and route nodes together under one versioned change. No bridge or route is considered validated until both bank approaches and the connected paths are physically walked in both directions.
