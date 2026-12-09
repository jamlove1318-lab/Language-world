# Emerald Valley — Object and Physical Environment Coverage Matrix

**Status:** First-pass place-by-place object coverage; all details remain subject to dossier reconciliation and production review  
**Coverage:** All 56 candidate PLA anchors; 16 GEO landscapes are handled by the landscape/environment system rather than treated as buildings.  
**Authority:** Interactive Objects and Physical Environment Blueprint, Canonical Place Register, place dossiers and Route Segment/Access-Class Register.  
**Boundary:** This matrix describes object families and interaction expectations, not final asset counts, exact meshes, final collision geometry or implementation approval.

## 1. Purpose

The [Interactive Objects and Physical Environment Blueprint](EMERALD_VALLEY_INTERACTIVE_OBJECTS_AND_PHYSICAL_ENVIRONMENT_BLUEPRINT.md) defines shared rules. This matrix applies those rules to every candidate place so the world does not end up with detailed cafés and static empty surroundings, or beautiful buildings with no physical interaction contract.

Every row is a first-pass coverage requirement. The detailed place dossier remains authoritative for that place's identity and operations. Do not populate a place with props merely to increase object count.

## 2. Interaction tier reminder

- **T0:** static visual object; no interaction.
- **T1:** ambient animation/state; no learner action.
- **T2:** simple contextual action (sit, read, open an approved public door, browse, orient).
- **T3:** authored stateful action (confirmed service transaction, approved placement, authored activity).
- **T4:** multi-step authored activity; only where the place dossier defines it.
- **T5:** critical/system-controlled interaction such as boarding or access control; validated state machine required.

A listed T2/T3 interaction is a candidate, not permission to add it without its access, state, safety and QA contracts.

## 3. Place-by-place coverage matrix

| Place ID | Canonical place | Candidate physical object families | Interaction focus | Environment/state response | Access and safety boundary |
|---|---|---|---|---|---|
| PLA-001 | Village Green / Community Square | Benches, paving, noticeboards, event props, lamps | T2 sit/read; T3 authored event setup | Crowd/lighting/weather states | Public; event footprint cannot block through-routes |
| PLA-002 | Café | Tables, chairs, counter, menu boards, cups, lights | T2 order/sit/read; T3 confirmed service transaction | Steam/food prep ambience; indoor/outdoor state | Public customer area; kitchen/storage restricted |
| PLA-003 | Market Court / Market Street | Stalls, awnings, crates, scales, signs, market furniture | T2 browse/ask; T3 approved purchase | Market setup/pack-down, weather and delivery states | Public market; service/loading lanes controlled |
| PLA-004 | Bakery / food counter | Display cases, trays, counter, baking tools, menu/signs | T2 browse/request; T3 authored order | Warm interior lighting; prep/closing state | Public counter; production area controlled |
| PLA-005 | General shop | Shelves, baskets, counter, signage, goods | T2 browse/ask; T3 approved purchase | Stock display from authoritative data | Public shop floor; stockroom restricted |
| PLA-006 | Community room / notice point | Noticeboards, chairs, folding tables, public display | T2 read/sit; T3 approved event setup | Event/quiet/closed states | Public room during authorized access |
| PLA-007 | Old lane courtyard | Courtyard paving, planters, benches, doors, laundry props if authored | T2 sit/observe; T1 household ambience | Weather, household activity and lighting | Shared threshold; home interiors private |
| PLA-008 | Brookside bridge and landing | Bridge deck, railings, landing stones, wayfinding | T2 cross/observe | Stream flow, weather, wet-surface state | Public route; safe edge and flood review |
| PLA-009 | Brookside local green | Grass, paths, benches, play props if approved | T2 sit/play | Wind, seasonal vegetation, day/night | Public neighbourhood green |
| PLA-010 | Brookside shop-home cluster | Shopfront, domestic frontage, shelves/signs, street furniture | T2 browse/ask; T3 approved purchase | Mixed-use opening and household state | Public shop; home threshold private |
| PLA-011 | Brookside stream path | Stream path, path edging, low seating, wayfinding | T2 walk/rest/observe | Freshwater, vegetation, rain and bank state | Public path; habitat/bank setbacks |
| PLA-012 | Highland Edge homes | House shells, doors/windows, fences, stoops, household furniture | T2 public-facing doorbell/visit if invited | Household lighting and weather | Private homes; invitation-based access |
| PLA-013 | Highland Edge trailhead | Trail signs, map board, gate, benches, trail markers | T2 choose route/read/rest | Weather, trail condition, seasonal vegetation | Public trailhead; trail grades disclosed |
| PLA-014 | Lower woodland lookout | Lookout bench, rail where justified, orientation marker | T2 sit/look/leave | Woodland wind, birds only if approved, distant ambience | Public viewpoint; safe edge and viewshed |
| PLA-015 | Cassidy's home enclave | Canonical house architecture, door/window/garden objects | T2 only at approved story/invitation interactions | Cassidy-authored home state | Cassidy private domain; never learner-owned |
| PLA-016 | Cassidy's garden/approach | Garden path, plants, gate, garden seating | T2 view/approach; access by invitation | Garden seasonal states | Cassidy private approach; access threshold enforced |
| PLA-017 | West residential lane cluster A | Home frontage, gates, mailboxes, stoops, street lamps | T2 public street/visit if invited | Household and street lighting | Residential privacy; interiors invitation-only |
| PLA-018 | West residential lane cluster B | Home frontage, gates, mailboxes, stoops, street lamps | T2 public street/visit if invited | Household and street lighting | Residential privacy; interiors invitation-only |
| PLA-019 | Shared residential green | Shared benches, paths, planting, play objects if approved | T2 sit/socialize | Neighbourhood green and weather | Public/shared residential green |
| PLA-020 | Learner plot pocket A | Plot boundary, build pads, gates, modular home/decor slots | T3 place/build approved owned objects | Growth/seasonal landscaping | Learner-owned plot; placement permissions |
| PLA-021 | Learner plot pocket B | Plot boundary, build pads, gates, modular home/decor slots | T3 place/build approved owned objects | Growth/seasonal landscaping | Learner-owned plot; placement permissions |
| PLA-022 | Learner plot pocket C | Plot boundary, build pads, gates, modular home/decor slots | T3 place/build approved owned objects | Growth/seasonal landscaping | Learner-owned plot; placement permissions |
| PLA-023 | Garden/orchard lanes | Lane paving, fences, garden gates, planters, outdoor furniture | T2 walk/sit/observe | Seasonal planting and household activity | Public lane; private garden thresholds |
| PLA-024 | Community orchard | Orchard trees, paths, baskets, benches, approved tools | T2 walk/rest; T3 optional authored orchard activity | Seasonal growth/harvest states | Public/community areas; staff/maintenance zones controlled |
| PLA-025 | Nursery / greenhouse cluster | Greenhouse frames, benches, pots, watering system, plant labels | T2 observe/read; T3 optional plant-care activity | Humidity/light/plant states | Public viewing vs staff growing areas separated |
| PLA-026 | Garden sanctuary | Garden paths, seating, pergola, planting, discreet lights | T2 sit/walk/observe | Seasonal bloom, wind and night lighting | Public quiet retreat; habitat boundaries |
| PLA-027 | Library | Bookshelves, tables, chairs, lamps, returns, catalogue kiosk | T2 browse/read/sit; T3 borrow/return if authored | Quiet/open/closed states | Public library; staff records/storage restricted |
| PLA-028 | Museum / local archive | Display cases, exhibit plinths, labels, archive cabinets | T2 view/read; T3 approved exhibit interaction | Exhibit lighting and rotation | Public gallery; archive storage restricted |
| PLA-029 | Theatre / community performance venue | Stage, curtains, seats, lights, sound equipment, props | T2 attend/observe; T3 authored performance controls | Rehearsal/performance states | Public audience areas; backstage controlled |
| PLA-030 | Art/music/creative studio | Worktables, easels, instruments, storage, display rails | T2 view/try; T3 authored creative activity | Studio lighting and session states | Public session areas; hazardous tools controlled |
| PLA-031 | Makers' workshop / repair place | Workbench, clamps, hand tools, repair parts, safety signage | T2 observe; T3 supervised authored repair | Workshop task/maintenance state | Public viewing vs staff/tool zones |
| PLA-032 | Riverwalk main landing | Riverside seats, landing deck, railings, signs, path lights | T2 sit/look/leave | River flow, wind, weather and day/night | Public riverwalk; safe bank setback |
| PLA-033 | Riverwalk bridge | Bridge deck, railings, wayfinding, approach paving | T2 cross/observe | River flow and weather | Public route; safe edge/collision |
| PLA-034 | Riverside outdoor activity lawn | Lawn, sports/recreation props, benches, event furniture | T2 rest/play; T3 optional authored group activity | Grass/weather/event state | Public recreation; event layout preserves circulation |
| PLA-035 | Station forecourt | Canopy, benches, timetable displays, signs, luggage props | T2 wait/read/meet | Train schedule display from authoritative state | Public forecourt; vehicle lanes separated |
| PLA-036 | Railway station | Platforms, doors, benches, signs, ticketing props | T2 board/arrive/read; T3 validated boarding | Train arrivals/departures and lighting | Passenger zones; track/staff areas restricted |
| PLA-037 | Bus/road interchange | Bus shelters, bays, benches, signs, timetable displays | T2 wait/read/transfer | Vehicle service state | Public passenger areas; traffic separation |
| PLA-038 | Transport service yard | Service bays, tools, barriers, vehicle props | T2 limited observation only | Maintenance state | Staff-only/restricted; no public traversal |
| PLA-039 | Harbour public quay | Quay paving, benches, bollards, mooring fixtures, signs | T2 sit/observe; passenger-side wayfinding | Harbour water, vessel presence and weather | Public quay; cargo and operational areas separated |
| PLA-040 | Passenger terminal / ship boarding | Terminal doors, queue rails, seats, boarding signs, ticket props | T2 wait/read; T3 validated boarding | Ship service and boarding state | Controlled passenger access; no cargo crossing |
| PLA-041 | Working docks / cargo zone | Cargo equipment, containers, cranes, barriers, work lights | T0/T1 visual operational motion; no public handling | Cargo workflow only when authored | Restricted cargo; hard perimeter |
| PLA-042 | Harbour workshop / stores | Workshop benches, tools, parts racks, service doors | T0/T1 view from public boundary only | Maintenance activity | Restricted staff/service access |
| PLA-043 | Estuary public viewpoint | Estuary-view seats, rail, interpretation-free orientation marker | T2 sit/look/leave | Tidal/brackish water and weather | Public viewpoint; wetland setback |
| PLA-044 | Coastal approach trailhead | Trail signs, map board, gates, rest marker | T2 choose route/rest | Coastal weather and trail state | Public coastal approach; habitat limits |
| PLA-045 | Beach arrival / orientation point | Arrival signage, route map, benches, safety notice | T2 orient/rest | Coastal arrival and weather state | Public arrival; no forced route through harbour |
| PLA-046 | Main public beach | Sand/shore materials, accessible approach, seating if terrain allows | T2 walk/sit/observe; optional safe recreation | Tide/wave/weather only if validated | Public beach; water-entry rules and habitat boundaries |
| PLA-047 | Quiet shoreline | Quiet-shore path, natural seating/rocks only if safe, markers | T2 walk/sit/observe | Low-impact coastal ambience | Public low-intensity route; habitat protection |
| PLA-048 | Coastal nature area | Habitat markers, observation points, path barriers | T2 observe/read | Species/habitat simulation only from approved ecology | Protected areas; no collecting/disturbance |
| PLA-049 | Headland viewpoint | Trail marker, viewpoint seat/rail if justified, orientation sign | T2 sit/look/leave | Wind/weather and viewshed | Public viewpoint; cliff/edge safety |
| PLA-050 | Coastal rest/shelter point | Shelter, bench, roof, route marker, discreet lighting | T2 rest/shelter | Weather and day/night | Public rest point; maintain safe route |
| PLA-051 | Emerald Valley Community School | Reception desk, classroom furniture, boards, hall seating, playground props | T2 public open-day/approved events only | School calendar and supervised campus states | Forecourt/public events vs student/staff-only zones |
| PLA-052 | Emerald Valley General Hospital | Reception seating, wayfinding, public information displays, controlled doors | T2 public wayfinding only | Service states; no simulated patient records | Public reception vs clinical/records/diagnostic zones |
| PLA-053 | Emerald Valley Mall | Atrium seating, directories, shopfronts, lifts/escalators if approved, food-court furniture | T2 browse/find/sit; T3 fictional transparent purchase | Tenant/opening/seasonal display states | Public mall vs loading/staff/security zones |
| PLA-054 | Highridge Valley Overlook | View benches, safe lookout rail if required, wind shelter, orientation marker | T2 sit/look/listen/leave | Wind, foliage, distant village ambience | Public scenic trail; safe return and accessible alternative review |
| PLA-055 | Ocean Crown Overlook | Ocean-facing seats, sheltered nook, safe edge treatment, discreet path lights | T2 sit/look/listen/leave | Wind, distant surf, clouds and sea horizon | Public coastal upland trail; no harbour cargo or unsafe cliff access |
| PLA-056 | Emerald Valley Cinema and Personal Theatre | Foyer, programme displays, screening rooms, accessible seating, projection surface, private local player controls, exits | T2 browse/sit/enter; T3 select and play user-chosen local video | Programme, screening-room, playback-session, house-light and closure states | Public foyer/screening areas vs staff/projection restricted; private media never public or uploaded |

## 4. Shared object contracts

### 4.1 Doors, windows and thresholds
- Every door has a clear state and access rule; private, staff, clinical, school and cargo doors cannot become generic openable props.
- Door swing/slide animation must not intersect characters, furniture or accessible clearances.
- Windows may transmit light, weather ambience and views without implying breakability or entry.
- Gates and thresholds inherit the parent place's access class.

### 4.2 Furniture and seating
- Furniture has stable footprint, collision proxy, interaction anchor and accessible clearance.
- Public benches, viewpoint seats and indoor chairs must not block routes.
- Scenic seating defines view direction, camera framing, companion anchor and exit path.
- Companion seating never forces conversation or a lesson.

### 4.3 Signs, boards and displays
- Public signs and directories use authored, versioned content.
- Timetables, prices, stock, tenant lists, school notices and service status come from authoritative state.
- Do not let generative dialogue invent operational facts displayed by an object.
- Important information has readable text and an accessible alternative.

### 4.4 Natural environment
- Vegetation, water, weather, soil and surface response follow approved ecology and climate.
- Use clustered animation and LOD; do not run every leaf, ripple or particle as a full simulation.
- Freshwater, estuary, harbour and sea must retain distinct material/audio/state identities.
- Habitat boundaries are visible and respected by routes and interactions.

### 4.5 Restricted operations
- Cargo, harbour workshop, transport service yard, clinical rooms, school student areas, mall loading and private homes have access-controlled objects and state transitions.
- Public view does not imply public interaction.
- Staff-only equipment remains visual-only from public boundaries unless a specific supervised interaction is authored.

## 5. Required asset records

Each authored object must have a stable object ID, parent place ID, semantic asset key, object family, interaction tier, access class, collision profile, action/state contract, animation/audio profile, persistence rule, environment binding, LOD profile, accessibility and safety requirements, asset provenance and acceptance tests.

Temporary assets are replaceable through semantic keys. Do not bind place identity or interaction logic to a temporary filename.

## 6. Validation checklist

- [ ] All 56 rows are reviewed against their canonical place dossiers.
- [ ] Every interactable has an explicit tier, access class, state machine and cancel/failure behavior.
- [ ] No private/restricted object becomes publicly interactive.
- [ ] Every seating object has collision, clearance and camera/pose anchors.
- [ ] Scenic viewpoint seats have safe views, companion positions and return paths.
- [ ] Natural objects follow the approved climate/ecology bible.
- [ ] Route collision remains consistent across visual LOD levels.
- [ ] Signs and service displays use authoritative content.
- [ ] Android memory, draw-call, animation and physics budgets are measured on representative devices.
- [ ] Reduced-motion, reduced-effects and accessible alternatives are tested.

## 7. Open work

This is the first all-place object coverage pass. Next work is to reconcile each row with its individual dossier, produce detailed object inventories for priority places, define seat/camera/companion transforms, author collision proxies, source/licence assets, and profile Android performance. Numerical budgets, final engine and production tooling remain open.

**Conclusion:** all 56 candidate places now have a first-pass physical-object coverage obligation. This is not proof that every object is authored, sourced, animated, tested or implemented. Emerald Valley remains in blueprint completion.


## 8. Detailed object inventory linkage — Batch 01

The [Detailed Object Inventory Batch 01 — Village Core and Brookside](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_01_VILLAGE_CORE_AND_BROOKSIDE.md) expands seven coverage rows into semantic object IDs and proposed interaction/access/collision/state contracts: PLA-001, PLA-002, PLA-003, PLA-007, PLA-008, PLA-009 and PLA-010. It remains a design inventory, not a placed or validated scene.


## 9. Detailed object inventory linkage — Batch 02

The [Detailed Object Inventory Batch 02 — Highland, Woodland and Residential Lanes](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_02_HIGHLAND_WOODLAND_AND_RESIDENTIAL_LANES.md) expands nine place anchors, PLA-011–019, into proposed semantic object IDs and access/interaction/collision/state contracts. Cassidy's home and garden are limited to protected exterior/threshold contracts; private interiors and possessions are not invented. Learner plot pockets are intentionally reserved for a separate build-system inventory.


## 10. Detailed object inventory linkage — Batch 03

The [Detailed Object Inventory Batch 03 — Garden, Orchard and Sanctuary](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_03_GARDEN_ORCHARD_AND_SANCTUARY.md) expands PLA-023–026 into semantic object IDs and interaction/access/collision/state contracts. It separates private household gardens, the shared orchard, the working nursery/greenhouse and the quiet sanctuary. Species, plant advice, harvest governance, climate and final geometry remain unapproved.


## 11. Detailed object inventory linkage — Batch 04

The [Detailed Object Inventory Batch 04 — Culture and Creative Quarter](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_04_CULTURE_AND_CREATIVE_QUARTER.md) expands PLA-028 Museum/Local Archive, PLA-029 Theatre, PLA-030 Art/Music/Creative Studio and PLA-031 Makers' Workshop into semantic object IDs and access/interaction/collision/state contracts. It distinguishes public exhibits from restricted archives, audience from backstage, private creative work from consented display, and supervised workshop tasks from staff-only tools. Provenance, rights, privacy, safety, event fairness and Android validation remain open.


## 12. Detailed object inventory linkage — Batch 05

The [Detailed Object Inventory Batch 05 — Riverside and Riverwalk](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_05_RIVERSIDE_AND_RIVERWALK.md) expands PLA-032 Riverwalk Main Landing, PLA-033 Riverwalk Bridge and PLA-034 Riverside Outdoor Activity Lawn into semantic object IDs and access/interaction/collision/state contracts. It separates landing, crossing and recreation identities; defines water-edge, barrier, closure and alternate-route safeguards; and keeps all water-contact and potable-water features unapproved pending review.


## 13. Detailed object inventory linkage — Batch 06

The [Detailed Object Inventory Batch 06 — Transport and Harbour Operations](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_06_TRANSPORT_AND_HARBOUR_OPERATIONS.md) expands PLA-037–042 into semantic object IDs and access/interaction/collision/state contracts. It separates the public bus interchange, restricted transport service yard, public harbour quay, controlled passenger terminal, restricted cargo zone and harbour workshop/stores. Canonical service-state, passenger/cargo separation, maritime/road safety and Android validation remain open.


## 14. Detailed object inventory linkage — Batch 07

The [Detailed Object Inventory Batch 07 — Coastal Landscapes and Rest Points](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_07_COASTAL_LANDSCAPES_AND_REST_POINTS.md) expands PLA-047–050 into semantic object IDs and access/interaction/collision/state contracts. It preserves the quiet shoreline, conservation-led nature area, route-linked headland viewpoint and practical rest shelter as distinct places; excludes unapproved water-contact and emergency/facility claims; and defines ecology, closure and accessible-alternative safeguards.


## 15. Detailed object inventory linkage — Batch 08

The [Detailed Object Inventory Batch 08 — School, Hospital and Mall](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_08_SCHOOL_HOSPITAL_AND_MALL.md) expands PLA-051–053 into semantic object IDs and access/interaction/collision/state contracts. It defines school safeguarding and student/staff boundaries, hospital patient/clinical privacy and separate ambulance access, and mall tenant/public vs loading/back-of-house boundaries. Medical, education, commerce, egress and Android validation remain open.


## 16. Detailed object inventory linkage — Batch 09

The [Detailed Object Inventory Batch 09 — Estuary and Public Beach Access](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_09_ESTUARY_AND_PUBLIC_BEACH_ACCESS.md) expands PLA-043–046 into semantic object IDs and access/interaction/collision/state contracts. It defines the estuary viewpoint, coastal trailhead, beach arrival/orientation and main public beach as separate connected places, with habitat, route, water-edge, closure and truthful safety/facility boundaries. Water-entry/swimming and unverified services remain excluded pending approval.


## 17. Detailed object inventory linkage — Batch 10

The [Detailed Object Inventory Batch 10 — Rail Station and Forecourt](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_10_RAIL_STATION_AND_FORECOURT.md) expands PLA-035 Station Forecourt and PLA-036 Railway Station into semantic object IDs and access/interaction/collision/state contracts. It defines passenger/public vs rail-staff/track boundaries, authoritative journey lifecycle, accessible boarding information, and interruption/cancellation recovery. Timetables, destinations, fares, rail engineering and safety remain open.


## 18. Detailed object inventory linkage — Batch 11

The [Detailed Object Inventory Batch 11 — Local Services, Library and Learner Plots](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_11_LOCAL_SERVICES_LIBRARY_AND_LEARNER_PLOTS.md) expands PLA-004–006, PLA-020–022 and PLA-027 into semantic object IDs and access/interaction/collision/state contracts. It separates bakery, general shop and civic room functions; protects library content/reading privacy; and defines owner-controlled, optional plot boundaries and recoverable customization without committing to three simultaneous properties.


## 19. Detailed object inventory linkage — Batch 12

The [Detailed Object Inventory Batch 12 — Scenic Overlooks](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_12_SCENIC_OVERLOOKS.md) expands PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook into semantic object IDs and seating/camera/companion/environment contracts. Both remain non-learning leisure destinations with safe approach/return, optional autonomous companionship and solitude as the baseline.


## 20. Thirteen-batch object inventory coverage check

All 13 detailed object inventory batch files were re-fetched from the repository and scanned for semantic object IDs. The current scan found object-ID coverage for **56 of 56 candidate PLA anchors (PLA-001–PLA-056)** and no missing place IDs. This verifies that every candidate place has at least one detailed inventory object identifier in the batch set; it does not verify final object count, physical transforms, geometry, collision correctness, accessibility, asset licences, performance or implementation.

**Next:** review cross-batch naming/state consistency, reconcile objects with final place/route/resident/operations authority, then proceed to transforms, asset provenance and validation.


## 21. Semantic object ID uniqueness scan — 651 IDs

A repository re-fetch and strict scan of all 13 inventory batches found **651 unique semantic object IDs** and **zero duplicate IDs** under the documented PLA###-FAMILY-## pattern. Together with the 56/56 parent-place coverage scan, this confirms unique identifier presence in the current inventory documents. It does not validate object semantics, final counts, transforms or implementation.


## 22. Detailed object inventory linkage — Batch 13

The [Detailed Object Inventory Batch 13 — Cinema and Personal Theatre](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_13_CINEMA_AND_PERSONAL_THEATRE.md) expands PLA-056 into foyer, screening room, accessible seating, programme, private local player, system picker, selected-URI session, captions, audio, exit, restricted booth/staff, lighting and egress objects. Private playback is local-only by default; no media upload, content analytics, AI analysis, resident memory, public display or learning assessment is permitted.

## 23. Cinema privacy and playback boundary

The [Cinema and Personal Theatre Blueprint](EMERALD_VALLEY_CINEMA_AND_PERSONAL_THEATRE_BLUEPRINT.md) defines Android system-picker selection, least-privilege URI access, bounded temporary buffering, local playback, codec/device proof gates, interruption/revocation handling and explicit exclusion of shared screenings from initial scope. The feature remains a proposal pending product-owner and technical review.




## 24. Production metadata schema and audit gate

The 651 semantic object proposals are not yet production-ready records. Their current compact five-column tables capture ID, family/tier, access/physical contract, interaction/state intent and acceptance focus, but do not consistently provide individually queryable asset key, state owner, persistence, environmental response, LOD, accessibility alternative, provenance/licence and acceptance-test fields.

Use [Object Production Metadata Schema and Audit](EMERALD_VALLEY_OBJECT_PRODUCTION_METADATA_SCHEMA_AND_AUDIT.md) as the required promotion contract. Do not populate missing fields by guessing. Preserve all existing semantic IDs; expand records in controlled batches after the schema and controlled vocabularies are approved.
