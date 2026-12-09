# Emerald Valley — Detailed Object Inventory, Batch 09: Estuary and Public Beach Access

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-043 Estuary Public Viewpoint; PLA-044 Coastal Approach Trailhead; PLA-045 Beach Arrival/Orientation Point; PLA-046 Main Public Beach.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volume 5; Volume 1 railway/beach dossiers; Coastal Region and Beach Masterplan; Natural World and Ecology; Relative Coordinate Atlas and Route Network; Route Access-Class Register; Interactive Objects and Physical Environment Blueprint.  
**Boundary:** logical object IDs and behaviour contracts only. No hydrological survey, tide/swell model, beach safety certification, water-entry/swimming permission, lifeguard service, emergency capability, route grade or final terrain is claimed.

## 1. Shared object contract

Every production object requires a stable ID, parent PLA ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static; T1 ambient/state; T2 explicit inspect/use; T3 bounded optional activity; T4 separately authored/assessed curriculum; T5 staff/restricted. Beach enjoyment, walking, sitting, observing water and resting are leisure—not mastery evidence. Essential safety and accessible route information is never gated by language skill, purchase or progression.

## 2. PLA-043 — Estuary Public Viewpoint

**Identity:** safe public observation point at the transition from freshwater river to tidal/brackish estuary. It is not a landing, fishing platform or water-entry point.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA043-APPROACH-01 | Public approach path, T0 | Approved public route with surveyed stable surface | Route state | No path through flood channel or sensitive habitat |
| PLA043-ENTRY-01 | Viewpoint arrival, T0/T2 | Clear resting/turning area | Enter/leave | Accessible arrival where terrain permits |
| PLA043-PLATFORM-01 | Setback viewing surface, T0 | Stable landward platform; no unreviewed structure at water edge | Stand/observe | Hydrology, flood and edge review |
| PLA043-EDGE-01 | Water-edge setback/boundary, T0 | Water/bank non-walkable unless separately approved | None | Collision matches visible safe boundary |
| PLA043-VIEW-01 | River-to-estuary camera anchor, T2 | Safe view volume | User-controlled orientation | Readable transition; no restricted reveal |
| PLA043-SEAT-01 | Rest seating, T2 | Outside route and habitat buffers | Sit/leave | Stable footing and accessible approach |
| PLA043-INFO-01 | Estuary interpretation marker, T2 | Public-facing | Explain only reviewed estuary concepts | No invented salinity, tide or species facts |
| PLA043-VEGETATION-01 | Transition vegetation, T1 | Ecology-defined freshwater/brackish zones | Seasonal/water response | No generic mangrove/salt-marsh assumptions |
| PLA043-WATER-01 | Estuary water surface, T1 | Non-walkable | Bounded flow/tidal visual state | One coherent hydrology model |
| PLA043-CLOSURE-01 | Viewpoint closure marker, T2/T5 | Route authority-controlled | Explain closure and alternative | No contradictory route status |
| PLA043-SOUND-01 | Estuary ambience, T1 | User-controlled sound | Subtle water/bird/wind only if ecology supports | No invented species call |

## 3. PLA-044 — Coastal Approach Trailhead

**Identity:** legible gateway from village/riverwalk network into the coastal countryside route. It is a route-choice point, not a destination or beach orientation duplicate.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA044-ARRIVAL-01 | Trailhead arrival pad, T0 | Public arrival and turning area | Enter/leave | No private-property or habitat intrusion |
| PLA044-ENTRY-01 | Trail entrance threshold, T2 | Public route start; surface transition visible | Start/leave route | Correct connection to route register |
| PLA044-MAP-01 | Coastal route map, T2 | Public, readable and accessible | Show approved route choices | No invented distance/time/grade |
| PLA044-SIGN-01 | Direction/difficulty sign, T2 | Public-facing | Display only validated route conditions | No unsupported difficulty ratings |
| PLA044-REST-01 | Trail rest seat, T2 | Outside through-route | Sit/leave | Safe, accessible approach where feasible |
| PLA044-SURFACE-01 | Trail surface transition, T0 | Walkable only on approved corridor | Weather/maintenance state | No hidden step/unstable edge |
| PLA044-BOUNDARY-01 | Private land/habitat markers, T0/T2 | No-entry boundary with accurate collision | Explain access class | Map, signs and collision agree |
| PLA044-CLOSURE-01 | Trail closure marker, T2/T5 | Route authority-controlled | Show reason and approved alternative | Does not strand or block essential learning |
| PLA044-MAINT-01 | Trail maintenance access, T5 | Staff-only | Maintenance state | No public shortcut |
| PLA044-INFO-01 | Route condition display, T2 | Public-facing | Authored in-world state, clearly labelled | Never masquerades as live real-world safety forecast |

## 4. PLA-045 — Beach Arrival / Orientation Point

**Identity:** arrival and decision zone before PLA-046 Main Public Beach. It is not a second beach, commercial boardwalk or unverified lifeguard station.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA045-ENTRY-01 | Public arrival threshold, T0/T2 | Clear pedestrian arrival from coastal route | Enter/leave | Distinct inland-to-beach transition |
| PLA045-ORIENT-01 | Beach orientation board, T2 | Public-facing; icons plus accessible text | Explain zones, routes and approved conditions | Safety information not colour-only |
| PLA045-MAP-01 | Beach/coast map, T2 | Public and phone-readable | Show beach, quiet shore and approved paths | Matches canonical route/place state |
| PLA045-SAFETY-01 | Essential safety information display, T2 | Visible before beach entry | Show only reviewed stable/fictional in-world information | Never invent live tide, water quality, swim status or lifeguard |
| PLA045-ACCESS-01 | Accessible beach approach marker, T2 | Identifies approved route and limits | Guide to accessible approach | No false universal-access claim |
| PLA045-REST-01 | Arrival seating/shade, T2 | Outside emergency/service route | Sit/leave | Baseline rest, no purchase |
| PLA045-SERVICE-01 | Emergency/service access boundary, T5/T2 | Staff/authorized service access separated from public pedestrian flow | State from approved operating model | Do not imply emergency capability if absent |
| PLA045-WASTE-01 | Waste/recycling point, T2 | Public and serviceable without blocking route | Use only if maintenance model exists | Maintenance ownership confirmed |
| PLA045-CLOSURE-01 | Beach access closure marker, T2/T5 | Route authority-controlled | Show closure and alternative | Sign/map/dialogue synchronized |
| PLA045-INFO-01 | Facility availability display, T2 | Public-facing | List only confirmed facilities | No invented toilets, showers, changing rooms or lifeguards |

## 5. PLA-046 — Main Public Beach

**Identity:** principal land-based public coastal recreation destination in the sheltered bay, beyond the built village and separate from working harbour/cargo operations. Until water-entry policy is approved, the baseline experience is land-based leisure.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA046-ARRIVAL-01 | Main beach arrival connection, T0 | Links from PLA-045 | Route state | No direct arrival that bypasses orientation |
| PLA046-SHORE-01 | Shoreline land surface, T0/T1 | Walkable only in approved stable area | Weather/seasonal state | Substrate/erosion profile reviewed |
| PLA046-ACCESS-01 | Main accessible shore approach, T0 | Continuous route to designated land-based beach area | Navigation | Accessible route is baseline where feasible |
| PLA046-OPEN-01 | General-use beach zone, T0/T2 | Public land-based activity area | Rest, walk, observe | Clear safe boundaries and sightlines |
| PLA046-QUIET-01 | Quiet beach edge, T0/T2 | Low-intensity area distinct from active gathering | Rest/observe | No forced social activity |
| PLA046-WATER-EDGE-01 | Water edge/depth boundary, T0 | Non-walkable beyond approved limit; no implied swimming | None by default | Collision and visual depth agree |
| PLA046-HABITAT-01 | Dune/vegetation/habitat buffer, T0/T1 | Protected or limited-access zone | Seasonal ecological state | Species/shore type reviewed; no trampling path |
| PLA046-SEAT-01 | Public beach seating, T2 | Stable land-based placement outside habitat/route | Sit/leave | Accessible approach and companion clearance |
| PLA046-SHADE-01 | Shade/rest structure, T0/T1 | Include only if coastal engineering/ecology supports | Weather state | No unsafe siting or habitat impact |
| PLA046-SOUND-01 | Sea ambience zone, T1 | User-controlled | Bounded surf/wind | Quiet mode; no misleading hazard cues |
| PLA046-ACTIVITY-01 | Optional land-based recreation footprint, T2/T3 | Defined safe area away from water edge and habitat | Optional authored leisure | No physical ability or attendance requirement |
| PLA046-EVENT-01 | Optional public gathering footprint, T2/T3 | Bounded area with accessible route maintained | Calendar-controlled event | No permanent crowd; missed event has no penalty |
| PLA046-SIGN-01 | Habitat/access sign, T2 | Public-facing | Explain boundaries and approved conduct | No unreviewed wildlife claims |
| PLA046-CLOSURE-01 | Beach closure marker, T2/T5 | Route authority-controlled | Explain closure and alternate destination | Consistent across map and dialogue |
| PLA046-MAINT-01 | Maintenance/conservation access, T5 | Staff-only | Approved maintenance state | No learner cleanup chore |
| PLA046-WATERACT-01 | Swimming/water-entry feature, EXCLUDED pending approval | Not present in baseline inventory | No water entry, surf play, boating or fishing interaction | Requires separate safety, age, accessibility and animation approval |

**Beach safety and truth:** no swimming suitability, lifeguard, water quality, tide time, emergency response or facility is claimed without an authoritative approved source. Do not use random emergencies or hazardous spectacle. Learners can fully enjoy the beach without entering water, buying anything, attending an event or completing a lesson.

## 6. Cross-place integration

### 6.1 Water system
The freshwater river broadens into a tidal/brackish estuary and connects through the wider harbour/sea system. Estuary and coastal habitat, water behaviour, species and seasonal states must be governed by one approved hydrology/ecology model. Do not invent salinity, tidal range, habitat or species.

### 6.2 Route continuity
Village/riverwalk routes connect to PLA-044 trailhead; the coastal route reaches PLA-045 arrival/orientation; PLA-045 leads into PLA-046 beach. PLA-047 quiet shoreline, PLA-048 nature area and other coastal routes remain distinct choices with their own boundaries. Signs, maps, route collision and dialogue use one route-state authority.

### 6.3 Public, habitat and service boundaries
Public beach visitors do not cross into protected habitat, unstable shore, emergency access or harbour cargo. Service access is not a public shortcut. Water and habitat boundaries are visible and collision-consistent.

### 6.4 Learning and leisure
Optional language practice can cover route reading, directions and reviewed interpretation. Beach walking, resting, observing water, listening and land-based play are leisure. No passive exposure counts as mastery; no essential curriculum depends on beach attendance or live weather.

### 6.5 Android
Use continuous coastal silhouettes and water layers at distance; load beach detail, seating and limited visitors near the learner. Sparse contextual vegetation, bounded wave motion and controlled sound keep the scene performant. Provide readable signs, captions/transcripts, sound controls and reduced effects.

## 7. Validation before production

- [ ] Approve watershed/estuary/sea continuity, shore type, habitat and species model.
- [ ] Survey estuary flood/tidal behaviour, shoreline erosion, safe setbacks and beach access.
- [ ] Validate route grades, accessible alternatives, private-land/habitat boundaries and closure bypasses.
- [ ] Decide water-entry/swimming policy separately; no water activity before qualified review.
- [ ] Confirm lifeguard, emergency, toilet, changing, shower, drinking-water and other services only if actually designed/staffed.
- [ ] Approve beach safety-information authority and distinguish fictional states from real-world forecasts.
- [ ] Reconcile PLA-043–046 with harbour, coastal routes and PLA-047–050.
- [ ] Assign transforms, collision, interaction volumes, maintenance ownership and asset provenance/licences.
- [ ] Test water/vegetation/weather LOD, crowd density, accessible signage, sound-off and Android performance.
- [ ] Product-owner approval before implementation.

**Readiness:** four additional place inventories are drafted. This does not mean the estuary, trail, beach or safety systems are surveyed, ecologically validated, engineered, implemented or approved.
