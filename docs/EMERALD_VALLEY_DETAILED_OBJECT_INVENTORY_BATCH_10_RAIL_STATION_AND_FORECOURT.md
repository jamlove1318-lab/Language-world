# Emerald Valley — Detailed Object Inventory, Batch 10: Rail Station and Forecourt

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-035 Station Forecourt; PLA-036 Railway Station.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volume 1; Relative Coordinate Atlas and Route Network; Street and Transport Network; Route Segment and Access-Class Register; Living Calendar; Interactive Objects and Physical Environment Blueprint.  
**Boundary:** logical object IDs and behaviour contracts only. No final timetable, destinations, fare, ticketing, track geometry, train class, platform dimensions, passenger capacity or rail safety certification is claimed.

## 1. Shared object contract

Every production object must carry stable ID, parent PLA ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static; T1 ambient/state; T2 explicit inspect/use; T3 bounded activity; T4 separately authored and assessed curriculum; T5 staff/restricted. Passenger wayfinding, waiting and observing trains are not mastery evidence. Essential travel information and accessibility are baseline.

## 2. PLA-035 — Station Forecourt

**Identity:** outdoor public arrival, meeting and waiting area immediately outside the station. It is not the station concourse, platform or bus/road interchange.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA035-APPROACH-01 | Public pedestrian approach, T0 | Connects village street network to forecourt | Route state | No service-lane crossing by default |
| PLA035-FORECOURT-01 | Main forecourt surface, T0 | Public circulation and turning space | Weather/maintenance state | Clear continuous accessible route |
| PLA035-FRONTAGE-01 | Station-facing frontage, T0/T2 | Legible public entrance | Orientation anchor | Clearly distinct from station interior |
| PLA035-ENTRY-01 | Station entrance threshold, T2 | Public entry only; access state agrees with station operations | Enter/exit | No locked-door/collision mismatch |
| PLA035-WAIT-01 | Public waiting/meeting zone, T2 | Outside pedestrian through-route and vehicle edge | Sit/wait/leave | Quiet use remains valid |
| PLA035-SEAT-01 | Forecourt seating, T2 | Stable surface, companion/mobility-device clearance | Sit/stand/leave | Does not obstruct circulation |
| PLA035-SHELTER-01 | Weather shelter, T0/T1 | Public zone, safe structural footprint | Weather state | No unreviewed structural assumptions |
| PLA035-INFO-01 | Travel orientation board, T2 | Public-facing and readable | Show station entrance and approved travel info | One authoritative travel-state source |
| PLA035-SERVICE-01 | Drop-off/service edge, T5/T2 | Controlled vehicle access separated from gathering | Arrival/service state | No pedestrian/vehicle conflict |
| PLA035-PLANT-01 | Civic planting, T1 | Outside sightline and accessible clearance | Seasonal state | No route obstruction |
| PLA035-LIGHT-01 | Forecourt lighting, T1 | Public approach only | Day/night state | Glare and safe visibility review |
| PLA035-CLOSURE-01 | Entrance/disruption marker, T2/T5 | Route authority-controlled | Show approved closure and alternative | No stranding or conflicting signs |

**Acceptance:** forecourt, station, platforms and bus interchange have clear boundaries; travel information is truthful; passenger flow does not block access; no timed departure punishes reading or accessibility use.

## 3. PLA-036 — Railway Station

**Identity:** principal rail gateway for authored journeys beyond Emerald Valley and a meaningful local passenger place. It remains village-scaled, not a metropolitan megaterminal.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA036-ENTRY-01 | Public station entrance, T2 | Accessible public threshold | Enter/exit | Matches PLA-035 entry |
| PLA036-CONCOURSE-01 | Public concourse, T0/T2 | Clear passenger circulation and orientation | Navigate/wait | No service route crossover |
| PLA036-INFO-01 | Journey information display, T2 | Public-facing | Show approved destinations/routes | Canonical journey state; no invented service |
| PLA036-SELECT-01 | Journey selection point, T2 | Public and accessible | Review destination, route, accessibility and availability | No commitment before confirmation |
| PLA036-TICKET-01 | Ticket/validation interface, T2/T5 | Include only if approved travel model requires it | Transparent confirmation/cancel | No invented fare or real-money ambiguity |
| PLA036-WAIT-01 | Passenger waiting zone, T2 | Public; seats outside circulation | Wait/sit/leave | No forced waiting or time penalty |
| PLA036-SEAT-01 | Passenger seating, T2 | Accessible choices and companion space | Sit/stand/leave | Clear egress |
| PLA036-PLATFORM-GATE-01 | Controlled platform access, T5/T2 | Opens only for valid journey/service state | Permission-controlled entry | No platform access without safe state |
| PLA036-PLATFORM-01 | Platform surface, T0 | Passenger-only; geometry tied to final track/train design | Waiting/boarding zone state | No edge gaps or misleading collision |
| PLA036-EDGE-01 | Platform edge safety boundary, T0 | Continuous safe boundary per approved design | None | Qualified rail safety review |
| PLA036-TRACK-01 | Track/rail corridor, T5 | Fully restricted and non-walkable | Train movement state only | No crossing tracks or entering railway |
| PLA036-TRAIN-01 | Passenger train, T1 | Bounded train asset and collision envelope | Arrive, dwell, depart states | Train and timetable states synchronized |
| PLA036-BOARD-01 | Boarding interface, T2/T5 | Boarding only at valid stopped/authorized state | Board/disembark transitions | Step-free/accessible boarding design |
| PLA036-ANNOUNCE-01 | Public announcement/visual alert, T1/T2 | Public info zone | Text/captions accompany audio | Sound-off and hearing-accessible |
| PLA036-STAFF-01 | Station staff desk/room, T5/T2 | Public enquiry side only; staff side restricted | Approved general assistance | No invented staff or service authority |
| PLA036-SERVICE-01 | Rail operations/service access, T5 | Restricted staff-only | Operations state | No public shortcut |
| PLA036-EXIT-01 | Public exit/egress, T0/T2 | Clear routes from concourse/platform access | Exit/route guidance | Egress review |
| PLA036-JOURNEY-01 | Durable journey lifecycle record, T1/T2 | Authoritative travel system state | Select, review, confirm, approach, wait, board, depart, transit, arrive, disembark, recover/cancel | State persists through interruption |
| PLA036-CINEMA-01 | Departure/arrival transition anchor, T2 | Camera/scene transition only | Skippable, interruptible and recoverable | No trap or forced spectacle |
| PLA036-ACCESS-01 | Accessibility information, T2 | Public-facing, readable | Explain step-free route and boarding requirements | No unsupported accessibility claims |

**Journey lifecycle:** destination selection → route/availability review → confirmation → station approach → waiting/boarding → departure → in-transit → arrival → disembarkation → destination handoff. Cancellation before departure returns the learner to a safe public station state. Interruption after departure resumes from durable journey state or a defined safe recovery state; it must not blindly replay or lose progress.

## 4. Cross-place and service invariants

### 4.1 Forecourt vs station vs interchange
- PLA-035 is outdoor arrival/meeting/waiting.
- PLA-036 is concourse, controlled platform and train journey gateway.
- PLA-037 is the separate bus/road passenger interchange.
- Vehicle/service routes must not cross the main pedestrian gathering zone without an approved crossing.

### 4.2 Service truth
Timetable, destinations, delays, cancellations, platform assignment and journey availability come from one authoritative in-world service model. If schedules are simulated, label them as in-world. No generated dialogue or prop invents a departure time, destination, fare, platform or delay.

### 4.3 Safety and access
Tracks, operations areas and platform edges remain restricted. No track crossing or rail operation interaction. Platform geometry, stopping position, boarding height, accessible boarding and egress require qualified review. Announcements have text/caption alternatives; colour is never the only wayfinding cue.

### 4.4 Learning and leisure
Optional travel-language practice can cover destinations, times and directions when explicitly authored. Waiting, observing trains, meeting a companion and resting remain leisure. No timed departure penalizes reading, assistive settings, interruptions or user choice.

### 4.5 Android
Use distant train silhouettes, bounded passenger groups and limited train animation. Load detailed platform props only nearby. Keep timetable text readable, audio optional, and journey transitions skippable/recoverable. Profile train geometry, transparency, lighting and crowd density on target Android devices.

## 5. Validation before production

- [ ] Approve transport mode network, destinations and canonical simulated/live timetable model.
- [ ] Decide whether ticketing/fare exists; if so define fictional currency, confirmation, cancellation and refund policy.
- [ ] Reconcile station, forecourt, bus interchange and RTE routes.
- [ ] Engineer and validate track alignment, platform dimensions, train stopping/boarding geometry and platform edge protection.
- [ ] Validate step-free approach, accessible boarding, wayfinding and egress with qualified review.
- [ ] Define staff roles and schedules without assigning core residents by convenience.
- [ ] Implement durable journey state, cancellation, interruption and recovery tests.
- [ ] Assign final transforms, collision, interaction anchors and asset provenance/licences.
- [ ] Test announcements, captions, sound-off, crowd limits, LOD and Android performance.
- [ ] Product-owner approval before implementation.

**Readiness:** two additional place inventories are drafted. They are not engineered, scheduled, staffed, safety-certified, implemented or approved.
