# Emerald Valley — Resident Daily Routines and Presence Windows

**Status:** First-pass schedule design proposal; phase windows are illustrative and not final canon  
**Scope:** Turn the proposed core-cast and service portfolio into distinct, feasible day-phase routines, weekly variation, service coverage and off-screen continuity rules.  
**Authority:** Living Calendar and Place Operations Masterplan governs world cadence; Resident Roster and Household Masterplan governs resident identity, privacy and schedule rules; Route Segment and Access-Class Register governs movement permissions; Proposed Core Cast and Household Coverage is a proposal only.  
**Important:** No exact clock hours, final resident identities, household assignments, route travel times, opening hours or world-time ratio are approved here. This is a schedule architecture, not a minute-by-minute simulation script.

## 1. Design outcome

Emerald Valley should feel like a village where different people have different days. A learner arriving at different times should notice changes in activity, light, sound, services and who is naturally around—but should not need to arrive at a particular time to complete essential learning or preserve a relationship.

The schedule system must support:
- Distinct routines for each core resident, not one shared NPC timetable.
- Work, travel, rest, household life, private interests and spontaneous public presence.
- Honest service states when a usual operator is absent.
- Credible coverage for services that need to operate beyond one person's availability.
- Residents who have no public-facing job and are not forced into constant learner-facing activity.
- Learner-selected core-resident place slots and optional social-presence/companion choices that fit, rather than override, authored routines.
- Bounded off-screen continuity when the learner is away.
- A clear distinction between world time, schedule windows, story events and real elapsed time.

## 2. Schedule vocabulary

| Term | Definition |
|---|---|
| Dawn / early morning | Quiet transition into the day; preparation, household routines and limited public activity. |
| Morning | Main work, service opening, errands and outward movement window. |
| Midday | Breaks, shared meals, handovers and mixed activity; not every resident is free. |
| Afternoon | Continued work, appointments, creative activity, outdoor use and household tasks. |
| Evening | Social, cultural, leisure and closing routines; some residents prefer quiet. |
| Night | Rest and reduced public activity; selected safe, calm experiences only. |
| Presence window | A broad period in which a resident may plausibly be at a place, not a guaranteed appointment. |
| Commitment | A protected activity such as work, rest, household duty, story event or private time. |
| Flex window | A bounded period where a resident may choose among authored compatible activities. |
| Recovery window | A later fair opportunity for missed essential learning or important story content. |
| Off-screen snapshot | Compact state update summarizing meaningful changes without simulating every movement. |

A phase is not an exact hour. Exact clock values must wait for the world-time model and product-owner approval.

## 3. Core schedule invariants

1. No resident is scheduled in two places at once.
2. A resident's travel must use connected, permitted route segments and later-validated travel bands.
3. No schedule assumes passage through private homes, Cassidy's enclave, the transport service yard, working docks or harbour workshop/stores without explicit authorized role access.
4. Work and specialist duties are protected commitments; learner-selected social-presence/place preferences cannot override them.
5. Every core resident receives private/rest time and a life not centered on the learner.
6. No resident must be available every day or every phase.
7. Service availability is a property state, not a promise that one named person is always present.
8. A resident's absence must never be framed as punishment, disappointment or emotional harm caused by the learner.
9. Essential learning is available through schedule-independent recovery paths.
10. No unique learning outcome, critical story clue or core service is permanently missable due only to time, weather, event or resident absence.
11. Off-screen progression is bounded, deterministic and summarized; it does not create unreviewed biography, relationships or canon.
12. A resident may change plans only through authored routine alternatives or a valid state transition, not arbitrary AI improvisation.

## 4. Proposed core-resident phase patterns

These patterns use the proposed IDs from the cast proposal. They are intentionally provisional. A phase listed as “possible” is a presence opportunity, not a guarantee. Final schedules must be validated after homes, routes, role coverage and story commitments are approved.

| Proposed resident | Dawn / early morning | Morning | Midday | Afternoon | Evening | Night |
|---|---|---|---|---|---|---|
| EV-CORE-01 Community organiser / creative interest | Household start; private planning | Civic/community commitments on selected days | Break and personal errands | Flexible community coordination or personal creative work | Occasional event or neighbour visit; some evenings quiet | Private/rest |
| EV-CORE-02 Hospitality-minded café resident | Preparation or commute only on assigned service days | Café commitment on selected shifts; other days start later | Service handover/break; no guaranteed conversation | Café/social window on some shifts; personal errands on others | Occasional meal/social time, not permanently at café | Private/rest |
| EV-CORE-03 Baker / food craftsperson | Early preparation on assigned production days | Production and/or counter handover; controlled work areas | Recovery/rest after early shift on some days | Personal project, supply coordination or time off | Home/creative/social time | Rest; no routine night availability |
| EV-CORE-04 Reader / researcher / knowledge keeper | Quiet reading or household time | Library/archive commitment on selected days | Break, reading or research | Public library window or private research | Occasional cultural event; otherwise quiet | Private/rest |
| EV-CORE-05 Performer / creative practitioner | Flexible start or rehearsal preparation | Studio/rehearsal on selected days | Collaboration, rest or personal time | Rehearsal, studio or performance preparation | Performance/event on selected dates; non-event evenings free | Private/rest |
| EV-CORE-06 Grower / horticulture-minded resident | Seasonal growing checks only when relevant; not daily mandatory chores | Nursery/orchard work on assigned windows | Break and weather-dependent work pause | Growing, planning or community activity in season | Household/social time; some quiet outdoor observation | Private/rest |
| EV-CORE-07 Maker / repair-minded craftsperson | Personal/home routine | Workshop commitment or booked repair work on selected days | Break and tool/workshop reset | Workshop work or approved public demonstration window | Personal making, neighbour visits or rest | Private/rest |
| EV-CORE-08 Transport-connected resident | Household routine; commute only when scheduled | Public passenger-facing activity or personal travel on selected days | Break or travel interval | Passenger-area presence on selected service windows; otherwise personal life | Arrival/departure observation or social time only when authored | Private/rest |
| EV-CORE-09 Neighbour with non-service identity | Household and personal routine | Personal errands, hobby or neighbourhood activity | Household/social time | Flexible public green, Brookside or home activity | Neighbour visits, hobby or quiet evening | Private/rest |
| EV-CORE-10 Highland/coastal outdoor-interest resident | Weather/season-dependent outdoor window, never a safety service | Personal work/activity and selected trail visit | Rest, household or village errand | Designated trail/coastal route when conditions permit | Home/creative reflection or occasional gathering | Private/rest |

**Balance rules:**
- Do not make every resident appear in the village centre every morning.
- Do not make the café, square or library the default idle location for all characters.
- Do not make EV-CORE-10 a ranger, lifeguard or safety officer by implication.
- Do not give EV-CORE-08 restricted rail, road, cargo or harbour permissions merely because of a transport connection.
- Do not assume EV-CORE-02 and EV-CORE-03 share a home or business.
- Do not assign EV-CORE-06 compulsory learner gardening sessions.
- Work patterns may change by authored weekday, season, story state or service state, but each change must be explicit and traceable.

## 5. Weekly rhythm proposal

The weekly calendar should give the village a recognizable pulse without creating attendance pressure. The following is a pattern library, not a final named weekday timetable.

| Weekly pattern | Village expression | Resident participation | Learner fairness |
|---|---|---|---|
| Ordinary workday | Normal service preparation, school/work-like activity where appropriate, errands and quiet public space | Residents follow their distinct work/rest patterns | Core learning remains available |
| Market-active day | More vendors, deliveries, browsing and social exchange at PLA-003 | EV-CORE-01/02/03 may cross paths only if their schedules permit; support vendors rotate | Market activity is repeatable; no one-time essential lesson |
| Community/culture window | A selected public activity at PLA-001, PLA-006, PLA-029 or PLA-034 | EV-CORE-01/04/05 may participate when not committed elsewhere | Events repeat or have recovery versions; no guilt for missing |
| Quiet interval | Fewer events, lower public density, more household and personal routines | Residents rest, pursue hobbies or visit others | Quiet world is valid; no content penalty |
| Outdoor/nature window | Optional group walk or seasonal observation when conditions permit | EV-CORE-06/09/10 may participate only when appropriate | Weather closure does not block curriculum |
| Service-maintenance interval | Selected venues may have reduced operation or maintenance | Staff-only work stays restricted; service states are honest | Alternate public service/learning route provided |

No specific weekday name or real-world cultural convention is assumed. That decision belongs to the final calendar and cultural design review.

## 6. Service coverage and shift model

A place's opening state must not depend on one core resident being continuously present. Use one of the following explicit operating models:

| Model | When appropriate | Required visible states |
|---|---|---|
| Core operator + support cover | A core resident is strongly tied to a service, but the service has regular hours beyond their shift | Preparing, open with core operator, open with support cover, break/limited, closed |
| Small supporting team | Transport, passenger terminal, cargo, workshop or other operation requiring coverage | On duty, handover, limited service, closed/secured, maintenance |
| Rotating vendor/team | Market or occasional community service | Active stalls, partial market, setup, quiet/closed |
| Appointment/session based | Creative studio, repair demonstration, archive host or selected activity | Available session, booked/in progress, unavailable, next recovery window |
| Unstaffed public place | Green, path, viewpoint, beach access or ordinary public space | Open, weather-limited, closed for safety/maintenance |
| Seasonal operation | Orchard, nursery, beach support or seasonal event | In season, reduced, out of season, weather-restricted |

### 6.1 Candidate service coverage map

| Place | Proposed operating model | Candidate core link | Supporting coverage / restriction |
|---|---|---|---|
| PLA-002 Café | Core operator + support cover or limited hours | EV-CORE-02 | Supporting cover needed if hours exceed core shift; no always-open assumption |
| PLA-004 Bakery | Early production + counter window | EV-CORE-03 | Production and customer-facing roles may be separate; secure prep zone |
| PLA-003 Market | Rotating vendor/team | EV-CORE-01/02/03 as occasional visitors | Vendors remain distinct supporting identities; variable stall presence |
| PLA-005 General shop | Supporting operator or bounded hours | No core operator assigned by default | Public shop separate from storage/home |
| PLA-006 Community room | Booked/session or shared civic operation | EV-CORE-01 | No permanent host required |
| PLA-027 Library | Core host on selected windows + support/limited hours | EV-CORE-04 | Quiet/self-service states only if designed; archive access controlled |
| PLA-028 Museum/archive | Scheduled host/session | EV-CORE-04 | Back-office/archive access restricted |
| PLA-029 Theatre | Event/session based | EV-CORE-05; EV-CORE-01 occasional | Performers/crew may be temporary; backstage restricted |
| PLA-030 Creative studio | Booked/open studio windows | EV-CORE-05 | Tools/equipment and privacy boundaries |
| PLA-024/025 Orchard/nursery | Seasonal team + optional public activity | EV-CORE-06 | Staff growing/storage zones restricted |
| PLA-031 Makers' workshop | Specialist appointment/demo windows | EV-CORE-07 | Workshop floor/tools restricted; support team as required |
| PLA-036 Railway station | Shift-based transport operation | EV-CORE-08 only public-facing context | EV-SUP-06; public passenger area separate from track/service yard |
| PLA-037 Bus/road interchange | Service-state based, possibly automated information | No core role assumed | Vehicle/pedestrian separation |
| PLA-038 Transport service yard | Restricted staff operation | No learner-facing core role | EV-SUP-06 authorized staff only |
| PLA-040 Passenger terminal | Shift-based passenger operation | EV-CORE-08 may be a passenger/visitor, not assumed staff | EV-SUP-07; no cargo route |
| PLA-041/042 Cargo/workshop | Restricted shift-based operations | No public-facing core role | EV-SUP-08 / specialist team only |
| PLA-046 Main beach | Unstaffed public place unless safety model explicitly adds service | EV-CORE-10 optional visitor only | No implied lifeguard/safety cover |
| PLA-026/048 habitat areas | Designated-path public access with stewardship only if approved | EV-CORE-06/10 optional visitors only | Habitat restrictions govern access |

This is a service model proposal. It does not establish that every listed place is in the first release or that any service is guaranteed open at a given time.

## 7. Simultaneous-presence and route feasibility

Before an individual schedule is approved, build a route chain for every transition between home, work and recurring social destinations.

Each schedule transition must carry:
- Origin and destination PLA or approved home anchor.
- Segment sequence from the Route Segment and Access-Class Register.
- Access permission for that resident and for the learner if the scene is shared.
- Movement mode and provisional travel-time band, only after route geometry is validated.
- Departure/arrival window with buffer.
- Whether the route is public, residential-local, staff-only, restricted or habitat-limited.
- Weather, event or closure fallback.
- Whether a scene can be delayed, rescheduled or summarized off-screen.

**No travel minutes are invented in this document.** Relative coordinates do not establish metres, speed, slope or travel duration. If a schedule cannot be proven feasible, use a wider phase window or redesign the routine; do not teleport the character.

## 8. Learner-selected place assignments and social-presence slots

Optional presence is a soft preference, not an override:
1. Slot eligibility is evaluated after fixed work, household commitments, travel, rest, story state and privacy.
2. The selected resident may appear during a compatible flexible window; they are not guaranteed to wait at the selected place.
3. The slot cannot grant access to private, staff-only, restricted or sensitive habitat areas.
4. The slot cannot make a closed service open or imply an operator is on duty.
5. If unavailable, the world gives a neutral explanation and may offer another time/place; it does not blame the learner.
6. Resetting the slot restores the authored routine and changes no relationship, memory, occupation or canon.
7. A resident's own plans and right to decline remain intact.
8. Cassidy is governed separately by her canonical routine and is not part of this resident-slot pool.

The exact number of simultaneous slots remains open until cast and Android simulation budgets are approved.

## 9. Off-screen continuity model

When the learner leaves or the app is backgrounded, do not run ten independent agents continuously. Use bounded state transitions:

### 9.1 State categories
- **Routine state:** broad phase and next authored commitment.
- **Place state:** open/closed/limited/maintenance and current staffing band.
- **Story state:** only approved event progression and durable outcomes.
- **Relationship state:** only explicit authored events or validated learner interactions; no passive affection drift.
- **Environmental state:** calendar phase, approved weather transition and place closure flags.
- **Learning state:** completed evidence and recoverable next step; never auto-complete based on ambient exposure.

### 9.2 Return-after-absence behavior
- Summarize only a small number of relevant changes.
- Do not list every resident movement or every closed shop.
- Do not say residents waited, missed or felt abandoned by the learner.
- Preserve important authored continuity and completed learning.
- Do not advance unresolved story choices past a point where learner agency would be lost.
- Do not invent memories from an off-screen simulation summary.
- Provide a calm re-entry state even after a long absence.

### 9.3 Offline and clock discontinuities
The runtime must define behavior for pause, app backgrounding, offline time, device clock changes, time-zone changes and long absence before implementation. Until then, schedules use logical phase windows, not real-time elapsed-hour promises.

## 10. Schedule authoring template

Every approved core resident must eventually have a record with these fields:

| Field | Required content |
|---|---|
| Resident ID | Stable canonical ID |
| Home / household | Approved home place and household record |
| Fixed commitments | Work, care, appointments, authored story duties |
| Phase windows | Broad possible presence windows by day pattern |
| Weekly variants | Workday, rest/quiet interval, market/event participation |
| Seasonal variants | Only changes supported by ecology and story canon |
| Travel chains | Valid route segments and permissions |
| Rest/private time | Protected windows; not learner-overridable |
| Social preferences | Authored interests and compatible public places |
| Unavailable states | Work, rest, privacy, travel, story, closure |
| Fallbacks | Alternate valid activity or recovery route |
| Knowledge boundary | What the resident can know and discuss |
| Off-screen transition | Allowed bounded state updates and prohibited invention |
| Learner slot policy | Eligible places, limits, and non-overridable commitments |

## 11. Unresolved decisions and validation

- [ ] Approve or revise the proposed 10-person core cast.
- [ ] Confirm each resident's final identity, home and household arrangement.
- [ ] Decide the world-time ratio and canonical day length.
- [ ] Decide calendar/weekday convention and weekly cadence.
- [ ] Approve first-release service scope and staffing model for each included place.
- [ ] Decide exact opening windows and supporting shift coverage.
- [ ] Validate all home/work/social route chains against final geometry and access classes.
- [ ] Establish travel-time bands from measured/specified world geometry and movement speed.
- [ ] Decide seasonal duration, weather probabilities and operational effects after ecology review.
- [ ] Define story-specific schedule reservations and conflict handling.
- [ ] Decide slot cardinality and eligible locations for learner-selected resident presence.
- [ ] Validate bounded off-screen behavior, offline time and device clock discontinuities.
- [ ] Profile simulation scope and update frequency for Android after runtime selection.

## 12. Acceptance criteria

The resident routine layer is ready for approval when:
- Every core resident has a distinct routine, protected rest and non-work life.
- No one is available at every place and every time.
- Service hours and staffing coverage are honest and resilient.
- Every scheduled move is feasible and permission-valid.
- No resident is double-booked or teleported.
- Learner-selected presence never overrides canon, work, privacy or rest.
- Weekly and seasonal variation adds life without creating missable content or chores.
- Off-screen simulation preserves continuity without inventing biography or relationships.
- Absence does not create guilt, loss, decay or emotional manipulation.
- Exact clock values and travel estimates are supported by approved decisions and technical evidence.

**Current conclusion:** the proposed ten core residents now have differentiated phase-pattern drafts, and candidate service coverage has been mapped. These are schedule proposals only; no exact hours, routes, households or resident canon are approved. The next work is to reconcile weekly calendar, service operating profiles and story commitments, then validate route feasibility.

## 13. Related documents

- [Living Calendar and Place Operations Masterplan](EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md)
- [Proposed Core Cast and Household Coverage](EMERALD_VALLEY_PROPOSED_CORE_CAST_AND_HOUSEHOLD_COVERAGE.md)
- [Resident, Place and Household Assignment Register](EMERALD_VALLEY_RESIDENT_PLACE_AND_HOUSEHOLD_ASSIGNMENT_REGISTER.md)
- [Resident Roster and Household Masterplan](EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md)
- [Services, Occupations and Daily Activity Matrix](EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md)
- [Route Segment and Access-Class Register](EMERALD_VALLEY_ROUTE_SEGMENT_AND_ACCESS_CLASS_REGISTER.md)
- [Narrative and Story Continuity Specification](NARRATIVE_AND_STORY_CONTINUITY_SPEC.md)
