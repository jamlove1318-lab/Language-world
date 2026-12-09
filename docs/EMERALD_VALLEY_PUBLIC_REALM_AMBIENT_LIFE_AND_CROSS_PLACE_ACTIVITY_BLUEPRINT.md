# Emerald Valley — Public Realm Ambient Life and Cross-Place Activity Blueprint

**Status:** Integrated ambient-life proposal; operational canon and exact schedules remain unapproved  
**Scope:** Define how public streets, squares, paths, waterfronts and shared thresholds feel inhabited through coherent activity flows that connect places, without duplicating each place's individual interaction design.  
**Authority:** Complements the Place Activity and Interaction Blueprint, Services/Occupations/Daily Activity Matrix, Living Calendar and Place Operations Masterplan, Daily Routines and Presence Windows, Weekly/Seasonal Events integration, Household Life and Residential Identity Blueprint, Canonical Place Register, Route Segment and Access-Class Register, Natural World and Ecology Bible, Audio/Voice/Soundscape and World Simulation Specification.  
**Production gate:** No final operating hours, resident cast assignment, exact staffing, crowd simulation, geometry, assets, animation production or implementation is approved.

## 1. Why this layer exists

The village already has place-level activity designs. This document addresses the connective tissue between them: the public realm and the believable movement of people, objects, services, sound and environmental change from one place to another.

The aim is not to fill every street with animated people. It is to make each visible activity have a reason, a start and end condition, a plausible route, an owner and a quiet-state alternative. The village should still make sense when the learner is absent.

## 2. Governing principles

1. **Every visible action has a reason.** A resident crosses a square to reach a destination, not to create decorative crowd motion.
2. **One canonical state.** Resident presence, place operations, event state and world time are read from their authoritative systems.
3. **No duplicated residents.** A stable resident ID has one authoritative current location/activity state.
4. **Movement follows access rules.** Public, private, staff-only, restricted, cargo, passenger, habitat and managed-trail boundaries are enforced.
5. **The learner is not the centre.** Residents interact with one another, services operate and nature changes without requiring learner participation.
6. **Quiet is a designed state.** A street can be nearly empty; a place can be closed; a public bench can remain unused.
7. **No fake urgency.** Deliveries, departures, event setup and resident routines do not create attendance pressure.
8. **No infinite loops.** Ambient activity has bounded frequency, cooldown and variation; it must not repeat conspicuously.
9. **No invented facts.** AI cannot create deliveries, visitors, stock, work orders, resident memories, service availability or world changes.
10. **No performance theatre.** Motion and sound should communicate useful world state, not run continuously for spectacle.

## 3. Public-realm activity zones

The public realm is divided by function, not merely by visual scenery.

| Zone family | Typical places | Ambient purpose | Main boundary |
|---|---|---|---|
| Civic heart | Village green, square, notice point, community frontage | Orientation, meeting, public information and occasional gatherings | Event footprints must preserve through-routes and accessible circulation |
| Mixed-use streets | Centre lanes, market street, shop frontages | Errands, deliveries, brief greetings and ordinary passing traffic | Business frontage does not grant private interior access |
| Residential lanes | Courtyards, house fronts, Brookside lanes | Low-density domestic life and neighbourly presence | Private thresholds, gardens and windows remain protected |
| Learning/culture edge | Library approach, performance venue frontage, gallery/public forecourt | Arrival, departure, quiet waiting and event transitions | Backstage, archive and staff-only areas remain controlled |
| Garden/green network | Orchard lanes, community garden edges, green links | Seasonal care, observation, recreation and stewardship | Private plots and sensitive habitat remain distinct |
| Transport public realm | Station forecourt, passenger approach, public harbour quay | Wayfinding, passenger arrivals and departures | Passenger routes are not cargo routes or operational yards |
| River and coastal public realm | Riverwalk, estuary viewpoint, public beach access | Leisure, observation, water/shore ambience | Water-edge safety, habitat and public/private shoreline boundaries |
| Highland public realm | Village-edge paths, designated viewpoints, managed trailheads | Weather-aware walking and landscape observation | No access beyond approved trail and habitat boundaries |

## 4. Cross-place flow model

A cross-place flow represents a legitimate connection between two or more places. It is not a continuous simulation of every item or person.

Each flow record must include:
- Stable flow ID and version.
- Origin and destination place IDs.
- Flow class: resident journey, customer/visitor journey, passenger movement, service delivery, maintenance, event setup, public information or environmental process.
- Initiating condition and permitted time/state window.
- Actor or generic role owner; never an invented named resident.
- Route corridor/segment IDs and access class.
- Required capacity, clearance and accessibility constraints.
- Visible state: absent, approaching, in progress, completed, deferred or cancelled.
- Persistence and interruption behavior.
- Audio/visual cues and reduced-motion alternative.
- Learner visibility/interaction rule.
- Validation evidence and unresolved dependencies.

A flow must not be authored until both endpoint places and its route are registered. If a route is closed or invalid, the flow is deferred, rerouted through an approved alternative or represented off-screen; it must not teleport through restricted space.

## 5. Candidate cross-place flows

These flows are design candidates to validate against the route register and place operations. They do not establish exact times, frequencies, staff identities or delivery contracts.

| Flow ID | Candidate flow | Place relationship | Public visibility | Constraint |
|---|---|---|---|---|
| EV-FLOW-01 | Produce movement | Market/produce source ↔ food businesses | Public frontage or approved service access only | Do not invent quantities, supplier identity or stock |
| EV-FLOW-02 | Bakery/customer movement | Bakery ↔ market/centre lanes | Public pedestrian routes | Avoid blocking narrow accessible routes |
| EV-FLOW-03 | Library/community visit | Library ↔ square/culture quarter | Public paths and forecourt | No archive or staff-room access implied |
| EV-FLOW-04 | Creative event setup | Performance venue ↔ square/community hall | Approved event route and setup window | Maintain accessible through-route and quiet alternative |
| EV-FLOW-05 | Garden produce movement | Garden/orchard ↔ market/food venues | Public edge or controlled service path | No learner access to private growing plots or stores |
| EV-FLOW-06 | Workshop collection/return | Maker/repair place ↔ approved public customer point | Public demo/collection zone | Workshop floor and tool store remain restricted |
| EV-FLOW-07 | Passenger arrival/departure | Station ↔ village public destinations | Passenger concourse/forecourt and public routes | No track, signal, yard or staff-zone access |
| EV-FLOW-08 | Harbour passenger visit | Passenger terminal/public quay ↔ village | Designated passenger/public areas | Cargo and operational movement remain separate |
| EV-FLOW-09 | Harbour cargo servicing | Cargo access ↔ approved service destinations | Restricted/controlled; may remain off-screen | Never route through public beach, passenger quay or residential lanes |
| EV-FLOW-10 | Beach leisure journey | Village ↔ public beach access | Designated public coastal route | Weather, tide, accessibility and shoreline safety conditions apply |
| EV-FLOW-11 | Riverwalk leisure loop | Centre/Brookside ↔ riverwalk viewpoints | Public path | No shortcuts through private gardens or unsafe water edges |
| EV-FLOW-12 | Neighbourhood maintenance | Approved maintenance base ↔ public assets | Public route where appropriate; work zone controlled | No constant visible maintenance crew or invented work order |
| EV-FLOW-13 | Event visitor arrival | Station/centre ↔ event location | Public route | Event crowd caps and route capacity must be checked |
| EV-FLOW-14 | Resident ordinary journey | Home ↔ work, errands, leisure or social destination | Only on legitimate public/authorized routes | Must fit resident routine and not imply constant availability |

These flows are not all active at once. Each is selected only when its initiating condition, route, place state and simulation budget permit it.

## 6. Activity grammar for public spaces

Every public-space ambient scene should be authored as a small grammar:

1. **Context:** place, day phase, weather/season state, operational state and event state.
2. **Purpose:** crossing, waiting, meeting, resting, working, observing, playing, maintaining or travelling.
3. **Participants:** approved resident IDs or bounded generic crowd roles.
4. **Spatial envelope:** permitted surface/zone, direction, clearance and route.
5. **Action:** one short, legible activity with a natural end.
6. **Interaction affordance:** none, optional observation, optional conversation or a designed activity.
7. **Exit:** destination, departure, fade to off-screen state or quiet completion.
8. **Fallback:** empty/quiet state, deferred activity or accessible alternate.
9. **Evidence:** authored source, schedule, place state and permission checks.

A scene must not rely on the learner being present to complete its purpose.

## 7. Density and crowd composition

Crowd design is a readability and performance problem as much as a world-building problem.

### 7.1 Density bands

Use qualitative bands until representative Android profiling establishes real budgets:

- **Sparse:** a few purposeful passers-by or one small activity group.
- **Ordinary:** several independent activities with clear personal space.
- **Gathering:** an authored event crowd with explicit footprint, capacity and access plan.
- **Quiet/empty:** little or no visible human activity; environmental ambience carries the scene.

Do not set a universal target number of visible characters in this blueprint. Budgets must be established through device-tier tests and camera-distance rules.

### 7.2 Composition rules

- Avoid placing all residents in the square or all social circles in one venue.
- Avoid evenly spaced NPCs, identical walking loops or synchronized turns.
- Use a mix of movement, stationary activity and empty space.
- Preserve readable paths, doors, ramps, crossings, seating and emergency access.
- Keep event spectators behind approved boundaries and away from operational routes.
- Generic crowd actors must not be mistaken for named recurring residents.
- Named recurring residents retain one canonical state even when represented by distant/low-detail proxies.
- Avoid crowd scenes that imply a real service is open when its state is closed.

### 7.3 Crowd state fallback

When performance, accessibility or device conditions require simplification:
1. Reduce distant generic actors.
2. Replace distant complex animation with simple, readable silhouettes or static clusters.
3. Preserve named resident state and essential interaction targets.
4. Preserve route readability and public information.
5. Preserve captions/visual equivalents for meaningful audio cues.
6. Never hide a required learning interaction behind a crowd.

## 8. Day-phase public realm matrix

This matrix is a coverage model, not a clock schedule.

| Day phase | Civic/mixed-use realm | Residential realm | Green/river/coast | Transport realm |
|---|---|---|---|---|
| Dawn | Preparation cues, limited deliveries, quiet crossings | Private routines mostly represented through restrained exterior cues | Soft environmental ambience, low activity | Approved preparation/passenger states only |
| Morning | Errands, service arrivals, public notices and ordinary passing | Departures, brief neighbour contact, quiet streets | Garden work where permitted, walkers on designated routes | Passenger movement and public wayfinding |
| Midday | Mixed service activity, seating and breaks | Lower street density, domestic quiet | Rest, observation, seasonal activity | Passenger activity with operational boundaries |
| Afternoon | Shopping, library/culture visits, workshops and recreation | School/work return patterns only if age/cultural canon later supports them; otherwise ordinary household arrivals | Walks, games and outdoor activity where conditions permit | Arrivals/departures and village connections |
| Evening | Gatherings, dining and occasional authored events | More homeward movement, quiet thresholds | Sunset/seasonal ambience, reduced route activity as conditions require | Passenger operations only within approved schedule |
| Night | Sparse public use, safe lighting, limited open services | Rest and privacy dominate | Night ecology only where researched and safe; no forced exploration | Only validated night service states; no essential content exclusivity |

Do not infer school schedules, work-hour norms, cultural rituals or climate-dependent behaviour without research and product review.

## 9. Weather and seasonal modulation

Weather and season should change the *choice and appearance* of activities, not create arbitrary extra chores.

| Environmental condition | Plausible world response | Learner-facing response | Safety/continuity rule |
|---|---|---|---|
| Light rain | Sheltered movement, umbrellas/rainwear, wet surfaces | Observe, use covered routes, choose indoor leisure | Surface visibility and movement comfort; do not make a route silently inaccessible |
| Heavy rain/storm | Reduced outdoor activity, protected service states | Safe indoor alternatives and clear closure notices | No exposed coast/river route access where unsafe |
| Warm clear period | More outdoor seating and public coastal use | Optional beach/green leisure | Heat comfort, shade, water and accessibility review |
| Cold/windy period | Sheltered paths and shorter outdoor stays | Indoor alternatives, observation from safe places | No forced cold-weather attendance |
| Seasonal planting/growth | Visible garden/orchard state changes | Optional observation or authored learning activity | Species, timing and ecology require validation |
| Seasonal harvest | Limited authored produce activity and market presentation | Optional participation or story | No fake stock or guaranteed yields |
| Seasonal event | Approved decorations and event setup | Optional visit/recovery path | Do not assume a real-world holiday or cultural observance without review |

## 10. Ambient audio and visual information

Public-realm cues should communicate location and state:
- Distinct sound signatures for square, market, residential lane, riverwalk, station, harbour and coast.
- Footsteps and movement density that match the visible scene.
- Water, wind, leaves and wildlife only where the ecological/audio bibles support them.
- Service sounds only while the service state supports them.
- Passenger announcements only from approved authored content and validated public information.
- Captions or visual equivalents for meaningful audio information.
- User controls for ambient volume, voice, captions and reduced motion.

Avoid constant overlapping chatter. Use quiet gaps and spatial mixing. A sound should not falsely signal an open shop, arriving train, vessel movement or event.

## 11. Resident and generic-actor rules

- Named core residents use stable identity IDs and one authoritative current state.
- Supporting residents require approved role/identity records before recurring dialogue or durable story involvement.
- Generic ambient actors are non-canonical, non-conversational by default and cannot claim memories or relationships.
- Generic actors cannot staff a specialist service unless an approved staffing rule explicitly provides that role.
- A named resident may be represented by a distant proxy, but the proxy cannot create a second interactive copy.
- Resident movement uses route segments and travel feasibility; no teleporting through walls, homes, water, restricted zones or inaccessible terrain.
- A resident's presence in public does not expose household or private information.
- Learner-selected social-presence slots never override work, story, rest, privacy or access constraints.

## 12. Cross-place operational consistency

Before any flow or ambient scene is approved, validate:
- Origin and destination place IDs exist in the canonical register.
- Route corridor and segment IDs exist and have compatible access classes.
- Resident/role has permission for the route and destination.
- Place operational states permit the action.
- Service coverage is not fabricated by an ambient actor.
- Resident schedules allow travel and rest.
- Crowd capacity and accessible clearance remain valid.
- Cargo/passenger/public movement remain separated.
- Environmental conditions do not make the route unsafe.
- Off-screen/deferred fallback is defined.
- The scene does not gate essential curriculum or pressure attendance.
- Persistence is owned by an authorized system and can be replayed/recovered.

The route and place registers remain authoritative. This document does not repair unresolved route geometry, hydrology or safety questions by prose.

## 13. Learner freedom and discovery

The public realm should support four equally legitimate modes:
- **Pass through:** move to a destination without interruption.
- **Observe:** watch a scene or environment without joining.
- **Join:** choose an optional interaction where invited and permitted.
- **Learn:** enter a clearly identified core or optional learning activity with honest objectives and feedback.

No interaction should hijack movement or repeatedly reopen after dismissal. Ambient speech can be inspected, translated or replayed if supported, but the learner is not quizzed by default.

## 14. Authoring and QA record

Every production candidate must be registered with:
- Scene/flow ID and content version.
- Place IDs, route IDs and access classes.
- Time/season/weather/event preconditions.
- Participant IDs or generic role definition.
- State source and persistence owner.
- Spatial footprint and capacity.
- Animation/audio and accessibility alternatives.
- Learning relationship and evidence policy.
- Privacy/safety review.
- Performance tier and distant fallback.
- Repeat frequency/cooldown and non-repetition checks.
- Acceptance tests and reviewer sign-off.

## 15. Open decisions

- Final place inventory and any consolidated duplicate place records.
- Exact route geometry, gradients, widths, surfaces, crossings and water-edge safety.
- Hydrology, shoreline, tide and weather-state validation.
- Final resident cast, supporting population and authorized staff coverage.
- Canonical calendar, day-phase lengths, service hours and event schedule.
- Cultural/architectural direction and public-space norms.
- Android crowd budgets, simulation tiers, camera-distance and animation costs.
- Final ambient audio library, voice/caption policy and language variety.
- Which public-realm scenes belong in the first release versus later content.

## 16. Acceptance checklist

- [ ] Review public-realm zone families against the canonical place register.
- [ ] Approve cross-place flows only after route/access validation.
- [ ] Validate all named-resident movement against schedules and route travel feasibility.
- [ ] Confirm generic actors cannot invent services, relationships or canon.
- [ ] Test sparse, ordinary, gathering and quiet states on representative Android devices.
- [ ] Verify crowd composition preserves accessible routes, readable entrances and interaction targets.
- [ ] Validate cargo/passenger/public separation and shoreline/habitat boundaries.
- [ ] Confirm weather changes do not create unfair content loss or unsafe routes.
- [ ] Review captions, reduced motion, sound controls and quiet-scene support.
- [ ] Confirm no chores, attendance pressure, false mastery or infinite reward loops.
- [ ] Define production tiers and sign off the first-release public-realm activity set.

**Current conclusion:** this document defines a cross-place public-realm activity grammar, fourteen candidate flow families, density/fallback rules and environmental modulation. It does not establish exact schedules, route feasibility, staffing, crowd counts, production scope or implementation approval. Emerald Valley remains under blueprint review.

## 17. Related documents

- [Place Activity and Interaction Blueprint](EMERALD_VALLEY_PLACE_ACTIVITY_AND_INTERACTION_BLUEPRINT.md)
- [Services, Occupations and Daily Activity Matrix](EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md)
- [Living Calendar and Place Operations Masterplan](EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md)
- [Resident Daily Routines and Presence Windows](EMERALD_VALLEY_RESIDENT_DAILY_ROUTINES_AND_PRESENCE_WINDOWS.md)
- [Weekly, Seasonal Events and Social Network Integration](EMERALD_VALLEY_WEEKLY_SEASONAL_EVENTS_AND_SOCIAL_NETWORK_INTEGRATION.md)
- [Household Life and Residential Identity Blueprint](EMERALD_VALLEY_HOUSEHOLD_LIFE_AND_RESIDENTIAL_IDENTITY_BLUEPRINT.md)
- [Canonical Place Register](EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md)
- [Route Segment and Access-Class Register](EMERALD_VALLEY_ROUTE_SEGMENT_AND_ACCESS_CLASS_REGISTER.md)
- [Natural World and Ecology](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md)
- [World Simulation Specification](../WORLD_SIMULATION_SPEC.md)
- [Audio, Voice and Soundscape](../AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md)


## 18. Supplemental flows for school, hospital and mall

Three new candidate place anchors extend the public-realm network. The following flows are additions to the existing fourteen and require route/access validation before activation.

| Flow ID | Candidate flow | Place relationship | Public visibility | Constraint |
|---|---|---|---|---|
| EV-FLOW-15 | School arrival/departure | Public street/transport ↔ PLA-051 | Designated school forecourt only | Safeguarding, supervised arrival and no student-identifying detail |
| EV-FLOW-16 | Hospital public/ambulance access | Village/station road network ↔ PLA-052 | Public reception approach; ambulance movement only when authored | Separate emergency vehicle and pedestrian routes; no random emergencies |
| EV-FLOW-17 | Mall visitor movement | Village heart/transport ↔ PLA-053 | Public entrance, atrium and tenant zones | Capacity, accessible routes and no crowd obstruction |
| EV-FLOW-18 | Mall tenant servicing | Approved service approach ↔ PLA-053 loading | Restricted/back-of-house | Never cross public atrium or school/hospital pedestrian frontage |
| EV-FLOW-19 | School community event | PLA-051 ↔ approved public event route | Only approved public event footprint | No access to student-only or staff areas; optional and recoverable |

These flows do not establish exact school hours, patient movement, ambulance frequency, mall deliveries, staffing or crowd counts. Each is activated only by authoritative place/service state and validated route permissions.


## 19. Scenic stillness and view-sharing flows

Scenic viewpoints are not crowd attractions. Their baseline state is quiet, with low and optional ambient presence. They should feel alive through wind, vegetation, distant sound and changing light without requiring residents or crowds.

| Flow ID | Activity | Place | Rules |
|---|---|---|---|
| EV-FLOW-20 | Quiet solo visit | PLA-054 / PLA-055 | Walk, sit, look, listen and leave; no task or prompt |
| EV-FLOW-21 | Learner invitation to Cassidy | PLA-054 / PLA-055 | Cassidy decides by independent schedule, boundaries and route; occasional spontaneous visit only if authored |
| EV-FLOW-22 | Learner invitation to eligible resident | PLA-054 / PLA-055 | Resident may accept, decline or be unavailable; no penalty or guilt |
| EV-FLOW-23 | Independent resident visit | PLA-054 / PLA-055 | Resident visits for authored personal reasons; no forced conversation or lesson |
| EV-FLOW-24 | Weather/route closure | PLA-054 / PLA-055 | Safe return route preserved; offer another scenic destination without pressure |

No scenic flow creates a learning objective, assessment, reward, attendance record, chore or progression gate. No fake crowd population is required; solitude is a valid authored state.




## 20. Cinema arrival and exit flows — PLA-056

| Flow ID | Activity | Place | Rules |
|---|---|---|---|
| EV-FLOW-25 | Casual foyer visit | PLA-056 | Browse programme/posters, sit or leave; no ticket or purchase required |
| EV-FLOW-26 | Authored screening arrival/exit | PLA-056 via RTE-23 | Only approved programme state; crowd flow respects public route, capacity and exits |
| EV-FLOW-27 | Private personal-theatre session | PLA-056 | User-selected local media; private single-user playback; no public screen, resident observation, upload or analytics |
| EV-FLOW-28 | Cinema closed/maintenance | PLA-056 / RTE-23 | Honest closure state and safe return; no missable-content penalty |

Do not stage permanent queues or crowds. The cinema can be quiet, closed or lightly occupied. Private playback is not ambient public activity and must never appear on shared world displays.
