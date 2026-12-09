# Emerald Valley — Detailed Object Inventory, Batch 06: Transport and Harbour Operations

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-037 Bus/Road Interchange; PLA-038 Transport Service Yard; PLA-039 Harbour Public Quay; PLA-040 Passenger Terminal/Ship Boarding; PLA-041 Working Docks/Cargo Zone; PLA-042 Harbour Workshop/Stores.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volume 5; Complete Geographic/Spatial Masterplans; Route Segment and Access-Class Register; transport/coastal plans; Living Calendar and Place Operations; Interactive Objects and Physical Environment Blueprint.  
**Boundary:** logical object IDs and behaviour contracts only. No vehicle fleet, timetable, fare, vessel route, cargo manifest, engineering dimension, capacity or safety certification is asserted.

## 1. Shared object contract

Every production object must carry stable ID, parent PLA ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static; T1 ambient/state; T2 explicit inspect/use; T3 bounded activity; T4 separately authored and assessed curriculum activity; T5 staff/restricted. Public passenger routes, vehicle movement, cargo operations and maritime boarding must use separate access and state authorities. No restricted operational zone becomes a learner shortcut or purchaseable upgrade.

## 2. PLA-037 — Bus/Road Interchange

**Identity:** public passenger interchange between local bus/road services and the rail district. It is not a bus depot or vehicle yard.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA037-ENTRY-01 | Passenger pedestrian approach, T0 | Public walkable approach, separated from vehicle turning | Route entry/exit | No pedestrian crossing through reversing zone |
| PLA037-PLATFORM-01 | Passenger boarding platform/kerb, T0/T2 | Boarding interface requires transport engineering | Board only when service and boarding state permit | No invented platform height or accessibility claim |
| PLA037-SHELTER-01 | Passenger shelter, T0/T1 | Public waiting zone outside clear path | Weather/light state | Shelter does not obstruct boarding or turning |
| PLA037-SEAT-01 | Waiting seating, T2 | Stable accessible approach and companion space | Sit/leave | Waiting area remains usable without purchase |
| PLA037-INFO-01 | Route/destination board, T2 | Public-facing, readable at phone scale | Read approved route and destination data | One authoritative service state |
| PLA037-TIME-01 | Timetable/service display, T1/T2 | Public passenger information | Show authored simulated or integrated service data, clearly labelled | No fabricated live departures, delays or cancellations |
| PLA037-ANNOUNCE-01 | Announcement/visual alert, T1/T2 | Public information zone | Captions and visual alternative accompany audio | Sound-off and hearing-accessible |
| PLA037-BOARD-01 | Boarding threshold/door interface, T2 | Controlled public boarding edge | Service-state-gated boarding | No boarding when vehicle absent/unavailable |
| PLA037-CROSS-01 | Pedestrian crossing and refuge, T0 | Separate from bus manoeuvre paths | Route guidance | Qualified road-safety review |
| PLA037-VEHICLE-01 | Bus/coach presentation, T1 | Vehicle path/collision only in approved movement area | Arrive, dwell, depart states | Small bounded vehicle set; no full traffic simulation |
| PLA037-STAFF-01 | Driver/staff access point, T5 | Staff-only | Operational state | No public access to driver-only spaces |
| PLA037-DISRUPT-01 | Disruption information, T2 | Public-facing | Display approved cancellation/alternate route | Required travel has an alternative; no stranding |

**Service truth:** all signs, resident dialogue and UI read the same canonical service state. If schedules are simulated, label them as in-world schedules. No routes, frequencies, fares, opening hours or fleet types are fixed by this inventory.

## 3. PLA-038 — Transport Service Yard

**Identity:** restricted vehicle support/servicing yard. It is not a public attraction, learner shortcut or general repair workshop.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA038-PERIM-01 | Secure perimeter/fence, T0 | Restricted boundary; collision follows visible barrier | Gate state owned by operations | No public route through yard |
| PLA038-GATE-01 | Controlled service gate, T5 | Staff/authorized vehicle only | Access state from role permissions | No learner-operated entry |
| PLA038-ROAD-01 | Service circulation surface, T0 | Vehicle-only movement area | Bounded vehicle state | Pedestrian/public route separation |
| PLA038-BAY-01 | Vehicle bay, T5 | Restricted operational footprint | Occupied/free state | No unsupported repair capability |
| PLA038-CLEAN-01 | Cleaning area, T5/T1 | Staff-only, controlled drainage | Approved cleaning state | No environmental discharge claim |
| PLA038-INSPECT-01 | Inspection station, T5 | Restricted staff area | Basic authored inspection state only | Not a real vehicle-safety certification |
| PLA038-STORE-01 | Equipment/storage building, T5 | Restricted interior | Inventory/door state | No learner access to tools |
| PLA038-STAFF-01 | Staff room/entry, T5 | Private staff-only access | Staff presence state | No public interior |
| PLA038-VEHICLE-01 | Parked service vehicle, T1 | Vehicle collision only where approved | Parked/inspection/dispatch-ready states | No unapproved major maintenance animation |
| PLA038-SIGN-01 | Restricted-area signage, T2 | Public boundary-facing | Explain no-entry boundary | Clear, accessible public bypass |
| PLA038-ENV-01 | Noise/light/drainage controls, T1/T5 | Operations/engineering systems | Bounded environmental state | Qualified environmental and safety review |

**Operations:** closed, staff arrival, inspection, cleaning, approved minor service and dispatch preparation are candidate states only. The selected service scope and roster must precede detailed simulation.

## 4. PLA-039 — Harbour Public Quay

**Identity:** public waterfront promenade with views of boats and harbour life. It is separate from passenger boarding, working cargo and restricted mooring operations.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA039-ENTRY-01 | Public promenade approach, T0 | Public pedestrian route | Enter/leave | No entry through cargo or terminal controls |
| PLA039-PROM-01 | Quay promenade surface, T0 | Continuous accessible route; final edge geometry surveyed | Weather/maintenance state | Clear public route and safe edge |
| PLA039-EDGE-01 | Harbour edge barrier/setback, T0 | Non-walkable operational/water edge | None | Tidal and maritime safety review |
| PLA039-SEAT-01 | Public waterfront seating, T2 | Stable pads outside through-route | Sit/leave | Views without crowding the path |
| PLA039-VIEW-01 | Harbour view anchor, T2 | Camera from safe public side only | User-controlled look assist | No camera into restricted operational interiors |
| PLA039-INFO-01 | Harbour interpretation marker, T2 | Public-facing | Explain only approved visible activity and place facts | No invented cargo manifests or vessel destinations |
| PLA039-BOAT-01 | Distant/berth vessel set, T1 | Vessels remain outside public walkable area | Approved berth/movement states | No implication every vessel is boardable |
| PLA039-MOOR-01 | Mooring hardware, T0/T5 | Operational edge, restricted interaction | Harbour state only | No public climbing/handling |
| PLA039-LIGHT-01 | Low-impact promenade lighting, T1 | Public route only | Night/weather state | Habitat and glare review |
| PLA039-WASTE-01 | Waste/recycling point, T2 | Serviceable edge outside route | Use if maintenance model exists | Confirmed maintenance ownership |
| PLA039-EVENT-01 | Optional public gathering footprint, T2/T3 | Public area with crowd/route plan | Calendar-controlled and optional | Does not block passenger or public route |

**Acceptance focus:** public viewing and rest without accidental access to mooring, terminal, cargo or vehicle operations.

## 5. PLA-040 — Passenger Terminal / Ship Boarding

**Identity:** controlled passenger gateway for authored ship journeys. It is not a public quay promenade or cargo dock.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA040-APPROACH-01 | Public passenger approach, T0 | Connects public route to terminal entrance | Route state | Passenger approach separate from cargo traffic |
| PLA040-ENTRY-01 | Terminal entrance, T2 | Public threshold | Enter/exit and open state | Clear accessible entrance |
| PLA040-INFO-01 | Destination/service board, T2 | Public-facing | Show only authored available destinations/routes | No invented destinations or timetable |
| PLA040-CHECK-01 | Check-in/orientation point, T2 | Include only if journey model requires it | Confirm journey state | Do not add arbitrary bureaucracy |
| PLA040-WAIT-01 | Passenger waiting area, T0/T2 | Public/controlled passenger zone; accessible seating | Wait, read status, leave | No blocking egress |
| PLA040-ASSIST-01 | Boarding assistance point, T2/T5 | Passenger side and staff operation separated | Assistance state from approved model | Accessibility is baseline |
| PLA040-BOARD-01 | Controlled boarding threshold, T5/T2 | Boarding only after service confirmation | Gate open/closed state | No premature boarding |
| PLA040-GANGWAY-01 | Gangway/boarding bridge, T5 | Include only after maritime engineering; collision/attachment follows vessel state | Board/disembark transitions | Tidal, vessel movement and safe boarding review |
| PLA040-VESSEL-01 | Passenger ship, T1 | Separate vessel asset/state from harbour cargo assets | At berth, boarding, departed, arriving states | No unsupported vessel class or capacity |
| PLA040-ANNOUNCE-01 | Announcement/visual service cue, T1/T2 | Passenger information | Captions/transcripts and visual alert | Sound-off path |
| PLA040-STAFF-01 | Staff-only terminal door/desk, T5 | Restricted | Role-based access | No staff back-of-house traversal |
| PLA040-EXIT-01 | Public exit/egress route, T0/T2 | Unobstructed public path | Route guidance | Qualified egress review |
| PLA040-JOURNEY-01 | Journey lifecycle record, T1/T2 | Logical state owner | Select, confirm availability, prepare, board, depart, travel, arrive, disembark | Single authoritative route/service state |
| PLA040-CINEMA-01 | Departure/arrival transition anchor, T2 | Camera/scene transition only | Skippable/replayable nonessential spectacle | Preserve user control and accessibility |

**Journey truth:** no ship journey is offered unless route, destination and availability are authored. No fare, ship class, timetable or destination is invented. Essential safety information is never hidden inside language practice or unskippable spectacle.

## 6. PLA-041 — Working Docks / Cargo Zone

**Identity:** secure operational harbour zone for approved cargo work. It is not a public play area, beach route or learner-owned upgrade space.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA041-PERIM-01 | Secure cargo perimeter, T0 | Continuous restricted boundary | Gate/access state | No public traversal or shortcut |
| PLA041-GATE-01 | Controlled operations gate, T5 | Staff/authorized vehicle access only | Role- and operations-controlled | No learner access |
| PLA041-ROAD-01 | Cargo vehicle circulation, T0 | Vehicle-only route separated from public promenade | Bounded vehicle movement | No shared passenger/public path |
| PLA041-STORE-01 | Cargo storage zone, T5/T1 | Restricted; contents represented only as approved generic/fictitious categories | Bounded stock/occupancy state | No hazardous cargo detail or manifest invention |
| PLA041-LOAD-01 | Loading/unloading area, T5/T1 | Restricted operational footprint | Authored high-level load state/animation | No detailed hazardous handling simulation |
| PLA041-CRANE-01 | Cargo lifting silhouette/equipment, T1/T5 | Restricted collision/animation envelope | Limited authored motion only | No learner operation or unsafe instruction |
| PLA041-DOCK-01 | Working berth edge, T5 | Operational water edge | Vessel berth state | Maritime safety boundary |
| PLA041-VEHICLE-01 | Cargo vehicle/forklift silhouette, T1/T5 | Restricted route; no public collision overlap | Parked/moving state | Low-density bounded animation |
| PLA041-STAFF-01 | Staff operations point, T5 | Restricted | Staff presence/state | Roles only after roster review |
| PLA041-SIGN-01 | No-entry/operations sign, T2 | Public-facing at perimeter | Explain restricted zone and public bypass | Signs match route authority |
| PLA041-ENV-01 | Spill/noise/light/environment control set, T5/T1 | Operational engineering | State from approved environment model | No unsupported environmental compliance claim |

**Truth and safety:** no real hazardous cargo, customs procedure, manifest, maritime certification or detailed industrial instruction is invented. Visible operations stay high-level and non-instructional.

## 7. PLA-042 — Harbour Workshop / Stores

**Identity:** restricted harbour support workplace. It is distinct from the public Makers' Workshop (PLA-031).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA042-PERIM-01 | Restricted workplace boundary, T0 | Staff-only site boundary | Access state | No public interior |
| PLA042-ENTRY-01 | Staff entrance, T5 | Role-based door/collision | Staff access only | No learner shortcut |
| PLA042-WORK-01 | Support work area, T5 | Restricted bench/floor zone | Only approved minor support state | No invented repair capability |
| PLA042-STORE-01 | Harbour stores shelving, T5 | Restricted inventory area | Bounded stock categories | No learner borrowing or handling |
| PLA042-EQUIP-01 | Harbour equipment set, T5 | Restricted, collision as appropriate | Staff-controlled state | No unsupervised equipment interaction |
| PLA042-DELIVERY-01 | Supply receiving point, T5 | Service-side access | Delivery state from approved logistics model | No public/passenger conflict |
| PLA042-STAFF-01 | Staff work/support area, T5 | Private staff access | Staff presence/shift state | Roster and schedule reconciliation |
| PLA042-SIGN-01 | Restricted access sign, T2 | Public-facing at boundary | Explain access limit | Clear public route |
| PLA042-ENV-01 | Lighting/noise/waste controls, T1/T5 | Operations system | Approved environmental state | Environmental review |

**Acceptance focus:** restricted access, no duplication of PLA-031 community repair, plausible harbour logistics and no unsafe tool interactions.

## 8. Cross-place operational invariants

### 8.1 Passenger, public and cargo separation
- PLA-037 passenger interchange, PLA-039 public quay and PLA-040 passenger terminal remain public/controlled passenger destinations.
- PLA-038 transport service yard, PLA-041 cargo zone and PLA-042 harbour workshop/stores remain restricted operations.
- Cargo vehicle routes never cross passenger waiting/boarding paths without a separately engineered and controlled crossing.
- Public quay visitors do not enter cargo, mooring or gangway work areas.
- A public sign, gate, route map and collision state must agree.

### 8.2 Canonical schedules and truthful service state
- Bus, train and ship service displays and dialogue use one authoritative in-world schedule/service state.
- Label simulated timetables as simulated/in-world; never imply live data without an actual integration.
- Disruption states communicate clearly and preserve alternatives for required journeys.
- No destination, fare, vehicle class, cargo content or opening hour is created by object presence.

### 8.3 Safety and learning
- No learner operation of cargo machinery, service-yard tools, harbour workshop equipment or boarding systems.
- Optional language practice may cover wayfinding and general transport vocabulary. Essential safety instructions remain clear and accessible, never gated by language skill.
- No resident is automatically assigned a job by an object. Operational staffing follows roster and schedule review.
- Transport transitions and cinematic ship scenes retain skip/replay, captions, sound control and user agency.

### 8.4 Android presentation
Use distant silhouettes for cargo and service yards, bounded vehicle variants, low-density vessel states and controlled terminal transitions. Do not simulate full traffic, detailed cargo physics or a continuously active large ship. Keep public wayfinding readable and test lighting, water, transparent surfaces and vehicle LOD on target Android devices.

## 9. Validation before production

- [ ] Approve transport network, vehicle types, routes and one canonical simulated/live timetable model.
- [ ] Decide fares/ticketing only if required; do not assume purchase mechanics.
- [ ] Confirm terminal journey destinations and ship route before offering boarding.
- [ ] Obtain qualified road, vehicle manoeuvring, passenger boarding, maritime, gangway, tidal and egress reviews.
- [ ] Survey public/passenger/cargo/staff routes and physical boundaries; confirm no conflicting crossings.
- [ ] Define cargo representation policy and restricted-access governance.
- [ ] Approve service-yard and harbour-workshop scope, staffing and environmental controls.
- [ ] Reconcile resident roles, shifts and route access.
- [ ] Assign final transforms, collision proxies, interaction volumes and asset provenance/licences.
- [ ] Test signage/service state consistency, accessible information, captions, sound-off and Android performance.
- [ ] Product-owner approval before implementation.

**Readiness:** six additional place inventories are drafted. They are not implemented, engineered, safety-certified, staffed, scheduled or approved.
