# Emerald Valley — Coordinate Layout and Dual-Orientation Experience
## Draft 0.1 — World-space placement proposal

**Status:** Working proposal for review and greybox testing. Coordinates are provisional design anchors, not surveyed terrain data or final production placements. No implementation is authorized by this document.

**Purpose:** Turn the Emerald Valley geography proposal into a consistent, editable world-space coordinate plan, and define how landscape exploration and portrait learning coexist without making the app feel like two disconnected products.

**Related documents:** [Master Blueprint](MASTER_BLUEPRINT.md) · [Emerald Valley Master Geography](EMERALD_VALLEY_MASTER_GEOGRAPHY.md) · [Emerald Valley Overhead Blockout](EMERALD_VALLEY_OVERHEAD_BLOCKOUT.md) · [Visual and Rendering Architecture](VISUAL_AND_RENDERING_ARCHITECTURE.md) · [UX and Accessibility](UX_AND_ACCESSIBILITY_SPEC.md) · [World Objects and Spaces](WORLD_OBJECTS_AND_SPACES.md) · [Learning Journey Sequence](LEARNING_JOURNEY_SEQUENCE.md)

---

# Part I — Dual-orientation experience

## 1. Foundational rule

**Established product direction:** The explorable world is presented in landscape orientation. Structured learning is presented primarily in portrait orientation.

Do not force every activity into one orientation. The world and the learning interface have different jobs:

- **Landscape world mode:** physical movement, 360-degree navigation, looking around, inspecting complete buildings, entering interiors, conversations in place, exploration, travel, and cinematic world experiences.
- **Portrait learning mode:** focused reading, stories, structured lessons, vocabulary, grammar, audio exercises, quizzes, puzzles that benefit from a vertical layout, writing, and focused speaking practice.
- **In-world learning mode:** selected short interactions remain in landscape when physical context is essential—for example, talking to a resident, inspecting a sign, listening to a station announcement, or choosing an object in a scene.
- **Cinematic mode:** orientation is authored per sequence. A scene may remain landscape or deliberately transition, but must not rotate unexpectedly merely for visual novelty.

Portrait is the default for focused learning, not an absolute restriction. Each activity declares its presentation mode and orientation requirement in its content metadata.

## 2. Transition and continuity contract

A landscape-to-portrait transition must feel like opening a focused activity inside the same universe, not launching a separate app.

Before leaving the world view, preserve:
- World and location identity.
- Player position, rotation, movement state, and safe navigation state.
- Camera orbit, zoom/distance, and camera mode where appropriate.
- Nearby character/object interaction state.
- Relevant story, activity, and world-state identifiers.
- Current world-time/simulation policy and pending event state.

On return:
- Restore the learner to the same safe location and facing direction unless the activity explicitly changes the world.
- Restore the correct landscape presentation and camera.
- Reconcile only the activity's intended world changes.
- Never reset the world to its spawn point merely because the device rotated.
- Handle app backgrounding, interruption, process recreation, and orientation lock without losing durable progress.

World state must be owned by world/domain systems, not by the screen or camera. Orientation changes are presentation transitions, not world resets.

## 3. Android orientation behaviour

- Support deliberate landscape world mode and portrait learning mode.
- Request orientation at controlled activity boundaries; do not continuously fight the device sensor or the user's orientation lock.
- If the device cannot rotate because orientation is locked, show a clear, accessible explanation and a supported way to continue where technically possible. Do not silently corrupt layout or strand the learner.
- Test different aspect ratios, cut-outs, navigation modes, and orientation-lock settings.
- Account for lifecycle callbacks, pause/resume, audio focus, input rebinding, safe areas, and transient layout reconstruction.
- Avoid rapid rotation loops when the OS refuses a requested orientation.
- Provide reduced-motion transitions and respect system accessibility settings where available.

**Open technical validation:** Unity 6/Android orientation handoff, activity lifecycle, input focus, audio continuity, and restoration must be proven on physical devices before architecture is locked.

## 4. Activity presentation contract

Every authored activity should declare:
- Preferred orientation: landscape, portrait, or adaptive.
- Whether it is world-anchored or standalone.
- Whether the learner can pause and return to the exact world location.
- Required input mode and accessibility alternatives.
- Whether the activity changes world, character, story, or curriculum state.
- Audio/subtitle/transcript behaviour.
- Reduced-motion and interruption recovery behaviour.

Do not make every learning activity a full-screen modal by default. Use in-world interactions when context adds meaning; use portrait focus when reading, audio controls, answer entry, or sustained concentration benefit from it.

---

# Part II — World coordinate system

## 5. Coordinate convention

Use one consistent world-space convention for the greybox and future content authoring.

| Axis / value | Meaning |
|---|---|
| X | East is positive; west is negative |
| Y | Elevation; higher terrain is positive |
| Z | North is positive; south is negative |
| Origin (0,0,0) | Centre of Village Square at the local terrain datum |
| 1 world unit | 1 metre for the initial Unity greybox |
| Rotation 0° | Building/actor forward direction faces north (+Z); implement one tested project-wide yaw convention |

Use metres for authoring and communication. Keep coordinates in local world space, not screen pixels, camera-relative coordinates, GPS coordinates, or normalized UI positions.

### 5.1 Coordinate notation

- A point is written (X, Y, Z) in metres.
- For a 2D map anchor, write (X, Z) and specify terrain height separately.
- Building coordinates identify the building placement pivot, not its front door. Every building record must separately define footprint, pivot/origin, front direction, entrance point, door clearance, and collision envelope.
- Path coordinates are centreline waypoints; width, surface, slope, and accessible alternative are separate properties.
- River coordinates identify approximate channel centreline points; bank edges, water width, depth, flow direction, and floodplain are separately authored.

## 6. Initial world envelope

**Proposed greybox envelope:** approximately 640 m east-west by 880 m north-south.

- West boundary: X = -320 m
- East boundary: X = +320 m
- South boundary: Z = -400 m
- North boundary: Z = +480 m

This is a terrain planning envelope, not a promise that every square metre is densely playable or populated. Use terrain streaming/visibility tiers and bounded active simulation. The actual playable boundary should follow natural ridgelines, forest edges, slopes, and the southern valley opening rather than a visible rectangular wall.

The map is not a flat board. Elevation, sightlines, traversable corridors, and distant backdrop geometry determine perceived scale. The greybox must test whether this footprint feels appropriately intimate on mobile; it may be scaled down or expanded after traversal-time and performance tests.

## 7. Elevation model

Use the Village Square centre as the local vertical reference. The following are **relative greybox targets**, not final surveyed heights:

| Terrain feature | Indicative elevation relative to square |
|---|---:|
| Village Square central terrace | 0 m |
| Main village streets | -1 to +2 m |
| Home Meadow | -2 to -5 m |
| Station Quarter terrace | -2 to -6 m |
| River water surface near village | -7 to -10 m |
| River floodplain / lower gardens | -5 to -8 m |
| Forest lower slopes | +5 to +20 m |
| Northern wooded ridge | +35 to +65 m |
| Distant northern mountain backdrop | +100 m and above |

The river must remain downhill along its flow path. Do not force the entire river to one constant Y value. Add local slope and terrain drainage, and keep the village terrace above the floodplain. Provide accessible gradient routes around steep slopes; do not make essential destinations reachable only by stairs or abrupt cliffs.

---

# Part III — Coordinate register

## 8. District anchor points

These points establish the first measurable spatial arrangement. They are approximate and should be adjusted together after the terrain and path greybox exists.

| ID | District / anchor | X (m) | Z (m) | Approx. Y | Placement intent |
|---|---|---:|---:|---:|---|
| EV-D01 | Village Square centre | 0 | 0 | 0 | Central social and navigation anchor |
| EV-D02 | Cassidy's Lane | -115 | +115 | +1 | Quiet residential lane north-west of square |
| EV-D03 | Forest Edge trailhead | -175 | +220 | +8 | Transition from lane to woodland |
| EV-D04 | Emerald Rise lookout | -245 | +385 | +48 | Northern ridge viewpoint |
| EV-D05 | Home Meadow centre | -175 | -155 | -3 | Learner home and personal plot neighbourhood |
| EV-D06 | River & Gardens centre | +155 | -15 | -7 | Waterside paths and planted spaces |
| EV-D07 | Station Quarter centre | +235 | -135 | -4 | Transport area on a stable terrace |
| EV-D08 | Southern Open Valley anchor | +55 | -325 | -5 | Open meadow and future expansion corridor |
| EV-D09 | Northern stream confluence zone | +35 | +315 | +12 | Main river begins after woodland tributaries join |

## 9. Landmark and public-building placement anchors

These are building pivots/anchors. Footprints, entrance locations, orientations, collision envelopes, and access paths must be authored before production.

| ID | Place / object | X (m) | Z (m) | Suggested facing | Notes |
|---|---|---:|---:|---|---|
| EV-L01 | Village Square centrepiece (clock / sculpture / fountain concept) | 0 | 0 | N/A | Choose one memorable primary landmark; final object open |
| EV-B01 | Bakery | -42 | +28 | South-east | Visible from square; door opens to public path |
| EV-B02 | Café | +32 | +48 | South-west | Outdoor seating preserves route clearance |
| EV-B03 | Market hall / covered stalls | +55 | -18 | West | Stalls may be separate modular objects |
| EV-B04 | Community library | -38 | -55 | North-east | Quiet edge of square, readable entrance |
| EV-B05 | Noticeboard | +18 | -8 | West | Public information point, not a navigation blocker |
| EV-B06 | Cassidy's house | -145 | +155 | South-east | Private character home; not purchasable or transferable |
| EV-B07 | Learner starter home anchor | -205 | -165 | East | Separate from Cassidy's property; personal home |
| EV-B08 | Station building | +245 | -145 | West | Entrance faces forecourt; platforms behind |
| EV-B09 | Garden pavilion / shelter | +185 | +5 | West | Optional quiet point near garden path |
| EV-B10 | Forest lookout shelter | -245 | +385 | South-east | Only if terrain and sightlines justify a structure |

These coordinates are not enough to place a building safely. Every building authoring record must also include:
1. Unique stable ID and version.
2. Pivot definition and ground-contact point.
3. Footprint polygon or bounding dimensions.
4. Front direction and entrance threshold coordinate.
5. Door type, hinge/slide direction, open clearance, lock state and animation contract.
6. Full physical wall, floor, roof and ceiling geometry or validated collision proxy.
7. Interior navigation volume, room connections and camera/occlusion policy.
8. Collision layers and object physicality classification.
9. Accessible entrance/route and interaction reach.
10. Streaming cell, asset tier, lighting/audio profile and persistence owner.

No façade-only building may be represented as enterable. Any location advertised as walkable/enterable must have complete traversable exterior and interior geometry.

## 10. Cassidy's Lane and Home Meadow plot anchors

### 10.1 Cassidy's Lane

| ID | Anchor | X (m) | Z (m) | Rule |
|---|---|---:|---:|---|
| EV-C01 | Cassidy house plot | -145 | +155 | Fixed character-owned property |
| EV-C02 | Lane garden / distinctive tree | -105 | +125 | Secondary wayfinding landmark |
| EV-C03 | Nearby resident home A | -80 | +155 | Only after resident/home roster is authored |
| EV-C04 | Nearby resident home B | -155 | +85 | Preserve lane width and quiet character |

### 10.2 Home Meadow

These are candidate plot-centre anchors, not final plot boundaries or an entitlement count. Keep a mix of starter homes, optional buildable plots, green buffers, paths and protected landscape.

| ID | Candidate plot | X (m) | Z (m) | Initial classification |
|---|---|---:|---:|---|
| EV-H01 | Learner starter home | -205 | -165 | Personal home |
| EV-H02 | Optional home plot A | -255 | -115 | Candidate buildable |
| EV-H03 | Optional home plot B | -145 | -225 | Candidate buildable |
| EV-H04 | Optional home plot C | -105 | -125 | Candidate buildable; check route clearance |
| EV-H05 | Shared green / play meadow | -205 | -65 | Shared community space, not private plot |
| EV-H06 | Southern meadow reserve | -120 | -295 | Protected/reserved until expansion design |

Do not automatically make every coordinate a purchasable plot. Plot boundaries, building envelopes, neighbour privacy, view corridors, path clearances, accessible routes, and protected green space take precedence. The starter home and Cassidy's home must never be confused.

## 11. River centreline proposal

The proposed river begins as small tributaries in the northern highlands, joins in the woodland, then winds down the eastern side of the central terrace before continuing south-east/south.

| River point | X (m) | Z (m) | Approx. water Y | Role |
|---|---:|---:|---:|---|
| EV-R01 | -45 | +455 | +42 | Western/north-west source stream |
| EV-R02 | +65 | +435 | +38 | Eastern source stream |
| EV-R03 | +5 | +370 | +25 | Tributary junction / woodland stream |
| EV-R04 | +35 | +315 | +12 | Main confluence zone |
| EV-R05 | +65 | +235 | +5 | Upper forest river |
| EV-R06 | +88 | +145 | -1 | River bend north of village |
| EV-R07 | +105 | +55 | -6 | Village Bridge crossing zone |
| EV-R08 | +132 | -45 | -8 | East-side garden corridor |
| EV-R09 | +165 | -155 | -11 | Garden Footbridge crossing zone |
| EV-R10 | +205 | -255 | -15 | Lower valley bend |
| EV-R11 | +235 | -355 | -20 | Southern drainage continuation |

The point list is a spline/control-point proposal, not a polyline to render literally. Use a smooth channel that respects terrain contours. Validate flow direction, channel width, bank slope, floodplain, erosion/rock placement, water depth, and safe crossings. The river should not divide the home world into disconnected halves.

### 11.1 Initial river widths

For the first greybox only:
- Upper woodland stream: approximately 2–5 m channel.
- Main river near village: approximately 8–14 m water surface.
- Lower southern channel: approximately 10–18 m where terrain supports it.

These are visual and navigation placeholders. Adjust to match valley scale and mobile readability. River banks and floodplain extend beyond the visible water surface.

## 12. Bridge and crossing anchors

| ID | Crossing | X (m) | Z (m) | Connection |
|---|---|---:|---:|---|
| EV-X01 | Village Bridge | +105 | +55 | Square/east village path ↔ River Gardens |
| EV-X02 | Garden Footbridge | +165 | -155 | North/east garden loop ↔ south/east garden loop |

Bridge deck height must match both bank elevations. Crossings need walkable ramps/approaches, railings where needed, collision, adequate width, and camera clearance. Do not set bridge height independently of river-bank terrain. A bridge is not valid merely because its map coordinate intersects the river.

---

# Part IV — Path and navigation graph

## 13. Primary route waypoints

Path coordinates represent centreline waypoints. Each segment needs authored width, surface, slope, navigation cost, accessibility classification, and optional parallel accessible route.

### 13.1 Home Meadow → Village Square → River Gardens → Station

| Node | X (m) | Z (m) | Meaning |
|---|---:|---:|---|
| EV-P01 | -205 | -165 | Learner home approach |
| EV-P02 | -135 | -105 | Meadow north-east path |
| EV-P03 | -70 | -45 | South-west village entry |
| EV-P04 | 0 | 0 | Village Square |
| EV-P05 | +65 | +25 | East village path |
| EV-P06 | +105 | +55 | Village Bridge |
| EV-P07 | +145 | +5 | River Gardens north path |
| EV-P08 | +185 | -65 | Garden route |
| EV-P09 | +165 | -155 | Garden Footbridge |
| EV-P10 | +205 | -175 | Station approach path |
| EV-P11 | +245 | -145 | Station forecourt |

This is a conceptual graph, not a required straight road. Add curves, plaza widening, seating pockets and branches where terrain supports them. Ensure station access does not require a narrow bottleneck.

### 13.2 Woodland loop

| Node | X (m) | Z (m) | Meaning |
|---|---:|---:|---|
| EV-W01 | -45 | +55 | Square north-west approach |
| EV-W02 | -95 | +105 | Cassidy's Lane junction |
| EV-W03 | -175 | +220 | Forest Edge trailhead |
| EV-W04 | -220 | +300 | Lower woodland bend |
| EV-W05 | -245 | +385 | Emerald Rise lookout |
| EV-W06 | -145 | +350 | Alternate ridge return route |

The return route must reconnect safely to the lane/valley network. Do not use steep, narrow or visually hidden terrain as the only return path.

### 13.3 Waterside loop

Connect Village Square → Village Bridge → River Gardens → Garden Footbridge → alternate garden-bank path → Village Square. The exact bank-side return connection remains dependent on river placement and bridge approach geometry; it must be drawn as a closed navigable loop in the greybox rather than implied by a line on the map.

## 14. Route quality requirements

For every essential route, record:
- Centreline waypoints and segment lengths.
- Clear width and surface type.
- Maximum longitudinal and cross slope.
- Steps, ramps, bridges, narrowings and alternate paths.
- Character turning radius and collision clearance.
- Camera sightline and occlusion risks.
- Lighting and wayfinding landmarks.
- Rest/interaction points and safe stopping spaces.
- Navigation mesh connectivity and recovery if a character is blocked.

A learner must be able to turn around and retrace their route. Avoid one-way world corridors unless a clearly authored transport/story sequence intentionally creates one and offers a fair return/recovery path.

---

# Part V — Spatial authoring and world assembly

## 15. Coordinate registry as source of truth

Maintain stable IDs for every spatially authored item. Coordinates should be stored as structured world data rather than duplicated across prose, scene scripts, and UI.

Recommended record fields:
- id, name, category, worldId, districtId
- position (x, y, z), rotation (yaw or quaternion), scale
- footprint, pivot, entrances, bounds
- terrainAnchor, heightOffset, slopeConstraint
- accessibilityRouteIds, pathConnections
- collisionProfile, navigationProfile
- streamingCell, renderTier, assetManifestId
- interactionIds, stateOwner, persistencePolicy
- status (proposed, greyboxed, tested, approved, retired)
- sourceDocument, revision, reviewNotes

Never use a display name as persistent identity. IDs survive renaming and asset replacement.

## 16. Coordinate precision and change control

- Keep early design coordinates to the nearest 1 m; do not imply centimetre-level precision before terrain is built.
- A coordinate change affecting a route, river, building, plot or sightline must update all dependent records and diagrams.
- Avoid moving the origin after content authoring begins. If the origin must change, provide a documented transform/migration.
- Maintain a single authoritative coordinate registry; supporting maps and tables should be generated from or checked against it.
- Use named coordinate anchors and references (for example, a door positioned relative to its building pivot) instead of scattering unexplained hard-coded vectors.
- Keep world-space positions independent of screen aspect ratio and camera framing.
- Use separate local coordinate systems for interiors only when needed; define their transform to the building's exterior entrance so the doorway transition remains physically continuous.

## 17. Rendering and streaming implications

- Nearby walkable/enterable spaces use complete 3D geometry and collision.
- Semi-distant scenery may use 2.5D techniques; distant mountains and scenery may use 2D/impostor or other low-cost representations.
- A location represented as distant scenery must transition to its full physical 3D version before the learner can enter or collide with it.
- Stream terrain and authored content in bounded cells. Keep stable world coordinates across cells.
- Do not simulate every resident, plant, prop or physics object continuously. Use distance/visibility/activity tiers and durable state.
- Keep collision simpler than render geometry where appropriate, but visible solid architecture must have corresponding blocking collision.
- Camera orbit and camera collision must work in outdoor spaces, narrow lanes, doorways, and interiors without clipping through solid walls.

---

# Part VI — Greybox acceptance and next decisions

## 18. Required greybox sequence

1. Create a terrain-only blockout inside the proposed world envelope.
2. Shape the north ridge, wooded slopes, central terrace, lower river corridor, Home Meadow and southern opening.
3. Add the river spline and verify that every control point descends toward the southern outlet.
4. Add only district anchor markers and primary path centrelines.
5. Walk the full primary route in both directions and verify return paths.
6. Walk the woodland and waterside loops; test slopes, crossings and camera.
7. Add building footprint boxes and explicit entrance markers, not detailed façades.
8. Test doorway approach, door clearance, threshold, interior connection and exit for one representative building.
9. Test landscape-to-portrait-to-landscape transitions at several safe locations and preserve world/camera state.
10. Profile on supported Android device tiers before expanding geometry or content density.

## 19. Acceptance criteria

The blockout passes only when:
- The learner can explore in every intended direction and return to the starting location without artificial map boundaries.
- The world reads as one connected valley, not a row of scenes.
- The river has coherent downhill flow, tributaries, banks, floodplain and a plausible outlet.
- Essential routes connect districts without accidental dead ends or inaccessible bottlenecks.
- The learner can walk around a representative complete building, enter through its actual doorway, navigate inside without passing through solid walls, and exit to the same outdoor route.
- Camera orbit, collision and framing work in outdoor and indoor spaces.
- Landscape world mode and portrait learning mode transition reliably and restore the same world state.
- The layout remains legible and comfortable on the target Android screen range.
- Terrain and world streaming meet the prototype's measured performance budget.

## 20. Open decisions — do not silently finalize

- Exact terrain dimensions and whether the proposed 640 × 880 m envelope feels right.
- Actual ridge profile, terrain heightmap, geology, vegetation zones and valley opening.
- Final river channel, flow rate, water presentation, floodplain and southern drainage destination.
- Exact bridge positions and accessible gradients.
- Building footprints, entrances, door directions, interior layouts and collision envelopes.
- Final number and boundaries of personal plots.
- Distant landmarks visible from each district and final camera composition.
- Landscape/portrait transition animation and behaviour under Android orientation lock.
- Device tiers, world streaming cell size, active simulation radius and measured performance limits.

**Approval gate:** This document is a coordinate proposal for discussion and greybox validation. It does not approve final geography, building placement, art production, or application implementation.
