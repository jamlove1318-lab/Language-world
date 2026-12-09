# Emerald Valley — Relative Coordinate Atlas and Route Network

**Status:** Integrated spatial atlas with adopted metric conversion; 56-place / 16-landscape / 23-route baseline  
**Coordinate system:** Normalized 0–1000 map plane, origin north-west; **1 atlas unit = 2 metres** for the authored 2,000 m × 2,000 m world envelope  
**Relationship:** Implements [Complete World Integration and Spatial Masterplan](EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md). Detailed metric footprints, terrain extents, building heights, route widths and visual treatment are governed by [Dimensioned World Layout and Placement Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md).  
**Important:** Atlas coordinates now convert to metric planning anchors; they are not survey coordinates or engine transforms. Use the dimensioned specification for the approved authored site envelopes and built-form dimensions.

---

## 1. How to use this atlas

- Treat each coordinate as a district, landmark or place-cluster anchor. Convert to metres by multiplying X and Y by 2; the world envelope is 2,000 m × 2,000 m.
- A building footprint may shift within its cluster to fit terrain, street frontage, sightlines, drainage and access.
- Routes are corridors with intermediate bends, not straight lines between pins.
- Public, private, staff-only, passenger and restricted areas must remain distinct.
- Neighbourhood boundaries are soft and overlapping; do not draw five rectangular districts.
- Maintain stable IDs in future content data. Display names can change without changing IDs.
- If a location moves, update this atlas and every dependent place/route/resident document together.

## 2. Macro landscape anchors

| ID | Landmark / landscape zone | X | Y | Relative elevation band | Notes |
|---|---|---:|---:|---|---|
| GEO-01 | Northern highland ridge | 500 | 55 | Very high | Dominant northern skyline |
| GEO-02 | Western upland shoulder | 220 | 120 | High | Woodland and trail approach |
| GEO-03 | Eastern upland shoulder | 790 | 130 | High | Forest/garden transition |
| GEO-04 | Upper watershed source | 410 | 170 | High | Freshwater begins in upland catchment |
| GEO-05 | Upper woodland clearing | 560 | 190 | High | Quiet nature destination |
| GEO-06 | Garden plateau | 720 | 260 | Mid-high | Orchard/nursery and sanctuary edge |
| GEO-07 | Western lower slope | 180 | 360 | Mid | Cassidy/Highland Edge transition |
| GEO-08 | Central village terrace | 500 | 480 | Mid-low | Main settlement platform |
| GEO-09 | Eastern culture terrace | 760 | 470 | Mid-low | Culture/learning quarter |
| GEO-10 | Brookside water corridor | 300 | 455 | Low-mid | Freshwater residential corridor |
| GEO-11 | Riverwalk reach | 640 | 650 | Low | Wider freshwater reach |
| GEO-12 | Lower estuary bend | 430 | 790 | Low | River widens toward harbour |
| GEO-13 | Navigable harbour basin | 300 | 850 | Sea level | Protected working inlet |
| GEO-14 | Coastal transition | 690 | 800 | Low | Countryside-to-coast approach |
| GEO-15 | Sheltered public bay | 820 | 900 | Sea level | Natural coast and beach |
| GEO-16 | Eastern coastal headland | 950 | 760 | Mid | Viewpoint/trail landmark |

## 3. Neighbourhood and civic place anchors

| ID | Place / cluster | X | Y | Neighbourhood | Access/depth target |
|---|---|---:|---:|---|---|
| PLA-001 | Village Green / Community Square | 500 | 500 | Old Village / Centre Lanes | A |
| PLA-002 | Café | 455 | 470 | Old Village / Centre Lanes | A |
| PLA-003 | Market Court / Market Street | 565 | 460 | Old Village / Centre Lanes | B |
| PLA-004 | Bakery / food counter | 445 | 535 | Old Village / Centre Lanes | B/C |
| PLA-005 | General shop | 555 | 545 | Old Village / Centre Lanes | B/C |
| PLA-006 | Community room / notice point | 610 | 515 | Old Village / Centre Lanes | B |
| PLA-007 | Old lane courtyard | 420 | 420 | Old Village / Centre Lanes | C |
| PLA-008 | Brookside bridge and landing | 285 | 420 | Brookside | C |
| PLA-009 | Brookside local green | 250 | 500 | Brookside | C |
| PLA-010 | Brookside shop-home cluster | 330 | 465 | Brookside | C |
| PLA-011 | Brookside stream path | 270 | 555 | Brookside | C |
| PLA-012 | Highland Edge homes | 335 | 300 | Highland Edge | C |
| PLA-013 | Highland Edge trailhead | 390 | 245 | Highland Edge | B/C |
| PLA-014 | Lower woodland lookout | 180 | 250 | Highland Edge | B |
| PLA-015 | Cassidy's home enclave | 180 | 330 | Separate Cassidy domain | Story-specific |
| PLA-016 | Cassidy's garden/approach | 205 | 300 | Separate Cassidy domain | Story-specific |
| PLA-017 | West residential lane cluster A | 145 | 540 | West Residential Lanes | C |
| PLA-018 | West residential lane cluster B | 230 | 625 | West Residential Lanes | C |
| PLA-019 | Shared residential green | 180 | 585 | West Residential Lanes | C |
| PLA-020 | Learner plot pocket A | 95 | 650 | Integrated residential area | Personal |
| PLA-021 | Learner plot pocket B | 250 | 710 | Integrated residential area | Personal |
| PLA-022 | Learner plot pocket C | 325 | 600 | Integrated residential area | Personal |
| PLA-023 | Garden/orchard lanes | 680 | 365 | Garden and Orchard Lanes | C |
| PLA-024 | Community orchard | 730 | 315 | Garden and Orchard Lanes | B/C |
| PLA-025 | Nursery / greenhouse cluster | 805 | 295 | Garden and Orchard Lanes | B |
| PLA-026 | Garden sanctuary | 760 | 225 | Garden and Orchard Lanes | B/A |
| PLA-027 | Library | 715 | 430 | Learning and Culture Quarter | A |
| PLA-028 | Museum / local archive | 805 | 425 | Learning and Culture Quarter | B |
| PLA-029 | Theatre / community performance venue | 790 | 520 | Learning and Culture Quarter | A/B |
| PLA-030 | Art/music/creative studio | 700 | 535 | Learning and Culture Quarter | B |
| PLA-031 | Makers' workshop / repair place | 755 | 575 | Learning and Culture Quarter | B |
| PLA-032 | Riverwalk main landing | 640 | 625 | Riverwalk / Riverside | A/B |
| PLA-033 | Riverwalk bridge | 565 | 680 | Riverwalk / Riverside | C |
| PLA-034 | Riverside outdoor activity lawn | 710 | 690 | Riverwalk / Riverside | B/C |
| PLA-035 | Station forecourt | 490 | 745 | Station and Travel Quarter | A |
| PLA-036 | Railway station | 490 | 785 | Station and Travel Quarter | A |
| PLA-037 | Bus/road interchange | 590 | 755 | Station and Travel Quarter | B |
| PLA-038 | Transport service yard | 555 | 820 | Station and Travel Quarter | C/Restricted |
| PLA-039 | Harbour public quay | 385 | 825 | Station and Harbour Quarter | B |
| PLA-040 | Passenger terminal / ship boarding | 335 | 865 | Harbour Quarter | A/Controlled |
| PLA-041 | Working docks / cargo zone | 235 | 875 | Harbour Quarter | Restricted |
| PLA-042 | Harbour workshop / stores | 280 | 925 | Harbour Quarter | C/Restricted |
| PLA-043 | Estuary public viewpoint | 465 | 785 | Lower Estuary | B |
| PLA-044 | Coastal approach trailhead | 690 | 785 | Coastal countryside | C |
| PLA-045 | Beach arrival / orientation point | 770 | 845 | Coastal region | B |
| PLA-046 | Main public beach | 825 | 900 | Coastal region | A |
| PLA-047 | Quiet shoreline | 920 | 900 | Coastal region | B/C |
| PLA-048 | Coastal nature area | 900 | 835 | Coastal region | B/C |
| PLA-049 | Headland viewpoint | 950 | 755 | Coastal region | B |
| PLA-050 | Coastal rest/shelter point | 735 | 875 | Coastal region | C |

**Access tiers:** A = anchor explorable; B = recurring explorable; C = exterior-active or focused access. Restricted areas remain non-public even if represented on the map. Candidate place names are descriptive labels, not final canon names.

## 4. Route network and waypoint corridors

These route corridors define required connections. Final paths should curve with terrain, buildings, water, sightlines and street frontage.

| Route ID | Corridor | Waypoint sequence (X,Y) | Character |
|---|---|---|---|
| RTE-01 | Village heart to Brookside | (500,500) → (420,485) → (350,470) → (285,420) | Mixed lane to stream bridge |
| RTE-02 | Brookside to upper watershed | (285,420) → (300,340) → (350,250) → (410,170) | Uphill stream path; accessible lower alternative |
| RTE-03 | Village heart to Highland Edge | (500,500) → (445,420) → (390,350) → (335,300) | Residential slope route |
| RTE-04 | Highland Edge to highlands | (335,300) → (390,245) → (450,170) → (500,55) | Trail network; difficulty-labelled branches |
| RTE-05 | Village heart to gardens | (500,500) → (585,445) → (660,390) → (730,315) | Planted residential/garden transition |
| RTE-06 | Gardens to sanctuary | (730,315) → (760,270) → (760,225) | Quiet garden path |
| RTE-07 | Village heart to culture quarter | (500,500) → (585,500) → (665,480) → (715,430) | Main pedestrian/cultural street |
| RTE-08 | Village heart to west homes | (500,500) → (405,535) → (300,575) → (180,585) | Residential lanes and pocket green |
| RTE-09 | Village heart to riverwalk | (500,500) → (565,550) → (620,595) → (640,625) | Lower village descent |
| RTE-10 | Riverwalk to lower estuary | (640,625) → (610,700) → (520,755) → (430,790) | Riverside/countryside corridor |
| RTE-11 | Village heart to station and bus/road interchange | (500,500) → (500,600) → (500,690) → (490,745) → (590,755) | Public pedestrian/passenger spine; S4 links station forecourt to interchange; vehicle access separately controlled |
| RTE-12 | Station to harbour | (490,785) → (430,820) → (385,845) → (335,865) | Passenger route; separated from cargo |
| RTE-13 | Harbour public quay to lower estuary viewpoint | (385,825) → (425,805) → (465,785) | Public waterfront promenade from PLA-039; bypasses passenger terminal and cargo zones |
| RTE-14 | Bus/road interchange to coast | (590,755) → (650,790) → (690,785) → (735,825) → (770,845) | Public countryside-to-coast route from PLA-037; connection via RTE-11-S4 |
| RTE-15 | Beach shoreline walk | (770,845) → (825,900) → (920,900) | Public beach path; route varies with tide/shore form |
| RTE-16 | Quiet shoreline to headland | (920,900) → (945,840) → (950,755) | Coastal trail from PLA-047 to PLA-049; main beach connects via RTE-15 |
| RTE-17 | Harbour public quay to coast (optional) | (385,825) → (500,850) → (620,850) → (735,825) | Public coastal link; never through restricted docks |

## 5. Waterway geometry logic

The freshwater corridor begins in the upper watershed near GEO-04, descends past Brookside and continues through the lower village riverwalk. It then curves toward the lower estuary and harbour basin. The channel gradually widens and the banks change as freshwater transitions to tidal/brackish estuary conditions. The navigable harbour occupies the lower protected reach. The sea bay lies beyond the estuary mouth.

The public beach sits on a separate shoreline of the sheltered bay. It is connected to the village by RTE-14; the main beach connects to quiet shoreline via RTE-15, then to the headland via RTE-16. It is not located inside the ship channel, cargo dock or boarding terminal.

## 6. Elevation and sightline rules

Use relative elevation bands rather than invented metre heights:
- Northern ridge: highest visible landform.
- Upper woodland/watershed: high, with streams descending.
- Highland Edge and garden plateau: mid-high terraces.
- Central village: stable buildable mid-low terrace.
- Brookside: low-mid stream corridor with flood-aware setbacks.
- Riverwalk/lower estuary: low valley floor.
- Harbour and sea: sea level.
- Beach: sea level with only modest natural rises unless final coastal form justifies dunes or headlands.

Important sightlines:
- The village square should reveal at least one recognizable highland landmark.
- The highland viewpoint should reveal the central village and water route.
- The culture quarter should remain visually connected to the square.
- The station should read as connected to the village rather than isolated.
- The harbour should show navigable water and the wider sea beyond.
- The beach should reveal a distinct horizon and coastal form.
- Trees/buildings must not accidentally block every landmark from the map overview.

## 7. Accessibility and collision requirements

- Routes include gradients and terrain classifications before implementation.
- Provide an accessible alternative around steep slopes, stairs, loose sand and narrow paths where feasible.
- Bridges have safe width, approach space, guard boundaries and clear collision.
- Shoreline access has safe limits and no required water entry.
- Restricted harbour areas have visible barriers and safe public bypasses.
- Building footprints, walls, furniture and major objects block traversal where physically expected.
- No apparent path should lead into an invisible wall without visual explanation.
- Camera collision and occlusion must preserve readable navigation.

## 8. Map authoring and change control

When creating the final map:
1. Place macro landform anchors first.
2. Establish watershed, river, estuary, harbour and sea before buildings.
3. Place neighbourhood anchors and primary routes.
4. Place anchor buildings and public spaces.
5. Fit housing grain, learner plots and secondary places.
6. Add local paths, bridges, pocket greens and service access.
7. Add elevation, drainage, sightlines and restricted boundaries.
8. Add resident homes/workplaces and schedule feasibility.
9. Validate accessible routes and all key journeys.
10. Export a map overview and neighbourhood detail maps with stable IDs.

A coordinate change must include a reason, impacted IDs, route checks, resident schedule checks, ecology checks and updated references. Never silently move a named place while leaving resident or route records stale.

## 9. Acceptance criteria

- Every major place in the integrated world plan has a coordinate anchor.
- Every neighbourhood connects to the village heart and at least one landscape/transport route.
- The water system is continuous from watershed to estuary and sea.
- The harbour is navigable and operationally separated from public areas.
- The beach is beyond the built village, on the sea bay, and reached by a public coastal route.
- No route requires passing through restricted cargo/ship operations.
- Elevation bands and sightlines are plausible.
- The learner can navigate the map in both axes and reach all public anchor destinations.
- Resident homes, workplaces and schedules can be placed without impossible travel.
- The coordinate system remains stable through asset and engine changes.

**This atlas establishes the stable placement anchors.** The [Dimensioned World Layout and Placement Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md) now supplies the authored metric design dimensions for all 56 places, 16 landscape envelopes and 23 route corridors. These are creative production dimensions, not a real-world survey, engineering certification, final engine mesh or implementation proof.


## 10. Supplemental civic, health and retail anchors — PLA-051–053

At this historical checkpoint, the original 50 place anchors remained unchanged and three civic/health/retail anchors extended the working atlas to 53 places:

| Place ID | Candidate place | X | Y | Neighbourhood relationship | Access intent |
|---|---|---:|---:|---|---|
| PLA-051 | Emerald Valley Community School | 610 | 355 | Civic/learning transition toward Garden and Culture Quarter | Public forecourt; controlled school interior and staff/student zones |
| PLA-052 | Emerald Valley General Hospital | 390 | 555 | Central-west civic/service edge, connected to village and station/road network | Public reception/outpatient; controlled clinical zones; dedicated ambulance access |
| PLA-053 | Emerald Valley Mall | 610 | 535 | Central/eastern mixed-use transition between village heart and culture quarter | Public mall; restricted tenant back-of-house/loading/service |

These are relative planning anchors, not surveyed sites, final footprints or building coordinates. The placements must be checked against terrain, drainage/flood exposure, noise, access, sightlines, residential privacy and the detailed 0–1000 map. Do not shift existing PLA anchors merely to make room; reconcile any conflict through an explicit change-impact review.

### 10.1 Supplemental route corridors

| Route ID | Corridor | Candidate waypoint sequence (X,Y) | Character |
|---|---|---|---|
| RTE-18 | Village heart ↔ Community School | (500,500) → (555,445) → (610,355) | Public pedestrian route with safe school forecourt and controlled pickup/drop-off |
| RTE-19 | Village heart / station-road network ↔ General Hospital | (500,500) → (450,530) → (390,555) | Public access plus separately controlled ambulance/service approach |
| RTE-20 | Village heart ↔ Emerald Valley Mall | (500,500) → (555,515) → (610,535) | Public pedestrian/transit frontage plus separate loading/service access |

The waypoint sequences are conceptual only. RTE-19 requires an emergency vehicle envelope and turning access; RTE-18 requires safeguarding and safe arrival/departure design; RTE-20 requires separation of public circulation from loading and waste operations. None is engineered, surveyed or certified.

At this historical checkpoint, the atlas contained **53 candidate PLA anchors and 20 proposed route corridors** (the original 50/17 plus these three/three). This is superseded by the current 56/16/23 baseline; see the latest integration reconciliation. The original 16 GEO macro-landscape anchors remain unchanged.


## 11. Supplemental scenic relaxation anchors — PLA-054–055

At this historical checkpoint, the 53-place baseline was preserved and two dedicated non-learning scenic destinations extended the atlas to **55 candidate PLA anchors**. The current 56-place/23-route baseline is in section 12:

| Place ID | Candidate place | X | Y | Neighbourhood / landscape relationship | Access intent |
|---|---|---:|---:|---|---|
| PLA-054 | Highridge Valley Overlook | 500 | 105 | Northern highland ridge (GEO-01), inward-facing panorama across the valley | Public scenic rest destination; trail difficulty and safe return route must be validated |
| PLA-055 | Ocean Crown Overlook | 900 | 735 | Elevated eastern coastal shoulder near GEO-16; ocean-facing and separate from PLA-049 | Public scenic rest destination; safe coastal upland route, weather and edge controls |

These are provisional relative anchors, not surveyed terrain or final footprints. PLA-054 is an inward-looking valley panorama; PLA-055 is an outward-looking sea-horizon destination. PLA-055 must not duplicate PLA-049 Headland Viewpoint: PLA-049 remains a trail-facing viewpoint/route landmark, while PLA-055 receives its own seating, rest experience and ocean-facing camera anchors.

### 11.1 Supplemental scenic route corridors

| Route ID | Corridor | Candidate waypoint sequence (X,Y) | Character |
|---|---|---|---|
| RTE-21 | Highland Edge trail network ↔ Highridge Valley Overlook | (390,245) → (430,190) → (500,105) | Scenic uphill trail; grade-labelled, with a validated safe return and lower/accessible alternative if feasible |
| RTE-22 | Coastal approach/headland trail network ↔ Ocean Crown Overlook | (690,785) → (790,760) → (900,735) | Ocean-facing upland approach; never through harbour cargo or unsafe cliff-edge shortcuts |

The new viewpoints have no lessons, quizzes, language objectives, assessment, rewards, chores or progression requirements. Learners may sit, look, listen and leave. Cassidy or any eligible resident may be invited; invitations are optional and governed by each character's autonomy, schedule and route availability.

**Historical working atlas at this checkpoint:** 55 candidate PLA anchors, 16 GEO macro-landscape anchors and 22 proposed RTE corridors; superseded by the current 56/16/23 baseline in section 12. The original 50/16/17 baseline and the school/hospital/mall additions remain intact.


## 12. Supplemental cultural destination and route — PLA-056 / RTE-23

The candidate place portfolio now extends to **56 PLA anchors**. PLA-056 is proposed for the Learning and Culture Quarter at provisional relative anchor **(755,480)**, near the culture/performance cluster but distinct from PLA-029 Theatre. This is a planning point only; test the actual footprint, sightlines, street frontage, pedestrian flows, resident homes, mall adjacency and route topology before retaining it.

| Place ID | Candidate place | X | Y | Neighbourhood / landscape relationship | Access intent |
|---|---|---:|---:|---|---|
| PLA-056 | Emerald Valley Cinema and Personal Theatre | 755 | 480 | Learning and Culture Quarter; separate cinema identity near the performance/culture cluster | Public foyer and screening rooms; restricted staff/projection spaces |

| Route ID | Corridor | Candidate waypoint sequence (X,Y) | Character |
|---|---|---|---|
| RTE-23 | Culture-quarter public street / PLA-027 Library approach ↔ PLA-056 Cinema | (715,430) → (735,455) → (755,480) | Public pedestrian route from the RTE-07 culture-quarter network; continuous accessible approach to be tested; no staff/service shortcut |

RTE-23 must connect to the public street network without crossing private interiors, the theatre's backstage, museum restricted archive, creative studio work areas, or mall loading/back-of-house. Route width, grades, crossings, lighting, egress and accessible alternatives remain unvalidated.

**Expanded working atlas:** 56 candidate PLA anchors, 16 GEO macro-landscape anchors and 23 proposed RTE corridors. Coordinates are relative planning anchors, not metres or final terrain.
