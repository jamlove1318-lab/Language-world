# Emerald Valley — Detailed Object Inventory, Batch 01: Village Core and Brookside

**Status:** object-level authoring proposal for dossier reconciliation; not implementation-approved.  
**Coverage:** PLA-001, PLA-002, PLA-003, PLA-007, PLA-008, PLA-009 and PLA-010.  
**Authority:** Canonical Place Register, place dossiers Volumes 1–2, Interactive Objects and Physical Environment Blueprint, Route Segment and Access-Class Register.  
**Important:** Object IDs and contracts below are stable semantic proposals. Counts, exact placement transforms, mesh choices, dimensions and collision shapes remain subject to blockout, accessibility and Android testing.

## 1. Authoring contract

Every object instance in production must carry: stable object ID; parent PLA ID; semantic asset key; family; interaction tier; access class; collision profile; interaction anchor; state owner; animation/audio profile; persistence rule; environment response; LOD class; accessibility alternative; provenance/licence; acceptance tests.

Use these records as instance families. Do not instantiate every optional item simultaneously. A place may use repeated instances with unique suffixes (for example, `...-BENCH-01`, `...-BENCH-02`) only after its final layout is authored. T0/T1 props must not expose fake interactions. T2/T3 actions require real state and clear cancel/exit behaviour.

## 2. PLA-001 — Village Green / Community Square

**Spatial zones:** central clear gathering surface; planted/shaded edge; active frontage edge; quiet rest edge; public notice point; event-only setup footprint.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA001-PAVING-01 | Ground surface, T0 | Public; walkable collision follows final paving/curb boundary | Wet/dry and seasonal material response; no interaction | No invisible lips, holes or misleading walkable texture |
| PLA001-BENCH-01 | Public seat, T2 | Public; solid seat collision, clear approach and adjacent mobility-device space | Sit/stand/leave; seat occupancy exclusive | Seated pose, camera, exit and companion clearance |
| PLA001-NOTICE-01 | Public information board, T2 | Public-facing; no blocking of primary route | Read public notices; content only from approved public-information source | Readable at mobile distance; captions/text alternative |
| PLA001-LAMP-01 | Public lighting, T1/T3 | Public; non-walkable base collision | Clock/weather-controlled light state; learner toggle only if explicitly authored | Night readability; no flicker or false control |
| PLA001-PLANT-01 | Planted edge cluster, T1 | Public edge; simplified collision only where foliage/planter is solid | Wind/season response; no collection or watering obligation | Sightlines, path clearance and LOD |
| PLA001-EVENT-01 | Modular event stall/prop kit, T0–T3 | Event footprint and staff access; never blocks route | Spawn only in authored event state; setup/pack-down controlled by event system | Quiet bypass and through-routes stay open |
| PLA001-WAYFIND-01 | Direction sign, T2 | Public; collision only for post/base | Read destination/direction information | Legible route names; never imply unapproved access |
| PLA001-BIN-01 | Public amenity, T0 | Public; fixed footprint outside clear route | No required cleaning/maintenance task | Does not become a compulsory chore |

**Required composition check:** square reads as a lived civic centre, not an empty flat plane or event stage. Event state must preserve ordinary public access and a quiet bypass.

## 3. PLA-002 — Café

**Spatial zones:** public entrance/queue; customer seating; counter/menu; optional outdoor seating; staff-only preparation/storage.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA002-DOOR-01 | Public entrance, T2 | Public; doorway threshold and swing/slide volume are collision-aware | Open/close or authored automatic state | Clear approach, no door clipping |
| PLA002-COUNTER-01 | Service counter, T2/T3 | Public customer side; staff side restricted | Menu/request interaction; transaction only on confirmed service response | No walking through counter; clear queue zone |
| PLA002-MENU-01 | Menu board, T2 | Public; readable interaction anchor | Read approved menu and prices/content | Text scaling and translation/caption support |
| PLA002-TABLE-01 | Customer table, T2 | Public customer zone; footprint blocks avatar passage appropriately | Sit/leave; table state does not create a mandatory purchase | Seating and accessible adjacent position |
| PLA002-CHAIR-01 | Customer chair, T2 | Public customer zone; seat collision and pose anchor | Occupancy exclusive; no forced purchase | Chair spacing and collision |
| PLA002-CUP-01 | Tableware set, T0/T1 | Customer/staff context; lightweight non-physics placement | Optional visual/ambient animation only | No fake pickup or physics cost |
| PLA002-COFFEE-01 | Beverage preparation station, T1 | Staff-only; collision and access gate | Ambient preparation state; no learner operation unless a supervised authored activity exists | Learner cannot enter staff work zone |
| PLA002-QUEUE-01 | Queue marker/floor cue, T0 | Public; no collision obstacle | Visual orientation only | Queue never blocks accessible route/door |
| PLA002-LIGHT-01 | Interior and frontage lighting, T1 | Public/staff zones as authored | Day/night and open/closed ambience | Interior readable without glare |
| PLA002-OUTDOOR-01 | Outdoor seating kit, T2 | Public frontage only where route width is preserved | Sit/leave; weather-aware availability | Does not obstruct pedestrian corridor |

**Required composition check:** café is a real social venue with visible service distinction, but customers can sit or leave without being forced into a transaction. Kitchen/storage remains restricted.

## 4. PLA-003 — Market Court / Market Street

**Spatial zones:** public browsing spine; stall fronts; vendor work side; service/loading access; weather shelter and clear bypass.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA003-STALL-01 | Vendor stall module, T0–T3 | Public front, vendor-only rear; collision follows counter/legs/awning | Browse/request; purchase only through approved transaction | Front/rear boundary unmistakable |
| PLA003-AWNING-01 | Weather canopy, T1 | Fixed overhead; supports collision only where physically relevant | Wind/rain response within authored limits | No low-head clipping or false shelter claims |
| PLA003-CRATE-01 | Goods container, T0/T1 | Vendor/service side; solid where visibly solid | Display contents from approved stock state | No arbitrary learner pickup |
| PLA003-SCALE-01 | Vendor weighing prop, T2/T3 | Vendor counter; public interaction only if explicitly designed | Optional quantity/weight explanation; transaction confirmed separately | No fabricated weights or stock |
| PLA003-SIGN-01 | Stall sign/price display, T2 | Public-facing | Read vendor identity and approved offer | Legible, consistent with actual service data |
| PLA003-BASKET-01 | Shopping basket, T2 | Public customer side | Optional carry/browse affordance only if inventory system exists | No phantom inventory or forced purchase |
| PLA003-PAVING-01 | Market surface, T0 | Public route; service lane distinguished by surface/marking | Weather/wet response | Slip appearance must match actual movement policy |
| PLA003-DELIVERY-01 | Delivery cart/loading prop, T1/T5 | Service corridor only; movement restricted to authored schedule/state | Controlled service movement; never generic learner control | Cargo path separate from pedestrian bypass |
| PLA003-SEAT-01 | Rest seat, T2 | Public edge outside browsing spine | Sit/leave | Accessible approach and clear sightline |
| PLA003-WASTE-01 | Market waste/recycling point, T0 | Public/service boundary | No mandatory cleaning chore | Kept out of principal view and clear route |

**Required composition check:** stalls vary in silhouette and frontage; no endless cloned rows. Public browsing and service circulation are distinct.

## 5. PLA-007 — Old Lane Courtyard

**Spatial zones:** public/shared lane threshold; courtyard centre; household-facing edges; private doors/windows.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA007-PATH-01 | Courtyard paving, T0 | Shared/public passage; walkable surface | Weather and light response | Route remains continuous |
| PLA007-PLANT-01 | Planter/low garden, T1 | Shared edge; collision only on planter body | Seasonal growth/wind response | Does not block thresholds |
| PLA007-BENCH-01 | Shared seat, T2 | Shared/public; seat and approach footprint | Sit/leave | Not placed against private window |
| PLA007-DOOR-01 | Household entrance, T0/T2 | Private threshold; closed by default | Visit/knock only where invitation rules permit | No entry without permission |
| PLA007-WINDOW-01 | Residential window, T0/T1 | Private interior remains occluded | Light/curtain state only; no spying interaction | Avoid revealing private household activity |
| PLA007-MAIL-01 | Mailbox, T0/T2 | Household-owned/public-facing edge | No learner access to private mail; optional public-facing address marker only | No private data exposure |
| PLA007-LAUNDRY-01 | Laundry/household prop, T1 | Private or screened household area | Ambient animation only | Never used to imply access into home |
| PLA007-LAMP-01 | Courtyard light, T1 | Shared route | Day/night state | Safe night readability without overlighting homes |

**Required composition check:** lived-in shared courtyard, not a public shortcut through private homes. Door/window privacy is explicit.

## 6. PLA-008 — Brookside Bridge and Landing

**Spatial zones:** bridge deck; approach ramps/paths; landing; stream edge; bank/habitat setback.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA008-DECK-01 | Bridge deck, T0 | Walkable deck; collision continuous across approaches | Wetness/season state | No gaps or false traversable edges |
| PLA008-RAIL-01 | Bridge guardrail, T0 | Solid barrier collision where designed | No climb interaction | Final height/continuity requires safety review |
| PLA008-APPROACH-01 | Bridge approach, T0 | Walkable route with grade and turning constraints | Surface/weather response | Step-free alternative and gradient unverified pending survey |
| PLA008-LANDING-01 | Rest/turn landing, T2 | Public; enough clear space for passing and turning | Pause/observe; optional sit only if seat added | No crowd pinch point |
| PLA008-SIGN-01 | Crossing/wayfinding sign, T2 | Public | Read route and waterway information | No misleading flood/safety claims |
| PLA008-WATER-01 | Stream surface, T1 | Non-walkable; no implied crossing outside bridge | Flow/ripple/rain state | Bank and water boundary unmistakable |
| PLA008-BANK-01 | Bank/edge vegetation, T1 | Habitat/edge boundary; collision proxies for solid terrain | Wind/rain/season response | No learner access to unstable bank |
| PLA008-LIGHT-01 | Bridge/path light, T1 | Public route | Night state | No glare or unlit transition at either end |

**Required composition check:** bridge is a credible crossing with visible stream continuity; railings and banks do not invite climbing or unsafe water entry.

## 7. PLA-009 — Brookside Local Green

**Spatial zones:** open lawn; through-path; quiet seating edge; optional informal play area only if approved; planting boundary.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA009-LAWN-01 | Lawn/ground cover, T0/T1 | Public; traversable surface | Seasonal growth and weather | No deceptive steep/blocked terrain |
| PLA009-PATH-01 | Public path, T0 | Walkable; route clearance maintained | Wet/dry response | Connected to Brookside streets |
| PLA009-BENCH-01 | Public bench, T2 | Public; clear approach and adjacent space | Sit/leave | No forced social interaction |
| PLA009-PLAY-01 | Optional play object set, T2/T3 | Public only after safeguarding and impact review | Optional authored play; no learning gate | No unsafe climb/fall affordance |
| PLA009-TREE-01 | Shade tree cluster, T1 | Solid trunk collision; canopy LOD | Wind/season response | Shade placement does not hide crossings |
| PLA009-BIN-01 | Public amenity, T0 | Edge placement | No compulsory cleanup | Clear route maintained |
| PLA009-WAYFIND-01 | Neighbourhood sign, T2 | Public | Read local orientation | Text legibility |
| PLA009-LIGHT-01 | Path light, T1 | Public | Night state | Even lighting; no dark trap |

**Required composition check:** green supports quiet rest and ordinary neighbourhood life without crowd pressure. Play elements remain optional and require a distinct safety/safeguarding pass.

## 8. PLA-010 — Brookside Shop-Home Cluster

**Spatial zones:** public lane; shopfront/customer interior; service/storage threshold; private home entrance/interior.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA010-FRONT-01 | Mixed-use façade, T0/T1 | Public street face; windows/doors match collision | Opening/light state from approved operation data | Shop and home identity legible |
| PLA010-SHOPDOOR-01 | Shop entrance, T2 | Public during approved opening state | Enter/exit; closed state blocks access honestly | Door and threshold clearance |
| PLA010-HOMEDOOR-01 | Private home entrance, T0/T2 | Private threshold | Knock/visit only with invitation | Never opens as part of shop access |
| PLA010-SHELF-01 | Shop shelving, T0 | Customer interior; solid collision | Stock visuals from authoritative inventory | No clipping or fake stock changes |
| PLA010-COUNTER-01 | Shop counter, T2/T3 | Customer/staff boundary | Ask/browse; transaction only on confirmation | Staff area remains inaccessible |
| PLA010-SIGN-01 | Shop sign/open status, T1/T2 | Public-facing | Displays approved identity and open/closed state | No invented hours |
| PLA010-QUEUE-01 | Customer waiting marker, T0 | Public interior edge | Orientation only | Does not obstruct entrance or accessible circulation |
| PLA010-MAIL-01 | Household mailbox, T0 | Private household frontage | No private mail interaction | Household privacy preserved |
| PLA010-STREET-01 | Street furniture/lighting, T0/T1 | Public path | Weather/night response | Does not crowd the mixed-use frontage |
| PLA010-DELIVERY-01 | Small delivery prop, T1/T5 | Staff/service-only at approved times | Authored service movement only | No conflict with pedestrians or private access |

**Required composition check:** the shop and home read as distinct access domains within one believable mixed-use building. Public commerce never grants entry to the private dwelling.

## 9. Cross-place shared interaction and state rules

- **Doors:** every door declares public/private/staff/restricted access, open/closed/locked/automatic state, approach clearance, swing volume, sound and recovery behavior.
- **Seats:** stable pose and camera anchor, exclusive occupancy, clear approach/exit, optional companion offset and accessible alternative where feasible.
- **Signs:** public information only; source content is authored and versioned. Do not invent hours, directions, prices or safety instructions.
- **Water:** non-walkable unless a specifically approved safe activity says otherwise. Bridge is the designated PLA-008 crossing.
- **Events and service movement:** only authored schedule/state may activate stalls, carts or temporary props; public through-routes remain open.
- **Privacy:** residential windows, mail and home thresholds never expose or mutate private data.
- **Persistence:** persist meaningful authored state only; no hidden chore ledger or visit score.
- **Learning:** no object interaction silently counts as mastery. Curriculum-linked interactions require approved objectives and evidence rules.

## 10. Required validation before production

- [ ] Reconcile every proposed object family against the complete canonical dossier for its parent PLA.
- [ ] Place all instances in a surveyed/blockout layout and assign exact transforms.
- [ ] Define collision proxy dimensions and test avatar movement, doors, seats and passing.
- [ ] Validate public route widths, turning/passing areas, step-free alternatives and surface/gradient.
- [ ] Review residential privacy and staff/service boundaries.
- [ ] Confirm object state owners and real backend/content sources for menus, notices, inventory and opening state.
- [ ] Attach free/licensed asset provenance and replacement mapping.
- [ ] Test day/night, rain, wind, season and LOD transitions.
- [ ] Profile Android memory, draw calls, animation, collision and streaming on representative devices.
- [ ] Product-owner review before implementation.

**Readiness:** seven places now have a detailed semantic object inventory proposal. This does not mean objects have been sourced, placed, modelled, animated, collision-tested or implemented. Next batches should continue by neighbourhood and reconcile against all 55 place dossiers and the 22 route corridors.
