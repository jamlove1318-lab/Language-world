# Emerald Valley — Route Segment and Access-Class Register

**Status:** First-pass access and movement reconciliation; proposed design controls, not surveyed or technically validated routes  
**Scope:** Convert the current 23 relative-atlas route corridors (RTE-01–17 base network plus RTE-18–23 supplementary corridors) into reviewable movement segments, access classes, user groups, operational boundaries and validation obligations.  
**Authority:** The Relative Coordinate Atlas remains the source for provisional corridor waypoints. Place dossiers remain the source for local place access. This register reconciles their intended relationship; it does not silently move anchors or certify geometry.  
**No implementation authorization:** This is a blueprint document only.

## 1. Why this register is required

The original base register describes 17 route corridors; the current atlas has 23 after civic, scenic and cinema additions. A corridor label such as “mixed lane”, “public waterfront promenade” or “passenger route” is not sufficient to determine who may traverse each segment. The same continuous-looking path can change access class at a neighbourhood edge, station threshold, harbour gate, habitat boundary or private-home approach.

This register makes those transitions explicit. It prevents:
- Public pedestrian shortcuts through cargo, workshop, service-yard or other controlled operational spaces.
- Private residential and Cassidy-domain paths being treated as public through-routes.
- Passenger routes being merged with freight circulation.
- A route being described as accessible merely because it exists on the map.
- Residents being assigned routines that require unauthorized access or impossible travel.
- Learner-owned plots becoming mandatory circulation or curriculum gates.

## 2. Access-class vocabulary

| Code | Class | Meaning and default rule |
|---|---|---|
| PUB-WALK | Public pedestrian | Open public walking route, subject to local hours, weather, closures and safety notices. |
| PUB-ROLL | Public accessible movement | Public route intended to support step-free/rollable movement where terrain and engineering can validate it. Do not apply by assumption. |
| PUB-VEH | Public vehicle corridor | Public road or shared vehicle route; pedestrian separation and crossing design required. |
| PASSENGER | Passenger circulation | Public-facing station, terminal or boarding circulation; service state and ticket/boarding rules are authored separately. |
| RES-LOCAL | Residential local access | Neighbourhood access for residents and invited visitors; not a guaranteed public shortcut through private frontage. |
| PRIVATE | Private household / personal domain | Owner/resident-controlled space. Entry only by explicit invitation or authored story permission. |
| STAFF | Staff-only | Authorized service personnel and approved maintenance access; not general learner circulation. |
| RESTRICTED | Controlled operations | Cargo, transport yards, workshops, plant, loading and safety-controlled operations. No public traversal. |
| HABITAT | Sensitive habitat | Conservation-sensitive area; access only on explicitly designated and validated paths, potentially limited or closed. |
| TRAIL | Managed outdoor trail | Waymarked outdoor route with difficulty, conditions, weather and safe-return information. Not assumed universally accessible. |
| WATER-EDGE | Water-adjacent public access | Public path/viewing access with barriers, setbacks or edge treatments determined by safety review; never implies entry into water. |

A segment can have a primary class plus a conditional overlay (for example, PUB-WALK with a HABITAT edge restriction). A path's visual continuity must never override its access class.

## 3. Global movement rules

1. Every route segment must have a stable segment ID, start/end anchors, access class, permitted user groups, prohibited movement, operating condition, accessibility evidence, closure behavior and owner.
2. Route class is not inferred from a nearby place's class. A public quay does not make adjacent working docks public.
3. Resident access and learner access are separate permissions. A resident may have STAFF or RESTRICTED access due to an authored job; the learner does not inherit it.
4. Core residents may traverse only routes consistent with their role, schedule and permission. No character may teleport across a controlled boundary to satisfy a scene.
5. Cassidy's home enclave remains PRIVATE / story-controlled. Its approach does not become a public shortcut.
6. Learner plot pockets are optional destinations. Their internal paths must not be required to reach public services or curriculum.
7. Accessible alternatives must be designed as actual connected routes, not merely described as “available”. Grade, surface, width, turning, rest, crossings and weather performance require validation.
8. Route closure must preserve a clear safe state and a recoverable alternative where possible. A closure must never strand the learner or make core learning missable.
9. Vehicle, rail and vessel movement requires distinct operational rules. A road, rail track, berth or ship channel is not a pedestrian path.
10. Coordinates are relative planning values on a 0–1000 map plane, not surveyed distances, grades, widths or engineering measurements.

## 4. Route-by-route segment register

Segment labels below are stable proposed IDs derived from the existing RTE corridor IDs. Their endpoints follow the atlas waypoint order. Where a waypoint lacks a named place anchor, it remains a provisional route node requiring terrain and place-register reconciliation.

### RTE-01 — Village heart to Brookside

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-01-S1 | (500,500) → (420,485) | PUB-WALK / PUB-ROLL candidate | Main village-to-west/northwest pedestrian link; verify frontage, crossings and step-free continuity. |
| RTE-01-S2 | (420,485) → (350,470) | RES-LOCAL with PUB-WALK connection | Transition through mixed residential/shop-home fabric; no passage through private interiors or courtyards unless explicitly public. |
| RTE-01-S3 | (350,470) → (285,420) | PUB-WALK / WATER-EDGE candidate | Brookside approach and bridge landing; verify stream-edge setback, flood response and bridge access. |

**Required checks:** Distinguish PLA-008 bridge/landing from the route leading to it; do not turn the stream corridor into a navigable water route. Any PUB-ROLL designation awaits slope/surface/bridge review.

### RTE-02 — Brookside to upper watershed

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-02-S1 | (285,420) → (300,340) | TRAIL / PUB-WALK | Lower uphill stream path; protect water edge and provide clear route condition information. |
| RTE-02-S2 | (300,340) → (350,250) | TRAIL | Increasingly rural/woodland route; grade and weather difficulty must be explicit. |
| RTE-02-S3 | (350,250) → (410,170) | TRAIL / HABITAT overlay candidate | Watershed transition; sensitive habitat access requires ecological review and designated path boundaries. |

**Required checks:** The atlas mentions an accessible lower alternative, but no separately anchored route currently defines it. Do not claim that alternative exists until it is mapped, connected and validated. Upper watershed access may be limited by weather or conservation rules.

### RTE-03 — Village heart to Highland Edge

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-03-S1 | (500,500) → (445,420) | PUB-WALK / PUB-ROLL candidate | Main village-to-edge connector; verify crossings and gradient. |
| RTE-03-S2 | (445,420) → (390,350) | RES-LOCAL / PUB-WALK | Residential transition; preserve home privacy and avoid cutting through private gardens. |
| RTE-03-S3 | (390,350) → (335,300) | PUB-WALK / TRAIL | Highland Edge approach; grade, drainage and weather exposure require review. |

**Required checks:** Keep residential streets distinct from private driveways and home interiors. This is a village connector, not a shortcut through Cassidy's enclave.

### RTE-04 — Highland Edge to highlands

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-04-S1 | (335,300) → (390,245) | TRAIL | Edge-to-foothill path; difficulty and return route information required. |
| RTE-04-S2 | (390,245) → (450,170) | TRAIL / HABITAT overlay candidate | Woodland/highland transition; route may be seasonally restricted. |
| RTE-04-S3 | (450,170) → (500,55) | TRAIL / HABITAT overlay candidate | Upper highland route; no universal access promise; weather and ecology govern availability. |

**Required checks:** Do not imply a summit, ranger facility or destination building unless separately registered. A highland trail closure must not block any required learning.

### RTE-05 — Village heart to gardens

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-05-S1 | (500,500) → (585,445) | PUB-WALK / PUB-ROLL candidate | Public cultural/eastern street connection; pedestrian priority. |
| RTE-05-S2 | (585,445) → (660,390) | PUB-WALK / RES-LOCAL | Transition through garden-lane residential fabric; no private yard cut-through. |
| RTE-05-S3 | (660,390) → (730,315) | PUB-WALK | Public approach to orchard/growing destinations; work areas remain separately controlled. |

**Required checks:** Public visitor access to PLA-024/025 must be separated from staff cultivation, storage and service areas. Orchard access must respect seasonal work and ecological constraints.

### RTE-06 — Gardens to sanctuary

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-06-S1 | (730,315) → (760,270) | PUB-WALK / TRAIL | Quiet garden approach; preserve calm use and avoid service traffic. |
| RTE-06-S2 | (760,270) → (760,225) | HABITAT / PUB-WALK on designated path only | Sanctuary entry is limited to explicitly marked visitor paths; sensitive habitat is not free-roam terrain. |

**Required checks:** PLA-026 public access, quiet zones, habitat buffers, seasonal closures and maintenance access must be separately authored. No off-path exploration promise.

### RTE-07 — Village heart to culture quarter

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-07-S1 | (500,500) → (585,500) | PUB-WALK / PUB-ROLL candidate | Main pedestrian cultural street; legible wayfinding and safe crossings. |
| RTE-07-S2 | (585,500) → (665,480) | PUB-WALK | Public street serving cultural destinations; event crowd management may alter capacity. |
| RTE-07-S3 | (665,480) → (715,430) | PUB-WALK | Public approach to library/museum area; quiet frontage and accessible entrance obligations. |

**Required checks:** Venue interiors and backstage/workshop areas are not implied public by street access. Event queues must not block ordinary route access.

### RTE-08 — Village heart to west homes

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-08-S1 | (500,500) → (405,535) | PUB-WALK / PUB-ROLL candidate | Public connector into west residential lanes. |
| RTE-08-S2 | (405,535) → (300,575) | RES-LOCAL / PUB-WALK | Neighbourhood streets; respect household privacy and low-speed local movement. |
| RTE-08-S3 | (300,575) → (180,585) | RES-LOCAL | Local access to residential green and homes; no automatic right to enter private courtyards. |

**Required checks:** Learner plot pockets PLA-020/021/022 must be reached by optional branches from legitimate public/local streets. Plot access is not a required route or curriculum dependency.

### RTE-09 — Village heart to riverwalk

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-09-S1 | (500,500) → (565,550) | PUB-WALK / PUB-ROLL candidate | Public descent toward lower village; verify gradient and drainage. |
| RTE-09-S2 | (565,550) → (620,595) | PUB-WALK / WATER-EDGE candidate | River approach; maintain safe setbacks and clear crossings. |
| RTE-09-S3 | (620,595) → (640,625) | PUB-WALK / WATER-EDGE | Riverwalk landing access; no unprotected direct water entry. |

**Required checks:** Riverwalk is public recreation, not a vehicle route or an implied water-transport boarding point. Flood/high-water state must be authored.

### RTE-10 — Riverwalk to lower estuary

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-10-S1 | (640,625) → (610,700) | PUB-WALK / TRAIL | Riverside-to-countryside transition; water-edge controls and flood closure logic. |
| RTE-10-S2 | (610,700) → (520,755) | TRAIL / PUB-WALK | Lower estuary approach; confirm terrain, public access and ecological buffers. |
| RTE-10-S3 | (520,755) → (430,790) | PUB-WALK / WATER-EDGE | Public connection toward estuary viewpoint; keep clear of working harbour operations. |

**Required checks:** Route must not be interpreted as a route through cargo areas. Hydrology, tidal influence, erosion, floodplain and safe high-water bypass remain unresolved.

### RTE-11 — Village heart to station and bus/road interchange

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-11-S1 | (500,500) → (500,600) | PUB-WALK / PUB-ROLL candidate | Main public route south from village centre. |
| RTE-11-S2 | (500,600) → (500,690) | PUB-WALK with PUB-VEH crossings as needed | Mixed transport approach; pedestrian continuity and crossing priority must be explicit. |
| RTE-11-S3 | (500,690) → (490,745) | PUB-WALK / PASSENGER approach | Station forecourt approach; keep vehicle drop-off and pedestrian arrival distinct. |
| RTE-11-S4 | (490,745) → (590,755) | PUB-WALK / PUB-ROLL candidate | Public pedestrian connector from PLA-035 Station Forecourt to PLA-037 Bus/Road Interchange; any road crossing/vehicle movement is separately controlled and must be mapped. |

**Required checks:** Treat RTE-11 as a public pedestrian/passenger approach by default. No general vehicle permission is implied; any bus, taxi, drop-off or service lane must be separately mapped, access-classified and crossed safely. The new S4 closes the conceptual connection to PLA-037, but junction geometry and crossing priority remain unvalidated.

### RTE-12 — Station to harbour passenger link

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-12-S1 | (490,785) → (430,820) | PUB-WALK / PASSENGER | Public passenger route from station quarter toward harbour. |
| RTE-12-S2 | (430,820) → (385,845) | PASSENGER / PUB-WALK | Public waterfront approach; signage and passenger wayfinding required. |
| RTE-12-S3 | (385,845) → (335,865) | PASSENGER | Arrival at PLA-040 passenger terminal; boarding access is controlled by authored service state. |

**Required checks:** The route must remain physically and visually separate from PLA-041 working docks and PLA-042 harbour workshop/stores. Passenger access must not pass through loading areas.

### RTE-13 — Harbour public quay to lower estuary viewpoint

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-13-S1 | (385,825) → (425,805) | PUB-WALK / WATER-EDGE | Begins at PLA-039 Harbour Public Quay; remain on the public waterfront side and bypass PLA-040 terminal gates and all cargo/service zones. |
| RTE-13-S2 | (425,805) → (465,785) | PUB-WALK / WATER-EDGE | Public waterfront promenade to PLA-043 Estuary Viewpoint; safe edge treatment and clear public boundary. |

**Topology clarification:** RTE-13 now begins at PLA-039 Harbour Public Quay, not PLA-040 Passenger Terminal. It is a public promenade and does not enter the controlled passenger terminal, boarding gates, cargo or service areas. Exact alignment, edge protection and accessible continuity remain open for survey/review.

### RTE-14 — Bus/road interchange to coast

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-14-S1 | (590,755) → (650,790) | PUB-WALK / PUB-ROLL candidate | Public road/footpath departure from station/road interchange area; exact start connection requires confirmation. |
| RTE-14-S2 | (650,790) → (690,785) | PUB-WALK / TRAIL | Countryside transition; keep farm/service access distinct if later introduced. |
| RTE-14-S3 | (690,785) → (735,825) | TRAIL / PUB-WALK | Coastal approach; wayfinding, weather and safe-return information. |
| RTE-14-S4 | (735,825) → (770,845) | PUB-WALK | Beach arrival approach; public access ends at designated arrival and managed beach entrances. |

**Topology clarification:** RTE-14 begins at PLA-037 Bus/Road Interchange. Candidate public pedestrian continuity from PLA-035 Station Forecourt to PLA-037 is now explicit as RTE-11-S4. The exact junction, crossings, road/vehicle separation and coastal access remain unvalidated. No private coastal property crossing is implied.

### RTE-15 — Beach shoreline walk

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-15-S1 | (770,845) → (825,900) | PUB-WALK / WATER-EDGE | Designated route from beach arrival to main beach; route must not cross unstable or unsafe shoreline. |
| RTE-15-S2 | (825,900) → (920,900) | PUB-WALK with HABITAT overlay | Shoreline connection toward quiet shoreline; tide, erosion, weather and habitat conditions may close or redirect access. |

**Required checks:** Do not promise continuous beach walking at every tide or weather state. The route must preserve separation between main public beach activity and sensitive coastal habitat.

### RTE-16 — Quiet shoreline to headland

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-16-S1 | (920,900) → (945,840) | TRAIL / HABITAT overlay candidate | Coastal trail from quiet-shoreline area; use designated path only. |
| RTE-16-S2 | (945,840) → (950,755) | TRAIL | Headland ascent; difficulty, exposure, wind/weather and return route must be communicated. |

**Topology clarification:** RTE-15 connects PLA-046 Main Public Beach to PLA-047 Quiet Shoreline; RTE-16 then continues from PLA-047 to PLA-049 Headland Viewpoint. No direct main-beach-to-headland shortcut is assumed. Any future direct branch requires a separate route proposal and safety review.

### RTE-17 — Harbour public quay to coast (optional)

| Segment | Provisional waypoint span | Proposed class | Access and boundary rule |
|---|---|---|---|
| RTE-17-S1 | (385,825) → (500,850) | PUB-WALK / WATER-EDGE | Public coastal link from the quay area; confirm it begins outside terminal/cargo security. |
| RTE-17-S2 | (500,850) → (620,850) | PUB-WALK / TRAIL | Public shoreline/countryside corridor; confirm land ownership, habitat and erosion constraints. |
| RTE-17-S3 | (620,850) → (735,825) | PUB-WALK / TRAIL | Connect to coastal approach; maintain separation from service roads and restricted docks. |

**Required checks:** RTE-17 is optional and must never be the only route to the beach or a required learning destination. It must not cross PLA-041 or PLA-042, even if a visually direct line would be shorter.

## 5. Critical access boundaries that must survive every map revision

### 5.1 Harbour and transport
- PLA-039 Harbour Public Quay: public-facing space, subject to local operational boundaries.
- PLA-040 Passenger Terminal: passenger circulation only in authorized areas; boarding is a distinct controlled state.
- PLA-041 Working Docks / Cargo Zone: RESTRICTED; no learner public traversal.
- PLA-042 Harbour Workshop / Stores: STAFF / RESTRICTED; no public shortcut or casual interior access.
- PLA-038 Transport Service Yard: STAFF / RESTRICTED; not a public transit plaza.
- PLA-036 Railway Station: public passenger areas separated from staff/track/service areas.
- Passenger and cargo movement must never share an uncontrolled corridor.

### 5.2 Homes and personal domains
- PLA-015 Cassidy's Home Enclave and PLA-016 Cassidy's Garden/Approach: PRIVATE / story-controlled. No public through-route.
- Ordinary resident homes: PRIVATE interiors; exterior streets may be PUB-WALK or RES-LOCAL as authored.
- Shop-home buildings: public commercial frontage does not authorize entry to the residential portion.
- Learner plots PLA-020/021/022: optional PRIVATE learner property, not a public shortcut or required learning gate.

### 5.3 Nature and water
- PLA-026 Garden Sanctuary and PLA-048 Coastal Nature Area: designated access only; HABITAT overlays require ecological review.
- PLA-047 Quiet Shoreline: public access only on safe designated routes; sensitive habitat may constrain use.
- Streams, river, estuary, harbour and sea are not traversable footpaths. Water entry and vessel routes require separate systems.
- High water, storm, erosion, wildfire or other environmental closures must use authored states and safe alternatives; specific hazards require world-profile review.

## 6. Resident movement and assignment implications

Before any core resident receives a home/work/social schedule, the assignment must include:
- Home anchor and privacy class.
- Work anchor and staff/public access permissions.
- Each recurring social destination and its access class.
- Route segment sequence between routine destinations.
- Plausible travel duration based on later validated geometry and movement speed.
- Schedule windows with travel buffers, rest and personal time.
- Fallback destination or valid unavailable state for route closure.
- Explicit confirmation that no route crosses a restricted or private boundary without permission.

Optional learner-selected social-presence slots are not job assignments. They may only be offered when both the resident's authored routine and the place's access class permit the visit. They cannot move a specialist into an incompatible workplace, create simultaneous presence, or override rest/privacy.

## 7. Route validation checklist

For each segment, reviewers must eventually verify:
- [ ] Exact start/end node and continuity with adjoining segments.
- [ ] Physical terrain, slope, width, surface, drainage and collision.
- [ ] Public/private/staff/restricted access and visible boundary treatment.
- [ ] Accessible route or honest limitation and alternative, where feasible.
- [ ] Pedestrian/vehicle/passenger/freight conflict separation.
- [ ] Water-edge, tide, flood, erosion, weather and habitat constraints as applicable.
- [ ] Day/night lighting, wayfinding, rest points and safe return.
- [ ] Place entrances, operating states, closures and fallback behavior.
- [ ] Resident route feasibility and schedule buffers.
- [ ] Android camera, navigation, streaming and performance.
- [ ] Required learning access remains available independently of optional routes.
- [ ] Map, dossier, route, resident and operations documents updated together after changes.

## 8. Reconciliation findings and open issues

The first pass identifies the following concrete issues to resolve before route geometry can be locked:

1. **RTE-13 origin clarified:** RTE-13 now begins at PLA-039 Harbour Public Quay and explicitly bypasses PLA-040 Passenger Terminal. Survey and public/restricted boundary validation remain open.
2. **RTE-14 junction proposed:** RTE-11-S4 now connects PLA-035 Station Forecourt to PLA-037 Bus/Road Interchange, the origin of RTE-14. Exact junction geometry and crossings remain open.
3. **RTE-16 naming clarified:** RTE-15 connects the main beach to quiet shoreline; RTE-16 continues from quiet shoreline to headland. A direct beach-headland branch is intentionally not assumed.
4. **RTE-02 accessible alternative:** the atlas mentions one but does not define its waypoints, length, access or connection.
5. **RTE-17 public boundary:** the optional coastal link must be confirmed outside terminal, cargo and workshop security boundaries.
6. **RTE-11 vehicle boundary:** it is a public pedestrian/passenger approach by default. Any vehicle lane, bus/taxi/drop-off or service movement must be separately mapped and approved; no end-to-end road permission is implied.
7. **PUB-ROLL claims:** candidate accessible routes are not validated; grade, surface, widths, crossings and turning space remain unknown.
8. **GEO / hydrology dependencies:** water-edge route setbacks, flood bypasses, tidal shoreline changes and habitat buffers require environmental review.
9. **RTE-19/20 vehicle approaches:** the public pedestrian approaches have provisional waypoints, but the separate hospital ambulance and mall loading/service approaches have no numeric alignment. They must be separately sited and checked against public circulation and emergency/service operations.

These are not reasons to abandon the current layout. They are explicit design questions so the layout can be improved without hiding uncertainty.

## 9. Acceptance criteria for the next route gate

The route/access layer can advance to geometry review when:
- All 23 RTE corridors have stable segment identities and proposed access classes, including supplemental RTE-18–23.
- Every public-to-private or public-to-restricted transition is explicit.
- Passenger and cargo routes are separated.
- Cassidy's enclave and learner plots remain protected.
- Accessible-route claims are evidence-based.
- Remaining issues in Section 8 are resolved or explicitly deferred with safe, coherent alternatives.
- Resident assignment feasibility can be checked against route permissions.
- The atlas, place register, dossiers and this register agree on route IDs and boundaries.

**Current conclusion:** all 23 corridors have a first-pass access-class proposal: RTE-01–17 have route-by-route segment narratives; RTE-18–23 have supplemental segment tables (including separate emergency/service legs where needed). None is certified as surveyed, engineered, accessible, safe under all conditions or ready for implementation. Route geometry and owner approval remain open.

## 10. Related documents

- [Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md)
- [Complete Geographic Masterplan](EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md)
- [Current 56 Place / 16 Landscape / 23 Route Integration Reconciliation](EMERALD_VALLEY_56_PLACE_16_LANDSCAPE_23_ROUTE_INTEGRATION_RECONCILIATION.md)
- [Canonical Place Register](EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md)
- [Resident-to-Place Coverage Plan](EMERALD_VALLEY_RESIDENT_TO_PLACE_COVERAGE_PLAN.md)
- [Resident Roster and Household Masterplan](EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md)
- [Living Calendar and Place Operations Masterplan](EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md)
- [Street and Transport Network](EMERALD_VALLEY_STREET_AND_TRANSPORT_NETWORK.md)
- [Natural World and Ecology](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md)
- [Canonical Place Dossiers, Volume 5](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_5.md)
- [Canonical Place Dossiers, Volume 6](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_6.md)


## 11. Supplemental route proposals — RTE-18–RTE-20

Three new place anchors require three additional route corridors. These are conceptual first-pass proposals only; they are not surveyed or engineered.

| Route | Segment proposal | From → to | Proposed access class | Key controls |
|---|---|---|---|---|
| RTE-18 | RTE-18-S01 | Village heart (500,500) → civic transition node (555,445) | Public pedestrian; candidate accessible | Keep a clear through-route, safe crossing and readable school direction; no student/staff access implied. |
| RTE-18 | RTE-18-S02 | Civic transition node (555,445) → PLA-051 school forecourt (610,355) | Public pedestrian up to controlled school threshold | Step-free approach, safe crossing, supervised arrival; any pickup/drop-off lane is separately mapped and must not cross the pedestrian clear route. |
| RTE-19 | RTE-19-S01 | Village heart (500,500) → west civic transition (450,530) → PLA-052 hospital public entrance (390,555) | Public pedestrian / candidate accessible | Clear wayfinding, separated drop-off, accessible approach and emergency egress; confirm exact junction and frontage geometry. |
| RTE-19 | RTE-19-S02 | Approved vehicle network → PLA-052 ambulance entrance | Emergency/service vehicle; controlled | Dedicated turning/clearance envelope; no public pedestrian conflict; never used as a shortcut |
| RTE-20 | RTE-20-S01 | Village heart (500,500) → mixed-use transition (555,515) → PLA-053 mall entrance (610,535) | Public pedestrian / candidate accessible | Capacity, crossings, accessible circulation and public transport connection; confirm the close relationship to PLA-006 before footprint lock. |
| RTE-20 | RTE-20-S02 | Approved service road → PLA-053 loading/service entrance | Staff/service vehicle; restricted at destination | Separate from atrium, public forecourt, school and hospital access |

### 11.1 New route validation dependencies
- Confirm route origins, destination nodes and junctions to existing RTE corridors.
- Validate school arrival/departure and safeguarding boundaries.
- Validate hospital emergency vehicle access, turning, clear width, response approach and pedestrian separation with appropriate specialists.
- Validate mall loading/waste access separately from visitor routes.
- Check slopes, surfaces, drainage, flood risk, crossings, accessible alternatives, lighting and Android navigation.
- Do not claim an accessible or emergency-ready route until geometry and safety review is complete.

**Expanded route proposal:** 20 corridors (the original 17 plus RTE-18–20). The original eight route issues remain open; these additions do not resolve them.


## 12. Supplemental scenic route proposals — RTE-21–RTE-22

Two additional public scenic routes serve the new relaxation destinations. Both are conceptual proposals; no route is surveyed, engineered or certified.

| Route | Segment proposal | From → to | Proposed access class | Key controls |
|---|---|---|---|---|
| RTE-21 | RTE-21-S01 | PLA-013 Highland Edge Trailhead (390,245) → upper trail transition (430,190) | Public managed trail; grade/difficulty labelled | Trail difficulty, drainage, habitat boundary, safe passing/rest locations and weather closure. |
| RTE-21 | RTE-21-S02 | Upper trail transition (430,190) → PLA-054 Highridge Valley Overlook (500,105) | Public managed trail; controlled viewpoint arrival | Safe edge/setback, clear return route, rest points and lower/accessible alternative if feasible. |
| RTE-22 | RTE-22-S01 | PLA-044 Coastal Approach Trailhead (690,785) → coastal upland transition (790,760) | Public managed coastal trail; controlled | Wind/weather exposure, habitat boundary, safe passing and no harbour cargo access. |
| RTE-22 | RTE-22-S02 | Coastal upland transition (790,760) → PLA-055 Ocean Crown Overlook (900,735) | Public managed coastal trail; controlled lookout | Edge protection, safe return, weather closure and no unsafe headland shortcut. |

### 12.1 Scenic route rules
- Neither route may be represented as universally accessible until slope, surface, turning space, rest intervals and destination access are validated.
- Where the upper trail is not accessible, evaluate a lower scenic rest point with a comparable view; do not label an inaccessible route accessible.
- No cliff climbing, unsafe shortcuts, water entry or route through restricted harbour operations.
- Weather closure must preserve a safe return path and offer a clear alternative destination where available.
- Seat/view anchors, companion positions and camera framing must not obstruct route clearance.
- These routes lead to leisure destinations only; they do not carry learning or progression obligations.

**Historical route proposal at this checkpoint:** 22 corridors (original 17 + school/hospital/mall RTE-18–20 + scenic RTE-21–22). The current 23-corridor baseline is in section 13; some earlier topology ambiguities have since been clarified.


## 13. Supplemental cinema route proposal — RTE-23

| Route | Segment proposal | From → to | Proposed access class | Key controls |
|---|---|---|---|---|
| RTE-23 | RTE-23-S01 | RTE-07 culture-quarter public street / PLA-027 Library approach (715,430) → culture-quarter junction (735,455) | Public pedestrian; candidate accessible | Maintain continuity from the public cultural street; no library back-of-house or staff-only crossing. |
| RTE-23 | RTE-23-S02 | Culture-quarter junction (735,455) → PLA-056 Cinema and Personal Theatre (755,480) | Public pedestrian; candidate accessible route | Clear public foyer approach, measured width/grade/turning space, lighting and safe return; no backstage, archive, studio workroom, mall loading or staff-only shortcut. |

### 13.1 Cinema access and egress rules
- The route serves the public foyer, not the projection booth, staff room, storage or service entrance.
- Public entry and screening-room routes must preserve accessible circulation, companion seating access and clear emergency egress.
- Cinema darkness and house-light states must never conceal route edges, aisle clearance or exit signs.
- No route or access state implies fire/egress certification; specialist review and measured design are mandatory.

**Current route proposal:** 23 corridors (RTE-01–17 base network + RTE-18–20 civic additions + RTE-21–22 scenic routes + RTE-23 cinema). Supplemental RTE-18, RTE-21, RTE-22 and RTE-23 now have two conceptual segment rows each; all remain unvalidated. RTE-13, RTE-14 and RTE-16 naming/topology have been clarified; remaining route validation issues are listed in Section 8.
