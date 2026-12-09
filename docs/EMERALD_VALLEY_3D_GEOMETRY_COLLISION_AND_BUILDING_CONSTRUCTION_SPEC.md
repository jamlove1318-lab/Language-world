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
