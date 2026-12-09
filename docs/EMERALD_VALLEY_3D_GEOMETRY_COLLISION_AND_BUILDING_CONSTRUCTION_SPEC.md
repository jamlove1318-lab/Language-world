# Emerald Valley — 3D Geometry, Collision, Navigation and Building Construction Specification

**Version:** 0.1 production-design baseline  
**Date:** 9 December 2026  
**Status:** Authored technical design specification; not yet exported as engine geometry or validated in a running build.  
**Parent authority:** [Dimensioned World Layout, Placement and Built-Form Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md)  
**Purpose:** Convert the existing 2 km × 2 km / 56-place / 16-landscape / 23-route design into consistent 3D construction rules, collision classes, navigation requirements and first-pass dimensioned plans for representative explorable locations.

This is a focused production specification for a known gap. It does not replace the existing atlas, move canonical places, select an engine, certify accessibility or claim that meshes have been built.

---

## 1. Coordinate, scale and scene contract

### 1.1 World axes and units

- All authored dimensions are metres.
- World origin is the north-west corner of the 2,000 m × 2,000 m planning envelope.
- World X increases east; world Y increases south; world Z increases upward.
- Sea level is Z = 0 m.
- Atlas conversion remains: world X = atlas X × 2; world Y = atlas Y × 2.
- The atlas anchor is a place's approach/identity anchor, not automatically its building-centre point.
- Local building plans use a separate local frame: origin at the south-west exterior corner of the ground-floor footprint; local X east; local Y north; local Z up. The export adapter must convert local north-positive Y to world south-positive Y as required.
- Keep all transforms unapplied only when the selected engine/import pipeline explicitly requires it. Exported production meshes must have documented scale, rotation, origin and forward direction.

### 1.2 Character and interaction scale

These are initial game-design dimensions, not real-world building-code claims:

| Element | Initial design value |
|---|---:|
| Standard learner standing height | 1.70 m |
| Character collision capsule | 0.90 m diameter × 1.80 m total height |
| Capsule centre offset | 0.90 m above walk surface |
| Comfortable single-person passage | 1.20 m clear |
| Preferred public accessible route | 1.80 m clear |
| Public doorway clear opening | 1.00 m target; 0.90 m absolute authored minimum |
| Double public doorway | 1.80–2.20 m clear |
| Turning space at important interaction nodes | 1.80 m diameter clear circle |
| Standard conversational distance | 1.2–2.0 m |
| Object interaction reach | 1.3 m from character interaction origin |
| Door interaction trigger | 1.0–1.4 m approach zone |
| Camera collision clearance | 0.15 m from solid surfaces; avoid camera entering walls |

A character capsule is a movement proxy, not the visible character mesh. Hair, clothing, bags and animation must not enlarge the movement collider unless they genuinely block movement.

### 1.3 Asset origin and naming

Every production asset receives a stable semantic ID, independent of filename. Examples:

- `EV-BLD-PLA002-CAFE-SHELL`
- `EV-COL-PLA002-CAFE-STATIC`
- `EV-NAV-PLA002-CAFE-GROUND`
- `EV-INT-PLA002-COUNTER-01`
- `EV-TRG-PLA002-ENTRY`

Required metadata: canonical parent ID, metres-per-unit, local origin, forward axis, bounds, LOD tier, visual material set, collision class, interaction class, access state, asset version, provenance/licence and validation status.

Do not encode gameplay logic in artist object names. Keep visual mesh, collision proxy, navigation surface and interaction trigger independently addressable.

---

## 2. Geometry layers and collision taxonomy

### 2.1 Three separate layers

1. **Render geometry** — visible surfaces, materials, bevels, foliage, glass, decorative detail and animated parts.
2. **Physical geometry** — simplified collision surfaces that block, support, slide or constrain movement.
3. **Interaction geometry** — trigger volumes and semantic points for doors, counters, seats, exhibits, NPC conversations, transport and learning activities.

A single detailed render mesh must not automatically become the collision mesh. Small trim, leaves, fabric, handles, glass decoration and loose clutter should not create hundreds of tiny physical obstacles.

### 2.2 Collision classes

| Class | Meaning | Typical use |
|---|---|---|
| COL-WALK | Walkable support surface | Floors, paths, bridge decks, ramps, stairs |
| COL-SOLID | Blocks character movement | Building walls, closed doors, retaining walls, large furniture |
| COL-LOW | Low obstacle with defined step/slide behaviour | Kerbs, low planters, small landscape edges |
| COL-BOUNDARY | Safety boundary | Cliff guards, restricted quay edge, railway/service boundaries |
| COL-ONEWAY | Directional movement boundary | Staff-only door, gated school/service access |
| COL-WATER | Water-volume classification | River, harbour, sea; swim/wade/boat policy |
| COL-VEHICLE | Vehicle-only or vehicle-blocking | Road bollards, cargo gates, service access |
| COL-TRIGGER | Non-blocking interaction volume | Door, seat, shop counter, exhibit, conversation |
| COL-NAV-EXCLUDE | Excluded from NPC navigation | Furniture, planting beds, private zones, water |
| COL-CAMERA | Camera-only obstruction | Thin walls, foliage masses, interior partitions |

### 2.3 Collision construction rules

- Static architecture uses a small number of simple convex or box-based colliders wherever possible.
- Long walls use continuous collider segments with joined corners; avoid gaps at wall junctions.
- Doorways are actual openings in wall collision. Do not place a hidden wall collider across an operable doorway.
- Closed doors use a door-leaf collider that rotates/slides with the visible door. Open doors must clear the usable passage.
- Glass that is physically solid receives a simple transparent-surface collider; decorative glass panes must not create narrow collision seams.
- Stairs use visible step geometry plus a continuous walkable ramp/capsule-friendly navigation surface where the chosen engine supports it. Do not force the character capsule to snag on every stair nosing.
- Furniture collision should match the usable footprint, not the ornate silhouette. Chairs can be approached and sat on; tables block passage at their real base/leg envelope.
- Railings and low walls must have continuous safety colliders; do not use invisible full-height walls where a visible guardrail is expected.
- Foliage uses broad low-cost collision only when it should block movement. Small flowers, grass and hanging leaves are generally non-blocking.
- Water edges need explicit transition bands. The visible water plane alone is not a safe boundary.
- Collision surfaces must be checked from both sides and at corners, thresholds, ramps, doors and mesh seams.

### 2.4 Character movement states

The movement system must distinguish:
- ordinary walk/run;
- stairs and ramps;
- seated interaction;
- door entry/exit;
- shallow-water wading only where explicitly allowed;
- boat boarding/disembarking at authored dock points;
- climbing only on authored climbable objects;
- blocked/restricted access;
- scripted movement during cinematics.

Do not allow free climbing on arbitrary building shells, railings, roofs, cliff faces, dock machinery or private garden walls.

---

## 3. Terrain and water geometry specification

### 3.1 Terrain is a continuous authored surface

The terrain model must not be built as 16 disconnected flat rectangles. GEO anchors define landscape envelopes and elevation bands; the terrain mesh must blend continuously between them.

Required terrain layers:
1. Base elevation surface / heightfield.
2. Sculpted terrain mesh for ridges, ravines, stream valleys, cliff faces and coast.
3. Walkable terrain surfaces with slope and access metadata.
4. Landscape material zones (grass, woodland floor, rock, soil, sand, wetland).
5. Waterbeds and water-volume surfaces.
6. Retaining structures, embankments and engineered quay/bridge transitions.
7. Terrain collision and navigation surfaces.

### 3.2 Authoring resolution

Initial production authoring targets:

| Area | Geometry target | Purpose |
|---|---|---|
| Whole-world terrain | 25 m control grid or equivalent terrain tiles | Establish macro elevation and broad landforms |
| District terrain | 5 m control grid | Resolve streets, slopes, stream corridors and terraces |
| Near-player terrain | 1–2 m local refinement where visible/interactive | Steps, banks, paths, garden edges and small landforms |
| Cliff/rock/shoreline | Hand-authored mesh sections | Avoid grid-stair-step appearance and provide controlled boundaries |
| Building plots | Exact footprint and local grade breaklines | Prevent foundations floating or clipping |
| Road/path surface | Dedicated spline/mesh with width and crossfall | Preserve clear widths and smooth navigation |

These are modelling targets, not a commitment to a particular engine's terrain system. Do not use the finest resolution over all 4 km²; refine only where the learner can approach.

### 3.3 Elevation control and grade

Use the elevation bands in the dimensioned world specification as the constraints. For every terrain tile record:
- tile bounds and neighbouring tile IDs;
- min/max elevation;
- authored control points and breaklines;
- maximum slope by surface class;
- walkable polygons;
- drainage direction;
- water proximity and flood/closure state;
- material and vegetation zones.

Main public accessible routes should target ≤5% grade wherever the world layout permits. Local residential lanes target ≤6%. Steeper optional trails must be labelled and must never be the only route to a required lesson or service. Avoid abrupt vertical discontinuities; use a ramp, stair, retaining wall or authored natural transition.

### 3.4 Water geometry and movement policy

- Build stream/river/estuary/harbour/sea water as distinct connected water bodies or connected segments with shared level/flow metadata, not unrelated blue planes.
- River and stream beds must sit below the normal water surface and have bank transition meshes.
- The visible shore edge, water collision boundary and wading/swimming boundary are separate authored lines.
- Required public paths remain outside hazardous water boundaries; bridges have solid deck colliders and continuous guardrail colliders.
- The harbour channel is navigable only by authored boats. Pedestrians cannot walk through the channel or cross cargo work areas.
- Beach water entry is optional and bounded. No lesson requires swimming.
- Tidal estuary changes may alter exposed mud/reed meshes and water level, but must not unexpectedly invalidate required paths or strand NPCs.
- Boat movement uses a separate water-navigation volume and dock approach spline; boats do not use pedestrian navigation meshes.

### 3.5 Terrain acceptance checks

- No visible gaps or height discontinuities between adjacent terrain tiles.
- Every building foundation contacts its prepared pad without floating or terrain penetration.
- Every route surface meets its recorded width and grade class.
- No required route ends at a water/cliff/railway boundary.
- Bridge deck, bank and path transitions have no capsule-catching gaps.
- Water volumes do not overlap walkable ground unexpectedly.
- Every hazard boundary has a visible counterpart and a physical boundary.
- Macro ridge, village terrace, garden plateau, stream, river, estuary, harbour, beach and headland remain visually and spatially connected.

---

## 4. Route, navigation and public/private geometry

### 4.1 Route construction

The 23 canonical route corridors and their widths remain governed by the dimensioned world specification. Each route is exported as:
- a centreline spline with ordered control points;
- a width profile;
- a surface mesh;
- a walkable navigation polygon;
- a collision/support surface;
- junction and crossing nodes;
- gradient samples;
- accessibility alternative links;
- lighting, drainage and edge-treatment metadata;
- closure conditions where weather or safety requires them.

Do not assume a route's straight-line atlas distance is its final spline length. Preserve the authored waypoint topology and validate the final curved path against the stated approximate length.

### 4.2 Junction rules

- Junctions must preserve the clear width of each connecting route.
- Props, trees, signs, stalls, benches and door swings must remain outside the clear route.
- Public and service paths must be separate where the place specification requires it.
- A crossing must connect walkable surfaces without a lip or collider gap.
- NPC navigation must not cut through private plots, locked buildings, school-controlled zones, hospital clinical areas, cargo operations or cinema backstage.
- Provide a public bypass around every restricted area.

### 4.3 NPC navigation

Use navigation areas/tags rather than one universal navmesh:
- NAV-PUBLIC;
- NAV-RESIDENTIAL;
- NAV-STAFF;
- NAV-SCHOOL-RESTRICTED;
- NAV-CLINICAL-RESTRICTED;
- NAV-HARBOUR-STAFF;
- NAV-RAIL-SERVICE;
- NAV-BOAT;
- NAV-OPTIONAL-TRAIL;
- NAV-PRIVATE-HOME.

NPCs may enter only areas permitted by their role, schedule, relationship and access rules. Dynamic chairs, market stalls, seasonal props and doors must update navigation safely without leaving holes or trapping agents. Crowd agents use simplified collision and do not block the learner's required route.

### 4.4 Door and threshold geometry

- Public entrance landing: target 3 m clear apron where site permits.
- Ordinary door approach: keep 1.5 m clear.
- Staff/service door: keep 2 m service clearance.
- Door threshold should be flush or a very small bevelled transition.
- Door swing must not collide with fixed furniture or block the only accessible path.
- Entry trigger sits outside the leaf swing and does not require the character to press against the door.
- Each entrance has a semantic ID, access policy, destination room and return point.

---

## 5. Building construction standards

### 5.1 Shared shell construction

Initial authored values for the stylized world:

| Element | Target |
|---|---:|
| Exterior masonry/plaster wall | 0.25–0.30 m |
| Interior partition | 0.12–0.15 m |
| Floor slab | 0.18–0.25 m |
| Ground-floor finished floor above exterior grade | 0.10–0.20 m |
| Residential ceiling clear height | 2.70 m |
| Public room ceiling clear height | 3.20–4.20 m |
| Tall public/civic hall | 4.50–6.00 m |
| Roof build-up (visual shell) | 0.25–0.45 m |
| Eaves overhang | 0.45–0.75 m |
| Internal stair clear width | 1.00–1.20 m |
| Public stair clear width | 1.50 m target |
| Public corridor | 1.80 m target; 1.50 m minimum |
| Residential corridor | 1.00–1.20 m |
| Public interior turning node | 1.80 m clear diameter |

Values are virtual-world design targets. Engine-specific mesh thickness, lightmap and collision tolerances must be checked during blockout.

### 5.2 Shell, floor and roof separation

Each building should be assembled from independently replaceable groups:
- foundation/plinth;
- exterior wall shell;
- interior partitions;
- floor slabs;
- roof structure and roof covering;
- doors and windows;
- stairs/ramps;
- fixed joinery;
- furniture and movable props;
- render-only details;
- collision proxies;
- interaction anchors;
- navigation surfaces.

Roof geometry should be removable or hidden for interior camera modes without removing roof collision from the outside world. Interior camera mode must not expose a permanently missing roof to other views.

### 5.3 Openings

Door/window apertures must be real openings in the wall shell, not dark textures on a solid wall when the learner can approach them. Each opening record includes:
- opening width and height;
- sill/head elevation;
- wall host and local position;
- opening type;
- swing/slide direction;
- glass/opaque state;
- collision state;
- access policy;
- interaction trigger.

---

## 6. First detailed construction plans

The plans below are authored first-pass geometry for the initial connected production slice. They are not final engineering drawings. Local dimensions are in metres. Coordinates are measured from each building's south-west exterior corner; local X east, local Y north, local Z up. Room sizes are nominal clear internal dimensions after exterior wall thickness and partitions.

### 6.1 PLA-002 — Village Café

**World anchor:** (910 m E, 940 m S).  
**Site envelope:** 30 × 24 m.  
**Building footprint:** 18 × 14 m.  
**Height:** approximately 8.5 m, two floors.  
**Entry orientation:** south/frontage toward the village pedestrian approach; preserve the public route and outdoor terrace.

**Ground floor plan**
- Exterior shell: 18.0 × 14.0 m; exterior wall target 0.28 m.
- Main customer room: approx. 10.8 × 7.2 m at the south/front half; 8–10 tables, counter queue and 1.8 m clear central circulation.
- Service counter: 4.8 × 0.9 m, on the north-east side of customer room; service interaction anchors along customer-facing edge.
- Kitchen/preparation: approx. 5.0 × 5.2 m in north-east rear zone; staff-only.
- Dry/cold store: approx. 2.2 × 2.4 m adjoining kitchen.
- Accessible WC: approx. 2.2 × 2.4 m, reached from public circulation without crossing kitchen.
- Stair to upper residence: approx. 1.0–1.1 m clear, enclosed on west/rear side; not through kitchen.
- Public entry: 1.2 m clear double/paired door arrangement centred on south façade; 1.8 × 2.0 m landing outside.
- Rear staff/service door: 0.9 m clear, connected to a 2 m service clearance zone.
- Outdoor terrace: approx. 7 × 4 m within site envelope; tables remain outside the 4.5–6 m street route clear width.

**Upper floor**
- Private residence reached by separate stair.
- Living/dining room approx. 5.0 × 4.0 m.
- Kitchenette approx. 2.4 × 2.6 m.
- Bedroom approx. 3.6 × 3.4 m.
- Bathroom approx. 2.2 × 2.4 m.
- Landing/storage and windows toward square/lane.
- Upper floor is not part of the public café route; access by resident/story permission only.

**Collision and interaction**
- COL-SOLID: exterior walls, partitions, fixed counter body, kitchen equipment, stair enclosure.
- COL-WALK: ground floor, stair navigation surface, upper floor, terrace.
- COL-TRIGGER: front entry, service door, counter order point, 2–3 table-seat points, WC door, stair access.
- COL-NAV-EXCLUDE: kitchen, store, staff stair access when not authorized.
- Movable chairs use simplified low-cost blockers only when occupied/placed; never create narrow unpassable gaps in the public circulation loop.
- Door leaf collider follows animation; open door must leave at least 1.0 m clear passage.

### 6.2 PLA-004 — Bakery / Food Counter

**World anchor:** (890 m E, 1070 m S).  
**Site envelope:** 22 × 18 m.  
**Building footprint:** 12 × 10 m.  
**Height:** approximately 7.5 m, two floors.

**Ground floor**
- Public sales room approx. 5.0 × 4.2 m at south/front.
- Display counter 2.4 × 0.8 m, with customer interaction edge.
- Bake/preparation room approx. 4.0 × 4.0 m at rear.
- Oven/heat feature against a protected rear wall; visual heat effects do not use physical collision.
- Ingredient store approx. 1.6 × 1.8 m.
- WC/handwash niche approx. 1.6 × 1.8 m where the final layout allows.
- Public entry 1.0–1.2 m clear; staff door 0.9 m clear.
- Public queue area must not obstruct the external lane.

**Upper floor**
- Small private residence / rest room, accessed by separate compact stair.
- Living room, bedroom, washroom and storage; not publicly navigable.

**Collision**
- Kitchen/bake room is NAV-STAFF.
- Oven, counters and shelving use simplified solid colliders.
- Product display interaction is a trigger in front of the counter, not a collider inside the counter.
- Hot/working zone has an access boundary and readable visual cues.

### 6.3 PLA-027 — Village Library

**World anchor:** (1430 m E, 860 m S).  
**Site envelope:** 48 × 36 m.  
**Building footprint:** 26 × 20 m.  
**Height:** approximately 10 m, two floors.

**Ground floor programme**
- Entrance vestibule approx. 3.0 × 3.0 m, south-facing; double doors 1.8 m clear.
- Welcome/issue desk approx. 4.0 × 2.0 m with accessible interaction edge.
- Main reading room approx. 10.0 × 8.0 m, with 1.8 m central circulation and 1.2 m between accessible table zones.
- Children's/story corner approx. 4.0 × 4.0 m, visually connected but acoustically softer.
- Listening/audio nook approx. 3.5 × 3.0 m; headphone/audio interaction anchors.
- Accessible WC approx. 2.2 × 2.4 m.
- Staff workroom/store approx. 3.0 × 3.0 m, staff-only.
- Main stair approx. 1.2 m clear, plus accessible upper-floor route if the final engine/building design includes a lift; do not imply stair-only access to required content.

**Upper floor programme**
- Quiet study room approx. 8.0 × 6.0 m.
- Language/media room approx. 6.0 × 5.0 m.
- Small group room approx. 4.0 × 4.0 m.
- Archive/storage approx. 3.0 × 3.0 m, staff-only.
- Balcony/reading gallery only where guardrail and camera clearance are validated.

**Collision and navigation**
- Public floors and circulation are COL-WALK / NAV-PUBLIC.
- Staff workroom and archive are NAV-STAFF.
- Shelves use simplified solid colliders with rounded approach corners; shelf aisles maintain at least 1.2 m clear, primary route 1.8 m.
- Book browsing, reading seats, listening stations and group tables each receive independent interaction anchors.
- Do not make every book individually collidable; book spines are render-only and shelves use a single simplified collider per unit.

### 6.4 PLA-015 — Cassidy's Home Enclave

**World anchor:** (360 m E, 660 m S).  
**Site envelope:** 65 × 55 m.  
**House footprint:** 19 × 15 m.  
**Height:** approximately 9 m, two floors.  
**Access:** private, invitation/story-controlled; public path must bypass the enclave.

**Ground floor**
- Covered entry porch approx. 3.0 × 2.0 m.
- Entry/mudroom approx. 2.5 × 2.4 m.
- Main living room approx. 6.0 × 5.0 m, with fireplace/feature wall and garden-facing windows.
- Kitchen approx. 4.0 × 3.6 m, connected to dining.
- Dining area approx. 4.0 × 3.5 m.
- Library/study approx. 4.0 × 4.0 m with bookshelf wall, desk and memory objects.
- Utility/storage approx. 2.0 × 2.0 m.
- Ground-floor WC approx. 1.8 × 2.0 m.
- Stair approx. 1.0–1.1 m clear; circulation must not cut through the kitchen work triangle.

**Upper floor**
- Cassidy's private bedroom and personal sitting space.
- Bathroom and wardrobe.
- Quiet writing/creative room or secondary study as established by Cassidy's character canon.
- Landing with view to garden/woodland.
- Any room not yet established by character canon remains a flexible reserved room, not an invented biographical fact.

**Garden and approach**
- Private approach path approx. 2 m clear, curved and screened.
- Main sitting garden, planting beds and one quiet outdoor interaction point.
- No public through-route, no learner-owned plot overlap and no resident shortcut through the garden.

**Collision and access**
- Enclave boundary uses visible low wall/hedge plus COL-BOUNDARY only at private access points; avoid invisible perimeter walls.
- Front door is COL-ONEWAY/access-controlled until invitation.
- Interior is NAV-PRIVATE-HOME.
- Garden objects use simplified collision; planting beds are NAV-EXCLUDE.
- Cassidy's home asset must be reconciled with the approved character/home bible before detailed furnishing is finalized.

### 6.5 PLA-001 — Village Green / Community Square

**Anchor:** (1000 m E, 1000 m S).  
**Square:** 70 × 60 m open-space envelope.  
**Geometry**
- Main paved civic surface with gently varied stone pattern; no single raised platform that blocks cross-square movement.
- Central fountain/well footprint approx. 4.0 × 4.0 m; low rim height 0.45–0.60 m, solid collision around basin, no hidden full-height barrier.
- Mature shade-tree planting islands: each tree pit approx. 2.5–3.5 m diameter, with visible low edge; canopy is render-only.
- Four principal accessible crossing routes, each at least 4 m clear, connect the square's street approaches.
- Market/event power and stall anchor points remain outside the primary clear route.
- Seating is grouped in bays with 1.8 m turning/through space preserved.
- Fountain, notice point, event anchor, resident gathering points and learner interaction points are separate triggers.

**Collision**
- Paving is COL-WALK.
- Fountain basin, tree pits, fixed benches and stone planters are COL-SOLID/COL-LOW as appropriate.
- Leaves, water spray and decorative particles are non-colliding.
- Temporary market stalls must register dynamic collision and navigation exclusion when active; the event layout may not close the accessible cross-square spine.

### 6.6 Learner home — reusable starter module

The learner home uses the existing small detached-home module unless the learner chooses another approved plot/building family.

**Starter shell:** 9 × 11 m footprint, two floors, ridge 8–9 m; lot approx. 17 × 25 m.  
**Ground floor:** entry/coat zone, living room approx. 4.0 × 4.0 m, kitchen/dining approx. 4.0 × 4.0 m, washroom approx. 1.8 × 2.0 m, stair approx. 1.0 m clear, storage under stair.  
**Upper floor:** bedroom approx. 3.6 × 3.6 m, flexible study/hobby room approx. 3.0 × 3.2 m, bathroom approx. 2.0 × 2.2 m, landing/storage.  
**Outdoor:** small front threshold, compact garden/patio and side service path; no oversized lawn.

Learner personalization may replace materials, furniture, garden items and non-structural façade elements within the approved module. It must not remove required wall collision, block the entrance, exceed plot bounds or violate neighbour/path clearances.

---

## 7. First connected blockout scope

The first blockout must be spatially connected, not isolated showcase rooms:

1. Village Green (PLA-001) and its four public approach edges.
2. Café (PLA-002), bakery (PLA-004) and their street frontage.
3. The connecting lane segments and the clear route to the library (PLA-027).
4. Cassidy's approach and house exterior as a separate private branch, with no public shortcut.
5. One learner-home plot module in an approved learner plot pocket, without claiming the remaining plots are built.
6. Terrain pads, street surfaces, curbs, retaining edges, drainage and route junctions around these locations.
7. One complete outdoor-to-indoor transition, including door, interior collision, navigation and return point.

This is the minimum geometry slice to prove scale, building construction, collision, access, navigation, camera and visual coherence. It is not the complete 56-place world.

---

## 8. Export and runtime data contract

The selected runtime may change the file formats, but the source assets must preserve these concepts:

- Render meshes exported as glTF/GLB or an equivalent open interchange format.
- Collision proxies exported separately or tagged in a documented collision collection.
- Navigation surfaces exported or generated from explicitly marked walkable source geometry.
- Interaction anchors exported as named transforms/points with semantic IDs and metadata.
- Terrain tiles and route splines retain stable GEO/RTE IDs and world coordinates.
- Materials use shared master definitions and controlled variants; do not duplicate a unique material for every object.
- LOD groups preserve the same semantic identity and world transform.
- Dynamic doors, stalls, boats and furniture declare which collision/navigation components update when their state changes.
- No runtime depends on a Blender collection name or artist-only hierarchy without a stable metadata mapping.

A Blender-first authoring workflow is a candidate because it supports modelling, collision proxies and glTF export, but engine choice remains open until an Android vertical slice is profiled.

---

## 9. Required validation and acceptance gates

### Geometry
- [ ] All 56 place anchors remain unchanged unless a documented change is approved.
- [ ] Building footprints fit their site envelopes and do not overlap adjacent canonical sites.
- [ ] Terrain pads, retaining edges and foundations have no visible or physical gaps.
- [ ] Route splines connect all intended endpoints and preserve clear widths.

### Collision and navigation
- [ ] Learner capsule passes every required door, corridor, stair/ramp, bridge and route.
- [ ] No snagging at wall corners, stair nosings, door frames, furniture edges or terrain seams.
- [ ] No invisible barriers in public circulation.
- [ ] Restricted/private areas cannot be entered without permission.
- [ ] NPCs cannot navigate through walls, water, private plots or restricted service zones.
- [ ] Dynamic doors and event props update collision and navigation correctly.

### Accessibility and usability
- [ ] Required learning/service routes have a step-free accessible alternative where the terrain permits.
- [ ] Important public interaction points have turning space and approach clearance.
- [ ] Text, signs, entrances and route edges remain readable at the actual camera distance.
- [ ] Reduced-motion and non-audio interaction alternatives are preserved.

### Android performance
- [ ] Dense street, indoor room, vegetation, resident and weather test scenes are profiled on the actual target phone.
- [ ] Collision complexity, draw calls, texture memory, CPU/GPU time, heat and frame pacing are recorded.
- [ ] LOD transitions do not change collision, access or landmark identity unexpectedly.
- [ ] Low-performance mode preserves essential geometry and route readability.

**No gate is marked passed until an actual blockout/build has been tested.**

---

## 10. Immediate production sequence

1. Create the terrain control surface and water/shoreline blockout from GEO-01–GEO-16.
2. Create the Village Green and connected street/path blockout.
3. Construct the café and bakery shells from the plans above.
4. Add their independent collision, navigation and interaction layers.
5. Add the library and one learner-home module.
6. Add Cassidy's exterior, private boundary and controlled entry.
7. Run capsule, door, route, NPC navigation and camera tests.
8. Only then begin detailed architectural modelling, furniture dressing and final materials.

**Truthful status:** This document now supplies the first-pass 3D construction and collision design contract for terrain, routes and six representative places. It does not yet contain detailed drawings for all 56 places, all room furniture coordinates, a complete terrain vertex dataset, exported meshes, a chosen engine, or tested collision/navigation. Those are explicit production tasks, not completed work.


---

## 6.7 PLA-029 — Theatre / Community Performance Venue

**World anchor:** (1,580 m E, 1,040 m S).  
**Site envelope:** 60 × 48 m. **Building footprint:** 32 × 26 m. **Height:** approx. 12 m, two floors.  
**Identity:** village-scaled live-performance venue, distinct from PLA-056 cinema. The theatre supports live stage performances, rehearsals, audience participation and community events.

**Ground floor spatial arrangement**
- South-facing public entrance and covered arrival apron; retain a 3 m clear public landing.
- Foyer/reception approx. 95 m² with ticket/entry point approx. 18 m²; keep the foyer as a clear orientation space rather than a retail lobby.
- Auditorium approx. 210 m², flexible 120–160 seats; stage approx. 90 m² at the north end.
- Main audience circulation aisles target 1.5 m clear; cross-aisles target 1.8 m; wheelchair seating/companion positions integrated rather than isolated.
- Accessible public WC approx. 18 m² and circulation/egress approx. 55 m².
- Backstage route connects stage to dressing/green room and equipment store without crossing public foyer.
- At least two clearly legible audience egress routes; exact code-compliant egress sizing remains subject to local technical review before implementation.

**Upper/backstage arrangement**
- Dressing/backstage approx. 55 m², green room approx. 25 m², equipment store approx. 20 m² and control booth approx. 12 m².
- Control booth overlooks stage/auditorium without exposing staff-only access to public navigation.
- Any upper gallery/balcony is optional and must not be required for core activities.

**Collision/navigation**
- COL-WALK on foyer, auditorium aisles, stage only during authored access, backstage and staff route.
- Audience seats use grouped low-cost colliders; do not create narrow chair-leg collision.
- Stage edge has a visible low boundary and controlled access outside performance states.
- NAV-PUBLIC covers foyer, public WC and audience circulation; NAV-STAFF covers backstage, dressing, store and control booth.
- Interaction anchors: ticket/entry, programme board, seat groups, stage mark, rehearsal point, backstage door and audience participation point.
- Curtains, stage lighting and set dressing are render/animation elements unless specifically authored as physical props.

## 6.8 PLA-051 — Emerald Valley Community School

**World anchor:** (1,220 m E, 710 m S).  
**Campus envelope:** 125 × 95 m. **Main block:** 42 × 30 m. **Height:** approx. 12 m, 2–3 floors.  
**Identity:** a small community school with a welcoming civic frontage, protected student areas, courtyard, covered walkway and outdoor learning garden. It is not a public shortcut.

**Ground-floor arrangement**
- Public forecourt leads only to reception; entry vestibule approx. 3 × 3 m and reception approx. 45 m².
- Four classrooms, each approx. 48 m², arranged along a supervised corridor around a courtyard-facing edge.
- Shared learning/resource room approx. 65 m².
- Activity/dining room approx. 100 m² with a separate service/kitchen support route.
- WC/changing provision approx. 30 m²; accessible WC and turning space are mandatory in final plan.
- Circulation allowance approx. 120 m² includes corridor, protected entry and stair/lift core.
- Controlled student courtyard and outdoor learning garden connect to supervised internal circulation, not directly to public roads.

**Upper floor**
- Two additional classrooms, each approx. 48 m².
- Staff/meeting room approx. 45 m².
- Library/resource room approx. 55 m².
- Storage/services approx. 40 m².
- A third floor is reserved only for future specialist/administrative rooms if needed; do not fill it with invented facilities.

**Campus geometry**
- Covered walkway connects the main block, supervised courtyard and outdoor learning garden.
- Boundary is a visible school fence/hedge with controlled gates; public forecourt remains outside the student-only zone.
- Service/delivery access is separate from student arrival.
- Arrival/drop-off must not conflict with pedestrian approach or public route clear widths.

**Collision/navigation**
- NAV-PUBLIC: forecourt, reception and any explicitly public event room.
- NAV-SCHOOL-RESTRICTED: classrooms, student courtyard, learning garden and internal corridors.
- NAV-STAFF: staff room, service/kitchen and storage.
- Classroom doors and courtyard gates use access-controlled triggers; no invisible barrier across a visible public door.
- Furniture colliders are simplified; desk/chair layouts preserve a continuous accessible route and a clear teaching area.
- Interaction anchors: reception, classroom teaching position, student desk groups, library/resource shelves, activity room, courtyard garden and notice board.
- Safeguarding, supervision, privacy and visitor permissions are runtime rules, not merely door colliders.

## 6.9 PLA-052 — Emerald Valley General Hospital

**World anchor:** (780 m E, 1,110 m S).  
**Campus envelope:** 115 × 90 m. **Main block:** 40 × 28 m. **Height:** approx. 14 m, three floors.  
**Identity:** calm, legible fictional general hospital and public service setting. It is not a medical simulator; sensitive clinical spaces remain controlled and non-instructional unless separately reviewed.

**Ground floor — public/outpatient**
- Public entrance under a sheltered drop-off canopy; ambulance/service approach is physically separate.
- Reception/waiting approx. 110 m², with clear sightline to reception and wayfinding.
- Triage approx. 24 m² immediately adjacent to controlled clinical corridor, not inside the public waiting flow.
- Four consultation rooms, each approx. 16 m².
- Treatment room approx. 35 m².
- Diagnostics approx. 45 m².
- Pharmacy approx. 22 m² with public-facing counter and staff-only storage.
- Public WC approx. 18 m²; circulation approx. 130 m².
- Public path terminates at controlled reception/consultation access; it does not expose patient/staff-only zones.

**Upper floors**
- Six short-stay rooms, each approx. 20 m², distributed along a staff-supervised corridor.
- Staff base approx. 35 m², staff/support approx. 65 m² and plant/store approx. 55 m².
- Remaining floor area is reserved for vertical circulation, service risers, accessible lift, protected stair and future validated clinical support—not unreviewed clinical functions.

**External campus**
- Public entrance plaza and planted quiet court.
- Separate ambulance bay with direct controlled clinical access.
- Separate deliveries/waste/service yard.
- Emergency vehicle route must not use the public forecourt as a turning area.
- Provide a step-free public approach and protected pedestrian crossing from the public route.

**Collision/navigation**
- NAV-PUBLIC: forecourt, reception/waiting, public WC and designated outpatient path.
- NAV-CLINICAL-RESTRICTED: triage, consultation, treatment, diagnostics and short-stay zones.
- NAV-STAFF: staff base, plant, stores and service yard.
- Ambulance/service route uses vehicle navigation and dedicated COL-VEHICLE boundaries; it must remain separate from pedestrian navigation.
- Interaction anchors: public reception, wayfinding, pharmacy counter and designated public service points. No clinical treatment interaction is implied.
- Privacy screens, doors and controlled thresholds must prevent camera peeking into private patient spaces.

## 6.10 PLA-053 — Emerald Valley Mall

**World anchor/approach:** (1,220 m E, 1,070 m S); building centre offset approx. +100 m east of approach anchor.  
**Site envelope:** 140 × 105 m. **Building footprint:** 60 × 42 m. **Height:** approx. 14 m, two floors.  
**Identity:** village-scale covered market/mall with daylight atrium and 12–18 small tenant units; it must not become an oversized metropolitan shopping complex or duplicate the open-air market.

**Ground floor**
- Main public entrance opens into a daylight atrium/circulation zone approx. 260 m².
- Six to nine tenant units at ground level, each averaging 45–65 m²; varied shopfronts but a consistent accessible frontage line.
- Food-court corner approx. 150 m², connected to public seating and waste-return points without crossing tenant back-of-house.
- Public WC approx. 35 m² and family/quiet room approx. 18 m².
- Services/circulation allowance approx. 180 m², including stairs/lift and clear public movement.
- Main public circulation loop target 2.4–3.0 m clear; local shop approaches target 1.8 m clear.
- A central orientation point makes the exits, floors, amenities and main destinations legible.

**Upper floor**
- Remaining six to nine tenant/experience units and seating; upper retail/experience/seating allowance approx. 450–600 m².
- Upper-level route connects to lift and stairs; no required destination is stair-only.
- Optional balcony overlooks atrium with continuous guardrail collision and camera-safe railing height.
- No unapproved entertainment tenant or extra major attraction is implied.

**Service geometry**
- Loading yard, waste handling and staff circulation sit on a separate service edge.
- Delivery vehicles do not cross the public atrium or pedestrian entry plaza.
- Service doors, loading dock and waste room are NAV-STAFF / COL-VEHICLE controlled.
- Public approach route and service approach remain physically separate.

**Collision/navigation**
- NAV-PUBLIC covers atrium, shopfront loop, food court, public amenities and lift/stair lobbies.
- NAV-STAFF covers stores, tenant back rooms, loading, waste and management office.
- Shop display plinths and kiosks use simplified colliders and may not intrude into the clear circulation loop.
- Interaction anchors: directory, shop counters, selected tenant displays, food counter, seating groups, amenities and event information point.
- Dynamic crowds and temporary kiosks must not close the main accessible loop.

## 6.11 PLA-056 — Emerald Valley Cinema and Personal Theatre

**World anchor:** (1,510 m E, 960 m S).  
**Site envelope:** 62 × 48 m. **Building footprint:** 32 × 22 m. **Height:** approx. 11 m, two floors.  
**Identity:** a village cinema with marquee, poster bays, warm foyer and acoustic transition. It is distinct from PLA-029 live theatre and PLA-028 museum.

**Ground floor**
- Foyer/ticket zone approx. 85 m²; entry opens into a clear lobby with visible directions to both screening rooms.
- Main auditorium approx. 190 m², 90–120 seats, stepped/raked floor and accessible seating/companion positions.
- Small personal theatre approx. 48 m², 12–20 seats, with independent privacy/access state.
- Public WC approx. 20 m² and circulation approx. 45 m².
- Acoustic lobby/door transitions prevent the auditorium from opening directly onto the public street.
- Exit paths are visually legible and remain clear of queues, poster stands and concession props.

**Upper/service floor**
- Projection/control approx. 18 m², staff/store approx. 25 m² and acoustic/service zones approx. 35 m².
- Projection/control room is staff-only; equipment is non-interactive unless a specific authored activity requires access.
- Upper floor is not a required public destination.

**Collision/navigation**
- NAV-PUBLIC covers foyer, auditorium aisles, accessible seating positions and public WC.
- NAV-STAFF covers projection/control and stores.
- Seats are grouped colliders with explicit sit interaction anchors; no individual seat legs should snag the character.
- Screen, projected image, sound cone and lighting are render/audio systems, not physical collision.
- Personal playback remains private to the learner's selected device/session; do not expose private media to residents or public screens.
- Interaction anchors: ticket/entry, poster/programme, concession if included in approved activity, seat groups, captions/audio controls and private-theatre entry.

---

## 6.12 Outdoor sitting, rest and scenic places — shared geometry standard

Emerald Valley is not only a list of buildings. Public and quiet outdoor spaces need deliberate seating, pause points, viewpoints, shade/wind protection, camera framing, route continuity and accessibility. These are authored as part of their parent PLA place, not as random benches scattered across the map.

### Shared seating and rest geometry
- A seating bay should sit outside the required route's clear width and outside door/bridge/vehicle turning clearances.
- Provide at least one companion/wheelchair-adjacent position in each major public seating cluster; do not isolate it behind furniture.
- A 1.8 m turning/approach zone should be maintained at principal accessible seating nodes where site geometry permits.
- Bench seat target: approx. 0.45 m high; backrest and armrests vary by setting; use robust low-poly collision proxy with the visible bench.
- Seat interaction trigger is placed at the approach side, not inside the bench collider.
- Seating should face a meaningful view or social activity, not arbitrarily face a wall.
- Add optional standing lean rails only where safe and never as a substitute for a seat.
- Weather response is place-specific: shade in sunny greens, wind shelter at exposed overlooks, rain cover at transit/rest shelters, salt/weather-resistant materials at coast.
- Avoid repetitive identical bench assets. Use a coherent family of benches, low walls, picnic tables and sheltered seats with distinct place character.

### Place-specific outdoor plans

| Place | Outdoor geometry and seating intent | Collision/navigation requirements |
|---|---|---|
| PLA-001 Village Green | Several seating bays around the square perimeter, fountain-facing and social-facing; event seating remains modular | Benches/planters block only their own footprint; preserve four crossing spines and event bypass |
| PLA-007 Old Lane Courtyard | Small doorstep seats, shared table and one shaded edge bench | Private thresholds remain private; courtyard path stays clear |
| PLA-009 Brookside Local Green | Family/play edge, quiet stream-facing benches and a picnic table zone | Keep play area away from stream edge; visible low bank boundary |
| PLA-019 Shared Residential Green | Neighbourhood bench clusters, one small play lawn and shaded communal table | Preserve through-route and sightlines; no public shortcut through private gardens |
| PLA-024 Community Orchard | A few rest seats at orchard edge and one harvest/picnic table | Tree pits and planting beds are NAV-EXCLUDE; keep maintenance access |
| PLA-026 Garden Sanctuary | Quiet individual benches, paired contemplative seat and shaded garden pavilion/covered seat | Low-intensity movement; planting beds block movement visibly; protect quiet areas |
| PLA-032 Riverwalk Main Landing | Broad river-facing promenade seating, steps/terrace only as optional edge access, accessible level landing and covered rest point | Strong COL-BOUNDARY at water edge; no seating blocks riverwalk clear width |
| PLA-034 Riverside Activity Lawn | Perimeter benches, picnic tables and optional group gathering seating; keep centre open for games/events | Temporary activity equipment updates collision; maintain accessible loop and safe river setback |
| PLA-039 Harbour Public Quay | Sea/boat-facing benches, low wall seating and sheltered pause points | Continuous quay-edge boundary; public seating outside cargo/service envelope |
| PLA-043 Estuary Public Viewpoint | Small viewing deck, two or more benches and interpretation point facing the tidal bend | Guarded edge/boardwalk collision; avoid wetland trampling shortcuts |
| PLA-045 Beach Arrival Point | Orientation/seating node, shaded waiting, rinse/footwash provision only if approved, safety/route board | Keep emergency/service access and beach route unobstructed |
| PLA-046 Main Public Beach | Dune-backed seating pockets, family picnic areas, accessible beach approach and optional firm-surface viewing/rest deck | Dunes/vegetation are NAV-EXCLUDE; mark safe water entry and tide boundary; no mandatory water crossing |
| PLA-047 Quiet Shoreline | Sparse paired benches or natural sit-stones at robust ground, facing sea; preserve quietness | Protect fragile shore habitat; no dense paved promenade |
| PLA-048 Coastal Nature Area | Small observation hides/decks and discreet rest points only at durable habitat edges | Boardwalk is COL-WALK; habitat is NAV-EXCLUDE; no free wandering through sensitive nesting zones |
| PLA-049 Headland Viewpoint | Trail-facing stone terrace, robust bench and framed coastline view | Continuous guardrail/boundary collider at exposed edge; trail remains clear |
| PLA-050 Coastal Rest/Shelter | Open-sided 16 × 12 m shelter, built-in stone/timber seating and wind screen | Shelter floor COL-WALK; columns/seat edges COL-SOLID; route clear through shelter |
| PLA-054 Highridge Valley Overlook | 52 × 34 m scenic terrace, curved bench, group seating and small wind shelter; inward-facing panorama across village/river/gardens | Safe edge boundary, wind-aware closures, no seating in trail approach |
| PLA-055 Ocean Crown Overlook | 52 × 34 m ocean-facing terrace, curved bench, low wind shelter and optional paired seats | Exposed-edge COL-BOUNDARY; close during unsafe weather; preserve coastal trail bypass |

### Outdoor atmosphere and animation anchors
Each major outdoor place receives semantic anchors for:
- ambient sound zone (birds, stream, river, wind, surf, village activity);
- day/night lighting groups;
- weather shelter and rain response;
- seasonal plant state;
- resident social-gathering points;
- optional learner pause/photo/camera framing points;
- event layout variants where relevant.

These are interaction/audio/lighting anchors, not collision objects. Ambient effects never block required movement.

**Important:** PLA-001, 007, 009, 019, 024, 026, 032, 034, 039, 043, 045–050, 054 and 055 are outdoor/public/natural places with designed seating or rest where appropriate. They do not need artificial indoor rooms merely to count as complete places.


---

## 6.13 PLA-003 — Market Court and Market Street

**World anchor:** (1,130 m E, 920 m S). **Court envelope:** 55 × 35 m. **Stall canopy height:** approx. 3.5 m. **Stall module:** 3 × 3 m.

**Spatial arrangement**
- Treat the court as a public outdoor room opening into a short market street, not as a roofed shopping hall.
- Establish a 4 m minimum continuous public movement spine through the court, with a secondary 2.4 m circulation loop around the active stall groups.
- Arrange 8–12 modular stalls in two loose banks. Keep a clear visual and physical opening between the banks so the market does not become a narrow maze.
- Each 3 × 3 m stall module contains a counter/display edge, rear vendor work strip and optional canopy supports. Keep crates, baskets, signs and produce inside the stall envelope.
- Reserve one 3 × 6 m delivery/set-up edge at the service side. Delivery access is time/state controlled and never crosses the busiest public seating or learning interaction area.
- Provide a small public pause zone with movable tables or low seating outside the main movement spine. Do not turn the market into a food court; that belongs to PLA-053.
- Stall positions are modular but snap to authored sockets. Seasonal layouts may change the merchandise and canopy dressing, not the public route topology.

**Collision, navigation and interaction**
- COL-WALK: court paving, market street and designated stall approach pads.
- COL-SOLID: stall counter bases, canopy posts and fixed planters. Fabric canopies are render-only unless a low-cost broad collision is specifically needed.
- COL-TRIGGER: vendor conversation, purchase/display, notice/event and stall-open/close anchors.
- NAV-PUBLIC: all customer circulation; NAV-STAFF: rear vendor strips and delivery edge.
- Crowd and queue positions are authored outside the 4 m spine. A queue must shorten or move to a designated holding strip rather than block the route.
- Temporary stall props may not spawn inside route-clearance polygons.

## 6.14 PLA-005 — General Shop

**World anchor:** (1,110 m E, 1,090 m S). **Site:** 24 × 20 m. **Building:** 14 × 11 m. **Height:** approx. 8 m, two floors.

**Ground floor plan**
- Public retail floor approx. 58 m², with a readable entrance-to-checkout loop and 1.5 m preferred aisle clearance.
- Checkout/counter approx. 8 m², placed near but not directly across the entrance.
- Stock room approx. 18 m² behind the sales floor; staff door connects to the side/rear delivery edge.
- Staff/WC provision approx. 8 m² and circulation/service allowance approx. 12 m².
- Front display window and striped awning are real façade openings/details; do not place opaque collision across the display glazing.
- Shelves use shallow wall-mounted or low island arrangements. Keep the central route and turning node open.
- Optional owner residence/store above is a separate private level of approx. 45–55 m²; it is not required for the first public interaction.

**Collision and interaction**
- COL-WALK: sales floor, entry landing and authorized upper residential floor.
- COL-SOLID: shell, partitions, checkout body, shelf footprints and closed staff door.
- COL-TRIGGER: entry, checkout, selected display/shelf groups, notice/window display and residential stair access.
- NAV-PUBLIC: retail floor only. NAV-STAFF: stock and staff/WC. NAV-PRIVATE-HOME: upper residence.
- Shelf collision follows the actual base footprint, not every product. Individual products are interaction targets, not physical obstacles.
- Keep the queue/checkout trigger clear of the entrance swing.

## 6.15 PLA-006 — Community Room and Notice Point

**World anchor:** (1,220 m E, 1,030 m S). **Site:** 30 × 24 m. **Building:** 20 × 14 m. **Height:** approx. 7 m, one or two floors.

**Ground-floor arrangement**
- Covered porch and public notice frontage face the village approach; maintain a 3 m clear entrance landing.
- Foyer/notice area approx. 24 m² with notice boards, community calendar and a clear sightline to the hall.
- Flexible multipurpose hall approx. 90 m²; use a furniture state system for open gathering, class/workshop, small performance and meeting layouts.
- Kitchenette approx. 16 m², adjacent to the hall but closable from the public room.
- Storage approx. 12 m² opens to the hall for event furniture without opening onto the public route.
- Accessible WC pair approx. 12 m² and circulation allowance approx. 20 m².
- Optional upper quiet/meeting room approx. 35–45 m² only if the final 1–2-floor shell and access arrangement support it. Do not add a full second civic programme by default.

**Collision and interaction**
- COL-WALK: porch, foyer, hall and public WC route.
- COL-SOLID: shell, partitions, fixed kitchenette and stored furniture in its parked state.
- COL-TRIGGER: notice board, calendar, hall activity zones, kitchenette access and event setup points.
- NAV-PUBLIC: foyer/hall/WC; NAV-STAFF: kitchenette/store; optional upper room has its own access state.
- Furniture layouts are state variants. Validate every layout against the same 1.8 m principal route and exit paths.
- Event props must not block doors, notice boards or the public route.

## 6.16 PLA-010, PLA-012, PLA-017, PLA-018 and PLA-023 — Residential fabric construction set

These are neighbourhood clusters, not single giant buildings. Their canonical cluster envelopes and house counts remain those in the dimensioned world specification. Construct them from a controlled family of individually addressable house modules rather than repeating one house mesh.

**House module families**
- Attached/paired village house: typical 8–10 m frontage × 7–10 m depth; party-wall option; 1–2 floors.
- Narrow shop-home: typical 8–12 m × 7–10 m; public ground-floor frontage and private upper floor.
- Small detached/courtyard house: typical 9–12 m × 9–11 m; compact yard, porch and garden threshold.
- Highland stepped house: same room module family, but foundation/plinth and retaining terrace adapt to contour; never tilt the house shell to match a slope.
- Worker/craft home: robust service entrance, modest yard and optional small store/work bay.

**Reusable two-floor home plan**
- Ground floor: entry/coat zone, living/dining approx. 18–24 m², kitchen approx. 8–11 m², WC approx. 3–4 m², stair and circulation approx. 7–10 m².
- Upper floor: one or two bedrooms approx. 10–14 m² each, bathroom approx. 4–5 m², landing/storage approx. 4–6 m².
- Total internal area varies by module; keep the external envelope within the canonical typical footprints and 9 m height limit where specified.
- Each home gets an identifiable front threshold, window rhythm, roof profile, small private outdoor area and service access. Do not make every home a bungalow or duplicate façade.
- Private yards have visible boundaries: low walls, hedges, gates or planting. They are not invisible navigation exclusions.

**Cluster-specific rules**
- PLA-010: 5–7 mixed shop-home buildings in the 85 × 65 m cluster; keep a compact shared lane junction, one small service/delivery edge and a clear stream-side setback.
- PLA-012: 8–12 contour-following homes in 125 × 90 m; use stepped retaining pads, contour lanes and the accessible lower route. No house foundation floats over a slope.
- PLA-017: 10–14 older mixed homes in 145 × 100 m; attached pairs and small detached homes form a gently bending lane with front steps, hedges and occasional shared courts.
- PLA-018: 10–16 homes in 155 × 110 m; courtyard pairs and worker homes form a looser grain, with shared paths and small garden sheds.
- PLA-023: 8–12 varied homes inside the 190 × 125 m garden/orchard neighbourhood; preserve the 4.5 m lane, garden gates and productive planted gaps.

**Collision and navigation**
- Each building shell, private yard, shared lane and service path has separate geometry.
- COL-SOLID: walls, foundations, retaining walls, closed gates and fixed large furniture.
- COL-WALK: public/shared lanes, authorized home floors and private paths only when access is granted.
- COL-BOUNDARY: retaining edges and any unsafe slope/drop.
- NAV-PUBLIC: shared lanes; NAV-RESIDENTIAL: semi-private shared courts; NAV-PRIVATE-HOME: interiors and private yards.
- NPCs do not enter a home merely because its door is physically reachable. Door access checks resident identity, invitation, schedule and story state.
- All house variants retain a consistent 1.0 m minimum authored door opening target and an accessible ground-floor interaction alternative where the activity requires it.

## 6.17 PLA-020, PLA-021 and PLA-022 — Learner plot pockets

**Canonical plot counts and envelopes:** Pocket A 105 × 75 m / six plots approx. 18 × 22 m; Pocket B 120 × 85 m / seven plots approx. 18 × 24 m; Pocket C 110 × 80 m / six plots approx. 18 × 22 m. Maximum home height 9 m / two floors.

- Each plot is a distinct parcel with a stable plot ID, buildable polygon, setback band, entry edge, utility/service point and shared-lane connection.
- The configurable learner home must fit inside its plot's buildable polygon; the parcel envelope is not itself the building footprint.
- Preserve a minimum 1.5 m clear shared pedestrian path and a 1.8 m turning/interaction node at shared junctions where the site allows.
- Pocket B may use gentle stepped pads following terrain; each pad needs a retaining edge and a step-free route alternative.
- Pocket C must face residential/shared lanes and remain outside the river flood edge; no learner plot may be oriented toward a service road as its primary frontage.
- Shared green strips and planting are communal, not privately buildable by default.
- Build/upgrade preview uses a ghost mesh and footprint collision test. Reject placements that intersect route clearance, neighbouring plots, tree protection, drainage, retaining walls or utility/service access.
- Confirm placement only after the footprint, height, door approach, access route and neighbour clearance pass.
- A learner may change façade, roof, materials, garden and approved extensions without changing the canonical plot boundary or blocking shared access.

**Collision/navigation:** COL-WALK for shared paths and authorized home floors; COL-SOLID for home shells and retaining structures; COL-BOUNDARY for plot edges where a real drop exists; NAV-PUBLIC for shared lanes and NAV-PRIVATE-HOME for the learner's own interior. Plot boundaries are not automatically full-height walls.

## 6.18 PLA-025 — Nursery and Greenhouse Cluster

**World anchor:** (1,610 m E, 590 m S). **Site:** 95 × 70 m. **Primary greenhouse:** 42 × 18 m. **Secondary greenhouse:** 24 × 12 m. **Height:** approx. 5.5 m.

- Primary greenhouse: central 1.8 m walk aisle, parallel planting benches, irrigation/service strip and clear turning pads at both ends.
- Secondary greenhouse: propagation/seasonal plant area with a separate climate/lighting state; retain the same accessible aisle principle.
- Potting/work room approx. 45 m², seed/store approx. 22 m² and staff nook approx. 12 m², placed in a compact shed/service wing within the site.
- Rainwater tanks, compost/soil bays and deliveries sit in a screened service yard; they do not occupy the public approach.
- Shading, condensation, rain streaks and seasonal plant states are visual/environment systems. They must not change walkable collision unexpectedly.
- Use real frame/door openings in the greenhouse shell. Glass is physically solid only where the learner could collide with it; use simple broad colliders, not per-pane collision.
- COL-WALK: greenhouse aisles, potting room and designated visitor route. COL-SOLID: frame posts, benches, tanks and closed doors. NAV-STAFF: soil/chemical/service storage and work-only areas.
- Interaction anchors: plant trays, seed table, potting bench, irrigation demonstration, seasonal display and staff conversation point.

## 6.19 PLA-028 — Museum and Local Archive

**World anchor:** (1,610 m E, 850 m S). **Site:** 46 × 34 m. **Building:** 26 × 20 m. **Height:** approx. 9 m, two floors.

**Public ground floor**
- Foyer approx. 42 m² with reception/wayfinding and a clear orientation point.
- Main gallery approx. 120 m² arranged as a readable loop; exhibit islands remain outside the accessible circulation line.
- Rotating gallery approx. 65 m² with modular plinth and wall-display sockets.
- Public WC approx. 10 m² and circulation allowance approx. 30 m².
- Provide a direct public exit path that does not pass through staff or archive rooms.

**Restricted upper/back-of-house**
- Archive approx. 45 m², conservation/store approx. 30 m² and staff office approx. 22 m².
- Archive access is role- and story-controlled; no public navmesh is baked through it.
- Staff/service entry and delivery route are separate from the visitor entrance.

**Collision and interaction**
- COL-WALK: foyer and gallery loop.
- COL-SOLID: shell, exhibit plinths, display cases and closed archive doors.
- COL-TRIGGER: exhibit inspection, audio/listening point, timeline/map, rotating display and visitor orientation.
- NAV-PUBLIC: foyer and galleries; NAV-STAFF: archive/conservation/office.
- Display cases use broad low-cost colliders and camera-safe transparent surfaces. The exhibit content is an interaction target, not a mesh collision maze.
- Each exhibit anchor supports readable text/audio alternatives and reduced-motion presentation.

## 6.20 PLA-030 — Art, Music and Creative Studio

**World anchor:** (1,400 m E, 1,070 m S). **Site:** 38 × 30 m. **Building:** 24 × 18 m. **Height:** approx. 8 m, two floors.

- Main creative studio approx. 95 m² with washable work surface zones, storage wall and a clear central activity area.
- Music/rehearsal room approx. 45 m², acoustically separated from the main studio and quiet room.
- Wash/store approx. 18 m², WC approx. 8 m² and circulation approx. 22 m².
- Upper level: quiet edit/listen room approx. 35 m², material store approx. 20 m² and staff nook approx. 15 m².
- North/east glazing provides soft daylight; use controllable blinds for bright sun and projection/audio activities.
- Outdoor work court sits inside the site envelope; messy work props and drying racks remain inside its defined zone.
- COL-WALK: public studio, authorized rehearsal and upper quiet room; COL-SOLID: work benches, storage, instruments on stands and shell; COL-TRIGGER: art stations, instrument try-out points, listening/edit controls and work display.
- NAV-PUBLIC covers visitor/learner activity areas; NAV-STAFF covers material storage and staff-only areas. Noisy music state must not force all NPCs into the room.
- Instrument collision uses the instrument's broad body envelope; strings, cables and small decorative parts are not individual blockers.

## 6.21 PLA-031 — Makers' Workshop and Repair Place

**World anchor:** (1,510 m E, 1,150 m S). **Site:** 45 × 36 m. **Building:** 30 × 22 m. **Height:** approx. 8 m, one or two floors.

- Main safe work floor approx. 190 m² with a central clear demonstration zone.
- Hand-tool zone approx. 55 m²; material store approx. 35 m²; finished-work display approx. 25 m².
- WC approx. 8 m² and circulation/safety clearance approx. 45 m².
- Optional staff/plan room approx. 35 m² and small teaching/demo room approx. 45 m² on a separated upper or rear zone.
- Covered loading edge connects to the restricted service yard, not the public entrance.
- Powered-tool zone is physically separated from public demonstration. Use locked guards/visual barriers and a controlled access trigger; do not simulate unsafe tool operation as an open learner interaction.
- COL-WALK: public demo route and designated teaching zone; COL-SOLID: benches, guarded machines, material racks and shell; COL-BOUNDARY: machine safety perimeter; COL-TRIGGER: demonstration point, repair intake, tool display and completed-work display.
- NAV-PUBLIC and NAV-STAFF are separate. Powered-tool and loading areas remain staff-controlled.
- Tool props are simplified interaction assets; loose screws, cables and small parts do not create physical collision.

## 6.22 PLA-008 and PLA-033 — Brookside and Riverwalk Bridges

**PLA-008:** 24 m span × 4.5 m deck; site envelope 36 × 22 m; deck approx. 1.2 m above normal Brookside water.  
**PLA-033:** 42 m span × 5 m deck; site envelope 48 × 18 m; low arch with clearance governed by the river profile.

- Each bridge is one continuous walkable deck surface with separately modelled visible planks/stone joints. Do not create collision gaps at deck seams.
- Provide a continuous 1.8 m clear pedestrian route where the deck width and rail geometry allow; the full deck remains 4.5 m or 5 m respectively, not a widened path hidden by props.
- Bridge approaches transition into landing pads and route splines without a lip. PLA-008 landing pads target 6 × 8 m at each bank where the site permits.
- Rails/parapets have continuous COL-BOUNDARY geometry; visible openings are not walk-through gaps unless explicitly designed as a controlled access point.
- Bridge piers/abutments use COL-SOLID; water below uses COL-WATER. No pedestrian navmesh crosses the water outside the deck.
- Add bridge vibration, sound and subtle material response as animation/audio only; no physics simulation is required for ordinary foot traffic.
- NPC crowd capacity is capped to avoid crowd agents blocking the deck. Opposing pedestrian flows use yielding points at approaches rather than stopping in the narrowest span.
- Bridge closure state may be triggered by severe weather; a safe alternative route must be identified before a required destination is made inaccessible.

## 6.23 PLA-035 and PLA-036 — Station Forecourt and Railway Station

**Forecourt PLA-035:** 75 × 48 m. **Station site PLA-036:** 100 × 55 m. **Main building:** 40 × 16 m. **Building height:** approx. 12 m, two floors.

**PLA-035 forecourt**
- Create a clear arrival square with a direct, unobstructed sightline to the station entrance and public information board.
- Separate the pedestrian arrival zone from taxi/drop-off and service movement with visible paving/material changes, kerbs and crossing points.
- Shelter, seating and planted edges sit outside the main accessible path; retain a continuous 3 m clear arrival route and 1.8 m turning areas at the information and seating nodes.
- Bus transfer is directed to PLA-037; do not let the forecourt become an unmarked bus bay.

**PLA-036 station building and platform**
- Concourse/ticketing approx. 110 m²; waiting hall approx. 95 m²; public WC approx. 18 m²; staff/security approx. 18 m²; circulation approx. 55 m².
- Upper/operations level: crew/operations room approx. 55 m² and station store approx. 25 m².
- Concourse aligns with forecourt and platform access. Provide a visible route board, ticket/help point and waiting zones.
- Platform edge is a protected boundary, never a walkable route. The rail corridor is a separate operational volume.
- Step-free boarding is a design requirement; exact platform/vehicle interface remains a runtime/transport-system validation task.
- COL-WALK: concourse, waiting, public WC and designated platform pedestrian zone. COL-BOUNDARY: platform edge and track-side fence. COL-VEHICLE: rail vehicle/track operational zone.
- NAV-PUBLIC covers public station spaces; NAV-RAIL-SERVICE covers staff/operations only.
- Interaction anchors: timetable/route board, ticket/help counter, waiting seats, platform information and boarding gate. NPCs must not cross the track or enter the rail service zone.

## 6.24 PLA-037 and PLA-038 — Bus Interchange and Transport Service Yard

**PLA-037 site:** 95 × 70 m; 3–4 bus berths; passenger shelter 18 × 6 m; optional waiting/kiosk room 8 × 6 m; public WC module 6 × 5 m.  
**PLA-038 site:** 80 × 65 m; maintenance shed 24 × 14 m; store 10 × 8 m; staff room 8 × 6 m; shed height approx. 7 m.

**Bus interchange**
- Use a compact bus-bay arrangement with 3–4 berths and a one-way low-speed turning loop. No highway-scale interchange.
- Passenger island has a continuous 2.4 m target clear zone, boarding positions and weather shelter; marked crossings connect it to the forecourt/public path.
- Keep bus swept paths separate from pedestrian waiting and crossing polygons. Vehicle movement is scheduled and slow.
- The 8 × 6 m waiting/kiosk room and 6 × 5 m WC module are optional enclosed elements only if needed; do not expand them beyond the site programme.
- COL-VEHICLE defines bus lanes and swept paths; COL-BOUNDARY protects pedestrian islands; COL-WALK covers platforms and crossings.

**Transport service yard**
- Enclose staff-only maintenance and storage behind a visible screened perimeter with a controlled vehicle gate.
- Vehicle circulation, parking and reversing space are authored separately from pedestrian staff access.
- Public bypass remains outside the yard; no route or NPC schedule may use it as a shortcut.
- NAV-STAFF and vehicle navigation are separate; COL-VEHICLE controls yard movement and COL-ONEWAY controls access gates.
- Interaction anchors are limited to approved public-facing information and service reception; maintenance machinery is not a learner play area.

## 6.25 PLA-040, PLA-041 and PLA-042 — Passenger Terminal, Working Docks and Harbour Workshop

**PLA-040 terminal:** site 65 × 48 m; building 34 × 24 m; approx. 12 m / two floors.  
**PLA-041 cargo zone:** restricted site 180 × 120 m; cargo sheds 28 × 16 m and 22 × 12 m; operations cabin 8 × 6 m; cranes/sheds up to approx. 14 m.  
**PLA-042 workshop:** restricted site 55 × 42 m; building 28 × 18 m; approx. 7 m / one floor.

**Passenger terminal PLA-040**
- Ticket/check-in approx. 65 m²; waiting hall approx. 155 m²; public WC approx. 20 m²; controlled boarding lounge approx. 70 m²; baggage/service approx. 35 m²; circulation approx. 45 m².
- Staff/operations approx. 35 m² and passenger support room approx. 25 m².
- Waiting hall has a direct sightline to the controlled boarding gate. Queue rails and seating do not block the accessible route.
- Gangway connection is a separate authored connector with boarding state, vessel compatibility and weather closure. Never use an unbounded walkable plank over water.
- Passenger baggage and service flows remain behind staff-controlled doors; cargo does not pass through the passenger hall.
- COL-WALK: public terminal, waiting and authorized boarding connector. COL-BOUNDARY: quay edge and gangway sides. COL-ONEWAY: controlled boarding gate. NAV-PUBLIC and NAV-STAFF remain separate.

**Working docks PLA-041**
- Keep the 180 × 120 m site as a restricted operational zone with fenced boundary, two cargo sheds and an operations cabin.
- Remaining apron is divided into marked cargo staging, vehicle movement, crane operating envelope and emergency clearance; no pedestrian public path crosses it.
- Cranes are visual/animated machinery with simplified swept-volume safety exclusion; do not simulate uncontrolled heavy machinery physics.
- Public viewing occurs from PLA-039 Harbour Public Quay, not from inside the cargo zone.
- NAV-HARBOUR-STAFF and vehicle navigation only; COL-VEHICLE and COL-ONEWAY control gates and service lanes.

**Harbour workshop PLA-042**
- Main repair bay approx. 150 m²; tool store approx. 35 m²; marine parts store approx. 35 m²; staff/WC approx. 18 m²; circulation approx. 25 m²; optional office approx. 20 m².
- Large service doors open only to the restricted work yard. No public door opens directly from the quay.
- Repair bay uses broad workbench/machine colliders; small tools remain interaction props.
- NAV-HARBOUR-STAFF only. Interaction is limited to authored story/maintenance conversations or supervised demonstrations.

## 6.26 Detailed-plan coverage and remaining drawing work

The following places now have first-pass place-specific construction plans in this document: PLA-001, 002, 003, 004, 005, 006, 008, 010, 012, 013, 014, 015, 017, 018, 020, 021, 022, 023, 025, 027, 028, 029, 030, 031, 033, 035, 036, 037, 038, 040, 041, 042, 051, 052, 053 and 056, plus the shared outdoor rest-space network.

This is not a claim that every place is a fully drawn, modelled or tested asset. Remaining place-specific construction detail includes, at minimum, PLA-007, 009, 011, 016, 019, 024, 026, 032, 034, 039, 043–050 and 054–055, plus final opening schedules, furniture coordinates, elevations, terrain joins, utility routing and collision/nav exports for all places. Several of those are intentionally open-air places and need landscape/edge/route drawings rather than indoor floor plans.

**Production truth:** room areas and layouts above are first-pass spatial allocations constrained by the canonical footprints and programmes. They are not code-compliant architectural drawings, surveyed site plans, exported meshes, collision files, a selected engine implementation or Android validation.


---

## 7. Remaining outdoor-place construction drawings — site geometry, levels and navigation

### 7.1 Local drawing convention for outdoor sites

The following are first-pass buildable scene instructions for the remaining outdoor places. They retain every canonical anchor and site envelope from the Dimensioned World Layout specification. They do not silently change the world atlas.

- For each rectangular site envelope, define a local site origin at its south-west corner; local X increases east, local Y increases north, and local Z is height above the authored local ground datum. Curved shorelines, paths and stream edges use splines constrained to the same local frame.
- A place's public approach anchor is not assumed to be the geometric centre of its site. Preserve the documented offsets, especially PLA-043.
- Build terrain as a continuous surface extending beyond each place boundary; do not create a flat isolated tile with a visible seam at the site edge.
- Use a ground surface, visible surface dressing and collision surface as separate logical layers. Decorative pebbles, leaves, grass cards, water ripples and small roots must not become individual collision obstacles.
- Every path has a walkable centreline spline, authored clear width, crossfall, longitudinal grade and junction tie-in. The spline is the navigation authority; decorative path edges are not.
- The 1.8 m accessible clear path is the default target on principal public routes. Where the canonical place specifically sets a narrower path (for example PLA-011's 2.5 m corridor path), preserve that width and do not let props reduce it.
- For outdoor places, room plans are not applicable. Their completeness is judged by terrain form, surface transitions, path/edge geometry, access, seating, environmental anchors and collision/navigation behaviour.

### 7.2 PLA-007 — Old Lane Courtyard

**Envelope:** 34 × 28 m. **Character:** enclosed-but-public shared court embedded between older homes.

- Shape the court as an irregular four-sided space, not a perfect rectangle. Use a 2.0–2.8 m principal stone-paved route entering from the public lane and continuing to the opposite shared passage.
- Keep the centre open for resident encounters. Place the shared well/planter off-centre as a low visual anchor; target 2.5–3.5 m diameter and 0.45–0.65 m height. Water in the well is decorative and not a traversable surface.
- Use varied paving bands and shallow drainage channels that cross the paving flush; no raised channel lip may catch the learner capsule.
- Plant climbing greenery on selected house walls and trellises. Planting beds are bounded by visible low stone/metal edges; vegetation does not protrude into the clear route.
- Place one shared table and 2–3 small seat groups along the edges. Maintain 1.8 m approach/turning space at the main seat group.
- Home doors that face the courtyard remain private thresholds; the public court does not grant automatic entry.
- Collision: COL-WALK on paved court and passage; COL-SOLID on walls, well body, fixed planter and furniture; COL-TRIGGER at well, shared table, resident gathering and notice point. NAV-PUBLIC covers the court; private door interiors are separate NAV-PRIVATE zones.
- Night lighting uses wall lamps and warm threshold pools, avoiding a uniformly bright plaza effect.

### 7.3 PLA-009 — Brookside Local Green

**Envelope:** 48 × 38 m. **Character:** intimate neighbourhood green with stream awareness.

- Use a gently crowned central lawn with a shallow 1–2% crossfall toward planted edges; avoid a perfectly level green slab.
- Keep one compact open play lawn, approx. 20 × 14 m, clear of the stream-side edge. No permanent stadium/playground structure.
- Put a small play feature such as a low timber balance log or stepping-stump group within a defined 8 × 6 m play pocket, separated from the water-facing seating.
- A low stone/earth seating edge frames one side; provide two benches facing the play lawn and one quiet bench oriented toward Brookside.
- Trees sit in protected root/planting islands. The visible root flare and tree pit are excluded from navigation; branches are render-only unless they are low enough to collide with the character/camera.
- Keep the public path continuous at 2.0–2.5 m clear and connect it to the PLA-011 stream path without a hard corner.
- Collision: COL-WALK lawn and paths; COL-SOLID benches, low walls and play props; COL-BOUNDARY at any bank hazard; COL-WATER on stream. NAV-PUBLIC includes lawn and paths; play props have interaction anchors but do not create a maze.
- Ambient anchors: running water, birds, resident conversation, play sounds and a lower-intensity night state.

### 7.4 PLA-011 — Brookside Stream Path

**Corridor:** 260 × 20 m. **Path clear width:** 2.5 m. **Watercourse:** Brookside stream 8–14 m wide, 0.8–1.8 m deep.

- The stream spline follows gentle alternating bends through the corridor; avoid a ruler-straight channel. Bank cross-sections vary between shallow gravel shelves, planted slopes and occasional low stone retaining sections.
- Maintain a continuous 2.5 m path on the safer bank wherever possible. Where the route changes banks, use PLA-008 bridge or a separately approved crossing; never imply a walkable shallow-water shortcut.
- Path longitudinal grade target ≤5% in the ordinary route; use contour-following bends rather than abrupt ramps. Crossfall target 1–2% toward planted drainage.
- Keep a visible vegetation setback between path and water edge. Reeds, rushes and low shrubs form broken clusters, not a continuous opaque wall that hides the water.
- Add two or three small widened pause bays (approx. 4 × 3 m each) outside the 2.5 m through-route, with a single seat or standing view point.
- Where the bank is steep or the learner could fall into deep water, use a visible low guard/stone edge with continuous boundary collision. Natural shallow banks use COL-BOUNDARY only where a drop is actually hazardous.
- Collision: COL-WALK path and pause bays; COL-SOLID retaining stones/large roots; COL-WATER stream; COL-BOUNDARY hazardous banks; COL-TRIGGER stream observation and nature-learning points. NAV-PUBLIC follows the path spline only; water and reed habitat are excluded.
- Stream audio varies with distance and bend; seasonal water level affects visual shoreline dressing but does not silently move the walkable path.

### 7.5 PLA-016 — Cassidy's Garden and Private Approach

**Envelope:** 72 × 55 m. **Character:** private, quiet garden transition to Cassidy's home.

- The 2 m approach path begins at the private boundary and curves toward the home threshold; it must not form a public shortcut through the enclave.
- Build the approach as a compacted gravel/stone path with flush edge restraint, gentle grade and a wider 3 × 3 m arrival pad before the door.
- Arrange layered planting in three bands: lower flowering/perennial edge, mid-height shrubs for privacy, and selected small trees framing the house. Maintain clear sightlines to the entrance and avoid hiding interactive door/character positions.
- A small garden sitting place (approx. 4 × 3 m) sits off the approach, with two seats and a low table or stone ledge. It should feel personal rather than a public park.
- Add one small water/bird feature only if it does not compete with the home's approach; no large fountain or public event anchor.
- Private gate and door access use relationship/story permissions. The visible gate has a real opening state and collision that matches animation; no invisible wall across an open gate.
- Collision: COL-WALK private path and pad; COL-SOLID boundary wall, closed gate, seats and fixed planters; COL-TRIGGER gate, garden interactions and invitation threshold. NAV-PRIVATE-CASSIDY only after permission; ordinary public navigation excludes the enclave.
- Garden lighting is warm, sparse and low-level. Environmental ambience is quiet birds, leaves and soft water, not village-square crowd audio.

### 7.6 PLA-019 — Shared Residential Green

**Envelope:** 55 × 42 m. **Character:** shared neighbourhood lawn serving surrounding homes.

- Divide the green into an open central lawn (approx. 25 × 18 m), shaded sitting edge and modest play corner (approx. 9 × 7 m). Keep the central area flexible for small resident events.
- Provide step-free path links from the surrounding shared lanes; principal internal route 1.8–2.0 m clear.
- Use low hedges and low walls to distinguish the shared green from private front gardens without creating a fenced enclosure.
- Place a communal table under shade, two benches at the social edge and one quieter seat facing the planted boundary.
- Play elements are low and informal: stepping rounds, a small balance beam or chalk/play surface. No tall climbing structure is implied.
- Keep clear sightlines between the main entry paths and the play corner; trees do not obscure supervision.
- Collision: COL-WALK lawn and paths; COL-SOLID benches, table, low walls and play objects; COL-BOUNDARY only at actual drops. NAV-PUBLIC covers the shared green; private garden thresholds remain separate.
- Resident schedule anchors support morning greetings, after-school play, evening conversations and occasional neighbourhood events.

### 7.7 PLA-024 — Community Orchard

**Envelope:** 190 × 150 m. **Tree height range:** approx. 3–7 m. **Character:** productive mixed orchard with seasonal variation.

- Organize orchard planting into irregular small groves rather than a rigid commercial grid. Use at least three tree spacing bands to create clearings and sightline variation; target 5–8 m between trunks depending on species/canopy size.
- Main accessible orchard loop target 2.0 m clear, with short 1.2–1.5 m informal meadow spurs only where they are optional and do not serve a required destination.
- Provide a central harvest/learning clearing approx. 18 × 14 m with a produce table, weighing/collection point and seasonal information board.
- Tool shed remains a small service building; its footprint and position must fit the canonical site and must not block the orchard loop. Rainwater collection tanks sit beside the shed within a contained service pad.
- Use shallow swales and permeable ground between tree rows; avoid steep ditches across the learner route. Tree pits and irrigation lines are NAV-EXCLUDE and visually marked.
- Seasonal tree states: blossom, leaf canopy, fruit, autumn colour and dormant structure. Fruit is an interaction target attached to selected branches; do not create dozens of tiny physics objects.
- Collision: COL-WALK paths and harvest clearing; COL-SOLID trunks, shed and large fixed props; COL-BOUNDARY at any drainage drop; NAV-PUBLIC on the loop and selected spurs; NAV-STAFF at shed/tank maintenance zone.
- Ambient anchors: bees/insects, birds, leaves, harvest activity and weather-dependent canopy sound.

### 7.8 PLA-026 — Garden Sanctuary

**Envelope:** 145 × 120 m. **Character:** layered quiet garden with a legible accessible loop.

- Build four linked garden rooms: entry garden, flowering garden, water garden and shaded sanctuary grove. Their transitions are framed by planting, low walls and pergolas rather than opaque gates.
- The principal loop is 1.8–2.0 m clear, with a target grade ≤5% and 1–2% crossfall. Secondary intimate paths may narrow to 1.2 m only where they are optional and terminate in a turning/rest node.
- Water basin is a shallow decorative feature with a raised/visible coping; it is not a swimming or crossing route. Provide a clear boundary collider at the water edge.
- Pergola approx. 3.5 m high; posts and any low beams use collision where character/camera contact is possible. Climbing plants are render-only.
- Seat niches are distributed as single/paired seating and one shaded group rest bay; each has a clear approach and meaningful view.
- Planting is layered by height and season. Keep flowering sightlines open at path junctions; do not use tall shrubs to hide navigation decisions.
- Collision: COL-WALK loop and rest pads; COL-SOLID pergola posts, benches, basin coping and low walls; COL-WATER basin; COL-BOUNDARY at water edge and retaining drops; COL-TRIGGER garden story, plant observation and quiet-pause anchors. NAV-PUBLIC follows the loop; planting beds excluded.
- Ambient state is deliberately calm: water, wind in leaves, distant birds. Avoid dense resident crowds and loud event triggers.

### 7.9 PLA-032 — Riverwalk Main Landing

**Public landing:** 52 × 34 m. **Adjacent river:** 18–28 m wide, 1.5–3 m deep.

- Form a broad riverside terrace with an upper promenade, lower observation/landing shelf and a gently graded connecting route. Any steps are optional scenic access, never the only way to reach the public landing.
- Main accessible approach and promenade target 2.4 m clear; connect to the wider riverwalk route without narrowing at benches or planted beds.
- Use stone paving near the public gathering edge and compacted fine gravel/permeable surface on the planted outer edge. Surface transitions are flush.
- Provide a raised/guarded water-facing edge where the drop is hazardous. The lower landing shelf is a controlled interaction area, not a route into the river.
- Place seating in bays outside the through-route; a small observation marker and optional mooring/river-study point face the water.
- River steps, if present, are separated from the accessible sloped route and have clear wet-edge warning and boundary collision.
- Collision: COL-WALK terrace, promenade and ramp; COL-SOLID benches, walls and fixed planters; COL-BOUNDARY at water/drop edges; COL-WATER river. NAV-PUBLIC covers public terrace; no navmesh enters water or mooring-only surfaces.
- Add water-level visual variants and river sound; collision remains stable across ordinary visual level changes.

### 7.10 PLA-034 — Riverside Outdoor Activity Lawn

**Envelope:** 110 × 80 m. **Character:** flexible recreation meadow, not a permanent stadium.

- Maintain a broad central grass activity field approx. 55 × 38 m with a gently crowned profile and no fixed obstacles.
- Add a small hard-surface games pad on one side, approx. 18 × 12 m, with flush edges and optional markings for simple games.
- A 2 m accessible perimeter path loops around the lawn; connect it to the riverwalk and adjacent public routes without forcing users across the active field.
- Shade trees, picnic tables and perimeter benches occupy defined bays. Keep a clear buffer between play/activity and the river edge.
- Temporary event layouts (small gathering, casual sport, festival) use authored spawn sockets and a maximum occupancy footprint; no temporary prop may intersect the loop, accessible turning nodes or river setback.
- No fixed grandstand, stadium lights or permanent fenced sports field is implied.
- Collision: COL-WALK lawn, pad and perimeter loop; COL-SOLID trees/trunks, benches, tables and temporary approved equipment; COL-BOUNDARY river hazard; COL-TRIGGER game start, event layout and gathering points. NAV-PUBLIC includes the loop and open field; event state can reserve the field without blocking bypass routes.
- Grass is a walkable surface with simplified collision; individual blades and small flowers are not colliders.

### 7.11 PLA-039 — Harbour Public Quay

**Promenade:** 150 × 28 m. **Walk clear width:** 6 m. **Quay deck:** approx. +3 m above sea datum.

- Build a continuous 6 m clear public promenade along the water-facing edge, with separate seating bays and a landward movement/service strip.
- Public quay and working docks are divided by a visible secure boundary; there is no public path through cargo gates.
- Quay edge uses a continuous boundary collider behind the visible parapet/rail or engineered edge. Mooring bollards and fenders are solid but remain outside the 6 m clear promenade.
- Provide maritime lamps, mooring views, benches and a low wall seating edge at selected points. Seating faces vessels/water but never blocks a route or emergency access.
- The public quay is not a boarding gangway. Passenger boarding occurs only at PLA-040 through the controlled terminal/gangway system.
- Add two or more widened viewing bays outside the 6 m route; optional interpretation signs describe harbour activity without implying public entry into work areas.
- Collision: COL-WALK promenade; COL-SOLID bollards, benches, lamps and fixed furniture; COL-BOUNDARY quay edge and cargo boundary; COL-WATER basin; NAV-PUBLIC promenade only. Cargo/vehicle zones use separate staff and vehicle navigation.
- Weather states may close exposed quay segments only if an alternative public route and closure barrier are authored.

### 7.12 PLA-043 — Estuary Public Viewpoint

**Terrace:** 45 × 32 m. **Anchor offset:** terrace centre approx. 20 m west and 50 m south of the canonical approach anchor. **Estuary width:** 45–90 m.

- Preserve the documented offset: do not place the terrace directly on top of the station/service approach anchor.
- Form a raised planted bank terrace with a broad public approach, one main viewing deck and a secondary quiet bench edge.
- The deck should frame the widening tidal bend and reed/mud banks; keep the foreground planting low enough for seated and standing views.
- Add one interpretive marker for freshwater-to-estuary transition and a small map/observation point. Avoid excessive signage.
- A 2 m clear public path connects the terrace to the coastal/estuary route; the final approach widens to a 3 × 3 m viewing pad.
- Use a continuous guard/boundary where the bank drops. Wetland and mudflat remain excluded from navigation.
- Collision: COL-WALK terrace/path; COL-SOLID benches, sign plinths and rail posts; COL-BOUNDARY deck/bank edge; COL-WATER estuary; NAV-PUBLIC on path/deck only. Wetland uses NAV-EXCLUDE.
- Ambient sound shifts between river, tidal birds and wind; tidal visual states do not change the walkable deck geometry.

### 7.13 PLA-044 — Coastal Approach Trailhead

**Arrival zone:** 36 × 28 m. **Shelter/sign structure:** approx. 3 m high.

- Create a legible trail threshold between inland route and coastal landscape, with a 2.4 m clear approach and a 3 × 4 m orientation pad.
- Map board faces the incoming route; bike stands, water point and low shelter sit to the sides rather than in the route.
- Use coastal-tolerant planting and low stone edging to communicate the transition without a hard fence across the trail.
- Trail difficulty, distance and weather closure states are shown at the map board. A lower-grade alternative is indicated where the trail network supports it.
- Keep emergency/maintenance access unobstructed and physically distinct from the pedestrian route.
- Collision: COL-WALK path and pad; COL-SOLID shelter posts, bike stands, sign base and water point; COL-TRIGGER map, route selection and weather notice. NAV-PUBLIC on trail network; service access uses separate vehicle navigation.

### 7.14 PLA-045 — Beach Arrival and Orientation Point

**Arrival plaza:** 50 × 38 m. **Shelter:** approx. 4 m high.

- Form a sheltered arrival plaza at the back of the beach, with a clear view corridor to the sand and sea.
- Main accessible approach is 2.4 m clear and continues as a firm-surface mat/boardwalk route across the soft-sand transition toward the beach.
- Place safety/wayfinding board, shaded waiting shelter and seating along the landward side; rinse/footwash point is optional and must be drained without crossing the path.
- The arrival plaza has a 3 × 3 m orientation pad for group gathering and camera framing. Keep it outside emergency/service access.
- Dune vegetation is protected and is not a walkable shortcut. Boardwalk or firm-surface route provides the designated access through any dune buffer.
- Collision: COL-WALK plaza and accessible mat/boardwalk; COL-SOLID shelter posts, seats and rinse fixtures; COL-BOUNDARY at dune protection edges where necessary; COL-TRIGGER safety board, beach orientation and water-safety information. NAV-PUBLIC follows the designated beach access only.

### 7.15 PLA-046 — Main Public Beach

**Envelope:** 280 × 170 m. **Shoreline arc:** approx. 240 m. **Usable width:** 55–75 m. **Ground elevation:** sea level to approx. +5 m.

- Shape the shoreline as a broad sheltered arc, not a straight strip. Use a smooth sand profile with a dry upper beach, active middle foreshore and wet shoreline band.
- Dune/grass buffer forms the landward edge. Use low rolling dune forms and planted swales; do not make a uniform artificial berm.
- Provide at least one firm accessible beach route from PLA-045 to a stable viewing/rest platform near the sand. Optional beach matting may extend toward the water but is not a mandatory route.
- Divide the beach into loose activity zones: family/social area near arrival, open sand for free play, quieter edge toward the transition to PLA-047, and a designated safety/response point if included in the approved world scenario.
- Do not place cargo structures, permanent commercial rows or dense buildings on the beach. Any temporary shade props use approved sockets and are removed/hidden by storm closure states.
- Water entry is optional. The wet shoreline and shallow water use clear material/depth cues; never make an underwater or swimming route required for progression.
- Collision: COL-WALK sand, mat and viewing platform; COL-WATER sea; COL-BOUNDARY at dunes/hazards; COL-SOLID fixed shelters/props. Use broad beach collision and water volumes, not per-grain/per-wave geometry.
- Tide and wave animation may move the visible wet line within a defined visual band; the underlying safe path and trigger boundaries remain authored and predictable.
- Ambient anchors: surf, gulls, wind, family activity, distant boats. Night mode reduces activity and closes any authored safety-sensitive zone.

### 7.16 PLA-047 — Quiet Shoreline

**Envelope:** 190 × 85 m. **Shoreline:** approx. 165 m. **Elevation:** sea level to approx. +8 m.

- Transition from the public beach to a quieter rocky/sandy cove through a narrow but clearly marked path; preserve a 1.8 m clear route to the main viewing/rest node.
- Use natural rock shelves, small sand pockets and low salt-tolerant vegetation. Avoid a continuous promenade, café, play equipment or dense seating.
- Provide only sparse paired seating or stable sit-stones at robust ground, set back from splash/wave zones.
- Habitat-sensitive sections use short durable footpath or boardwalk links; no free wandering across fragile vegetation.
- Rock ledges that are visible but not safely walkable need matching boundary collision; do not rely on visual darkness to signal danger.
- Collision: COL-WALK approved path and rest pads; COL-SOLID stable rocks and seats; COL-WATER sea; COL-BOUNDARY unsafe shelves; NAV-PUBLIC only on designated durable ground. Habitat is NAV-EXCLUDE.
- Ambient audio is subdued surf, wind and birds, with no market/event audio bleed.

### 7.17 PLA-048 — Coastal Nature Area

**Reserve:** 200 × 145 m. **Elevation:** +0 to +18 m. **Character:** protected coastal grass, scrub and bird habitat.

- Build habitat as layered coastal grassland, scrub patches, exposed earth/rock and seasonal flowering areas. Avoid repetitive tree rows or a manicured park appearance.
- A limited boardwalk network connects two or three observation points; boardwalk clear width target 1.8 m and deck height follows the local terrain rather than floating uniformly.
- Observation hides/decks are small, low-profile and located at durable habitat edges. No large visitor centre or event pavilion is implied.
- Define habitat exclusion polygons around nesting/fragile zones. Their boundaries should be communicated by planting, low rope/fence or boardwalk routing rather than invisible barriers alone.
- Add interpretation at one primary observation point and keep secondary points quiet and minimally signed.
- Collision: COL-WALK boardwalk and observation decks; COL-SOLID posts/rails and fixed structures; COL-BOUNDARY at exposed edges; COL-TRIGGER wildlife observation and interpretation. NAV-PUBLIC on boardwalks only; habitat polygons NAV-EXCLUDE.
- Wildlife uses distance-based animation/audio and retreat behaviours. Learners cannot physically chase or enter nesting areas. Wind and bird ambience are dominant; loud event states are disabled.

### 7.18 PLA-049 — Headland Viewpoint

**Envelope:** 48 × 36 m. **Elevation:** approx. +35 to +65 m. **Character:** trail-facing coastal lookout, distinct from Ocean Crown.

- Form a compact stone terrace at a natural trail widening, with a framed lateral coastline view rather than a full 360-degree platform.
- Provide one robust bench and a small standing view edge. A 2 m clear route passes behind the seating and remains continuous along the trail.
- Use timber/metal rail or low stone parapet at exposed edges, with collision matching the visible geometry. No climbable decorative rail gaps.
- Keep planting low on the view side and taller/wind-shaped behind the seating.
- Camera framing anchor faces along the coast; it should not duplicate PLA-055's outward ocean panorama.
- Collision: COL-WALK terrace and trail; COL-SOLID bench and parapet body; COL-BOUNDARY exposed cliff edge; COL-TRIGGER viewpoint/photo pause. NAV-PUBLIC trail/terrace only.
- Weather closure state uses a visible gate/barrier and a clearly marked safe bypass.

### 7.19 PLA-050 — Coastal Rest and Shelter Point

**Site:** 22 × 18 m. **Shelter:** 16 × 12 m. **Height:** approx. 5 m, one floor.

- Build an open-sided timber-roof shelter with a durable stone plinth, wind screen on the prevailing-wind side and clear views to the route.
- Keep a 2.0 m clear through-route across the shelter and a separate seating bay; built-in seat depth approx. 0.45–0.55 m.
- Provide one wheelchair-adjacent companion position and a 1.8 m turning node without moving furniture.
- Roof overhang protects the seat zone but must not create low-head clearance; keep underside clearance at least 2.4 m in learner routes.
- Route marker and weather notice attach to one post or landward wall; no café, shop or service counter.
- Collision: COL-WALK shelter floor; COL-SOLID posts, seat and wind screen; COL-TRIGGER weather notice/rest interaction. NAV-PUBLIC passes through the shelter; no route terminates at a dead end.

### 7.20 PLA-054 — Highridge Valley Overlook

**Terrace:** 52 × 34 m. **Elevation:** approx. +245 to +275 m. **Character:** inward-facing panorama over village, river, gardens and coast.

- Place the main viewing arc on the inward-facing side of the ridge, with a panorama framing the village valley rather than the open ocean.
- Use a gently terraced stone/compacted surface with a continuous 2 m clear path from trail arrival to the principal viewing edge.
- Create a curved group bench, two smaller paired seating points and a low wind shelter on the landward side. Keep the centre open for a small group to gather.
- Use robust guard/stone edge at all exposed drops; the boundary follows the actual terrain edge, not a rectangle around the whole overlook.
- Add one orientation marker with subtle directional cues to the village, river, gardens and distant coast. No large visitor building.
- Collision: COL-WALK terrace and approach; COL-SOLID benches, shelter posts and marker; COL-BOUNDARY ridge drop; COL-TRIGGER panorama/learning pause. NAV-PUBLIC on designated terrace and trail.
- Wind audio, cloud shadows and distant valley ambience define the location. Severe weather closes the exposed edge with visible barriers and an alternate trail route.

### 7.21 PLA-055 — Ocean Crown Overlook

**Terrace:** 52 × 34 m. **Elevation:** approx. +55 to +85 m. **Character:** outward-facing ocean panorama, distinct from PLA-049 and PLA-054.

- Orient the principal viewing edge toward the open sea; frame horizon, headland and sheltered bay. Do not duplicate the inland valley framing of PLA-054.
- Use a curved bench, paired seats and a low wind shelter set back from the exposed edge. Keep a 2 m clear bypass path behind seating.
- Wind-shaped low shrubs and grasses frame the approach but remain below the seated sightline at the principal panorama.
- Provide a continuous exposed-edge boundary collider with visible guard/stone edge; no gaps at corners or camera-side approach.
- A weather closure state blocks the exposed terrace access visibly while preserving the coastal trail bypass.
- Collision: COL-WALK terrace and trail; COL-SOLID seats, shelter and planting barriers; COL-BOUNDARY ocean-facing drop; COL-TRIGGER ocean panorama/photo pause. NAV-PUBLIC on the terrace only when open.
- Soundscape emphasizes open wind and surf; resident gatherings remain rare and small.

### 7.22 Outdoor terrain, water and path integration checklist

Before any of these places can be called geometry-complete in a blockout, validate:

- [ ] Site terrain blends continuously into adjacent terrain cells with no holes, vertical seams or floating props.
- [ ] All path splines tie into the canonical 23-route network at the correct endpoints and widths.
- [ ] Walkable surface, collision surface and navigation surface agree at every bend, bridge landing, boardwalk joint and ramp.
- [ ] Stream, river, estuary and sea volumes meet without visible gaps or contradictory water-level planes.
- [ ] Water collision never creates an invisible walkable surface; shallow visual water remains non-walkable unless a specific safe wading interaction is authored.
- [ ] All exposed edges have visible matching boundaries and continuous collision; safe natural banks are not over-fenced.
- [ ] Seats, signs, trees, play objects and event props remain outside required route-clearance polygons.
- [ ] Accessibility routes connect each principal rest/viewpoint node; stairs are optional where an accessible route is required.
- [ ] Weather, tide, season and event variants do not unexpectedly change collision or required route availability.
- [ ] NPC navigation remains within public/shared/private/service permissions; protected habitat, private gardens, school/hospital restricted zones and cargo yards remain excluded.
- [ ] Camera collision and view framing are tested at learner height, seated height and the supported zoom range.
- [ ] The final scene is profiled on the target Android phone before high-density vegetation, crowds or water effects are enabled.

**Coverage update:** This section supplies first-pass place-specific terrain/path/edge/seating/navigation instructions for PLA-007, 009, 011, 016, 019, 024, 026, 032, 034, 039, 043–050 and 054–055. Combined with Sections 6.1–6.26, every canonical PLA place now has at least a first-pass construction plan or an explicit outdoor/natural-site treatment. This is design coverage only; it is not a completed surveyed model, exported scene, collision/navmesh build or Android-tested environment.


---

## 8. Route-spline and public-realm production contract — all 23 canonical routes

The 23 RTE corridors are the authoritative movement network. Their lengths, widths and named endpoints remain as specified in the Dimensioned World Layout document. This section defines how they must become continuous scene geometry. It does not invent missing survey-grade centreline coordinates; exact spline control points must be sampled from the canonical route atlas during scene authoring.

### 8.1 Required route data record

Every route must be represented as a versioned route record with:

- Stable route ID (RTE-01 through RTE-23), canonical name, start/end place or landscape IDs and nominal length.
- Ordered centreline spline points in world metres (X east, Y north, Z elevation), including explicit junction, bridge, ramp, crossing and rest-bay anchors.
- Width profile, not only one width value: left/right clear width at each authored section, plus any widened node or passing bay.
- Longitudinal grade profile, crossfall, surface type, drainage direction and step-free alternative reference.
- Ground-following or engineered support mode: terrain-conforming path, retaining terrace, bridge deck, boardwalk, ramp or road crossing.
- Public/private/staff/vehicle permission class, time/weather closure state and alternative route.
- Render mesh reference, collision mesh reference, navigation polygon reference and semantic interaction anchors.
- Validation status and measured length after spline construction. If the built length differs materially from the canonical length, revise the spline rather than silently changing the specification.

### 8.2 Spline geometry rules

- Use cubic or equivalent smooth splines for centreline authoring; add control points at every junction, material transition, grade break, bridge landing, switchback, rest bay and route closure gate.
- Keep the walkable surface width constant between authored width keys; interpolate only where the landscape genuinely widens/narrows. Do not taper a path to a point at a junction.
- Build left and right edge curves from the centreline tangent and local width profile. On tight bends, widen the inner/outer geometry as needed to avoid self-intersection and preserve the stated clear width.
- Use terrain-conforming geometry on natural trails and garden paths. Use engineered deck geometry for bridges and boardwalks. Use retaining/terrace geometry where a route crosses a cut slope.
- Do not let terrain smoothing erase bridge abutments, stream banks, quay walls or cliff boundaries.
- Navigation polygons are generated from the final walkable surface and clipped by access permissions, not from a rough centreline buffer alone.
- Collision geometry follows the final surface and its real boundaries. A decorative curb, fence or planting strip must not contradict the navigation mesh.
- Every route junction has a readable decision space: visible continuation, landmark or sign, and sufficient turning area. Avoid three-way branches hidden behind tall foliage.
- Rest bays are side pockets. They must never reduce the through-route width below the canonical minimum.

### 8.3 Route-by-route construction instructions

| Route | Canonical length and clear width | Surface/geometry and special production rules |
|---|---|---|
| RTE-01 Village heart–Brookside | 470 m; 4.5–6 m | Mixed village lane, paving transitions and stone bridge approach. Keep the primary step-free alignment at ≤5%; define separate pedestrian priority and any local service crossing. |
| RTE-02 Brookside–upper watershed | 569 m; 2.2–2.8 m lower path, 1.5–2 m upper trail | Streamside gravel/stone lower route; upper branch is a grade-labelled natural trail at 5–12%. Sign the lower alternative ≤5%. Add pause bays outside the path width and tie to GEO-04 watershed source. |
| RTE-03 Village–Highland Edge | 521 m; 3.5–5 m | Residential contour lane with switchbacks/ramps where needed; primary approach ≤6%. Use retaining edges at cut/fill transitions and preserve house access thresholds. |
| RTE-04 Highland Edge–highlands | 598 m; 1.5–2.2 m | Natural upland trail with grade/difficulty markers, safe turnaround nodes and lower alternative. Edge protection is hazard-led, not continuous fencing across safe slopes. |
| RTE-05 Village–garden lanes | 594 m; 3–4.5 m | Planted lane into garden paths; ≤5%. Transition from durable village paving to permeable gravel/stone without a collision lip. Keep orchard/service gates out of the public clear width. |
| RTE-06 Garden lanes–sanctuary | 198 m; 2.2–3 m | Firm garden path ≤5%, quiet seating bays and low planting. Tie the sanctuary loop to the route without creating a dead-end or forcing a narrow turn. |
| RTE-07 Village–culture quarter | 476 m; 4.5–6 m | Main pedestrian/cultural street with a continuous step-free spine. Create widened forecourts at library, museum, theatre and studio; queues and event props remain in recesses. |
| RTE-08 Village–west homes | 668 m; 3.5–5 m | Residential lanes and pocket green; ≤6%. Keep front thresholds, shared courts and private yards distinct; no route cuts through private plots. |
| RTE-09 Village–riverwalk | 378 m; 3–4.5 m | Descending public path with accessible graded alternative. Use contour switchbacks/terraces rather than a single steep direct ramp; connect to PLA-032 landing. |
| RTE-10 Riverwalk–lower estuary | 566 m; 3–4 m | Riverside/countryside path with raised or retreating sections near wet ground. Wetland exclusion polygons and flood-state closures must be explicit; preserve an inland bypass where required. |
| RTE-11 Village–station/interchange | 693 m; 4.5–6 m pedestrian spine | Primary passenger route; crossings and station forecourt remain clear. Separate vehicle access and emergency/service movement; maintain a legible direct path to station entrance. |
| RTE-12 Station–harbour | 350 m; 4–5.5 m | Passenger promenade/roadside walk; no cargo shortcut. Use physical boundary and distinct paving/lighting where the passenger route approaches restricted port operations. |
| RTE-13 Public quay–estuary viewpoint | 179 m; 4–5 m | Waterfront promenade with protected public edge. Keep the route continuous behind viewing bays and never route through dock gates. |
| RTE-14 Interchange–coast/beach arrival | 421 m; 3–4 m | Countryside coastal trail with firm surface and rest points. Provide drainage, clear wayfinding and a step-free/low-grade alternative where the terrain permits. |
| RTE-15 Beach shoreline walk | 346 m; 2.5–3.5 m | Boardwalk/firm-sand route whose alignment may respond visually to tide. The navigation path must remain on stable ground; wave/tide animation cannot move collision or strand the learner. |
| RTE-16 Quiet shore–headland | 300 m; 1.5–2.2 m | Coastal trail with safe cliff setback and weather closure states. Use durable ground/boardwalk at fragile habitat; closure barrier and return route must be visible. |
| RTE-17 Quay–coastal public link | 711 m; 3–4 m | Public bypass route that never crosses cargo work zone. Keep the separation physical and navigation-enforced; no shortcut through PLA-041/042. |
| RTE-18 Village–community school | 367 m; 3–4.5 m | Safe public approach to a controlled school gate. Separate pickup/drop-off movement from the pedestrian route; public navmesh terminates at reception/visitor entrance. |
| RTE-19 Village/station network–hospital | 247 m; 4–5.5 m public | Public approach plus dedicated emergency access. Ambulance turning and service access are separate from the public forecourt and pedestrian crossings. |
| RTE-20 Village–mall | 231 m; 4.5–6 m | Public pedestrian street. Loading/waste route is separate; shop queues, temporary stalls and event props must not narrow the public spine. |
| RTE-21 Highland trail–Highridge overlook | 356 m; 1.5–2 m | Scenic upland trail with grade labels, safe return/turnaround and lower alternative. The overlook edge closure must not block the trail bypass. |
| RTE-22 Coastal trail–Ocean Crown overlook | 432 m; 1.5–2.2 m | Ocean-facing upland trail with cliff setback, wind exposure and weather closure. Keep the exposed terrace access state separate from the through-trail. |
| RTE-23 Culture street–cinema | 128 m; 4–5 m | Fully accessible pedestrian approach. Keep ticket queues in the cinema forecourt and do not cross backstage/service access. |

### 8.4 Route junction and crossing standards

- A junction record names every connected RTE ID and destination PLA/GEO ID. Route endpoints must snap to one shared junction anchor; visually touching paths with disconnected navigation polygons are invalid.
- Main public junctions use a 1.8 m minimum turning node where practicable; larger passenger/civic junctions should widen to match the incoming corridor.
- Bridge approaches meet the deck with flush transitions. The deck's collision and navmesh begin/end exactly at the abutment; no gap or overlapping step.
- Stream/river/estuary crossings are only at canonical bridge/approved crossing locations. Do not create hidden ford routes.
- Road/vehicle crossings have a distinct surface marking, controlled vehicle state and a pedestrian crossing trigger. Vehicle colliders must not be baked into pedestrian navigation.
- School, hospital, station, terminal and harbour access boundaries are semantic gates with matching visible states, not invisible navmesh cuts.
- Route closure logic must identify an alternate route before closing a required destination. If no alternate exists, the closure must be a story/event state that does not trap the learner.

### 8.5 Route validation and export gate

A route is not complete until all checks pass in the target runtime:

- [ ] Built centreline length recorded and compared with canonical nominal length.
- [ ] Clear width measured at bends, junctions, furniture, queue points and door approaches.
- [ ] Longitudinal grade and crossfall sampled along the entire route, including junctions and bridge approaches.
- [ ] Terrain, path mesh, collision mesh and navigation polygon have matching boundaries.
- [ ] NPCs can traverse permitted routes without crossing private, staff, vehicle, school, hospital, rail or cargo exclusions.
- [ ] Learner can traverse in both directions and recover from a blocked/closed segment using the signed alternate route.
- [ ] Camera does not clip through retaining walls, cliff guards, bridge rails or dense foliage at supported zoom levels.
- [ ] Rain, snow/frost if authored, tide, season and event variants do not break collision or route width.
- [ ] Android profiling records frame pacing, draw calls, memory, thermal behaviour and navigation cost for a representative dense route.
- [ ] Exported route, collision and navigation assets carry the same RTE ID and version.

**Route status:** The 23 canonical route corridors now have explicit construction and validation rules, but their exact world-space spline control points, final width/grade samples, exported meshes and navigation polygons have not yet been authored or runtime-tested. The canonical route lengths and widths remain the design authority.
