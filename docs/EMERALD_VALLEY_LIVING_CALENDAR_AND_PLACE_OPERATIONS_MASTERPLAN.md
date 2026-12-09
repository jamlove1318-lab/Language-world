# Emerald Valley — Living Calendar and Place Operations Masterplan

**Status:** Working operational blueprint; cadence and operating rules defined, named cast schedules and exact clock values remain unapproved  
**Scope:** How the village's places, services, residents, public spaces, coast and natural environment change through the day, week, season and authored events.  
**Authority:** Complements (does not replace) the Services, Occupations and Daily Activity Matrix, Place Activity and Interaction Blueprint, Resident-to-Place Coverage Plan, Natural World and Ecology Bible, and World Simulation Specification.  
**Production gate:** Blueprint only. No implementation, engine choice, prototype, final cast, exact opening hours or content production is authorized.

## 1. Purpose

Emerald Valley must feel like a place with a coherent rhythm rather than a static map or a collection of rooms that activate only when the learner arrives. A bakery prepares before customers arrive; a garden changes with weather; a workshop has active and quiet periods; residents travel, work, visit, rest and sometimes choose not to be available. The beach, harbour, river and village share one connected environmental and social calendar.

This document turns the existing high-level day bands into an operational design model. It defines how to author time-dependent activity without simulating every person continuously, forcing attendance, inventing activity or making essential learning missable.

## 2. Non-negotiable rules

1. **The learner's clock is not a command.** No mandatory wake-up time, daily attendance, streak, timed chore or punishment for absence.
2. **Core learning is recoverable.** Essential curriculum content remains available through a fair schedule-independent route. A festival or resident's shift must never be the only way to complete a required outcome.
3. **Optional events are genuinely optional.** Missed performances, markets or gatherings can recur, be replayed in an appropriate form, or remain as memories/records where authored. No guilt messaging.
4. **Schedules are authored, not improvised by AI.** Dialogue can express a grounded current state but cannot create opening hours, shift changes, weather, stock, appointments or events.
5. **No universal timetable.** People and services have distinct routines, overlapping periods, breaks and exceptions.
6. **Continuity over novelty.** A quiet or familiar visit is valid. Do not promise unique content every hour.
7. **Bounded simulation.** Simulate the visible and relevant slice; summarize off-screen activity through stable state transitions rather than running every resident continuously.
8. **Respect access and privacy.** Public opening does not grant access to staff rooms, private homes, restricted docks or personal information.
9. **No economic coercion.** Essential learning, basic navigation and ordinary community access cannot depend on spending points, owning property or completing upkeep.
10. **Accessibility and user control.** Time, weather, lighting, animation and sound need readable alternatives and settings; cinematic sequences can be skipped or interrupted safely.

## 3. The calendar model

Use four coordinated layers. They should be related but not conflated.

| Layer | Purpose | Example |
|---|---|---|
| Day phase | Broad ambient and operational rhythm | Dawn, morning, midday, afternoon, evening, night |
| Weekly pattern | Recurring service and community differences | Regular workday, quieter day, market day, community activity window |
| Seasonal phase | Slow environmental and cultural change | Spring growth, summer coastal activity, autumn harvest, winter shelter and light |
| Authored event | Specific, bounded occurrence | A performance, repair gathering, harbour arrival, beach-care activity |

The exact names, lengths, calendar conventions and climate profile remain subject to the World Simulation and environmental review. Do not assume a real-world seven-day week, exact astronomical time, or four equal seasons until the world profile is approved. The four seasonal labels above are a planning vocabulary, not final climate canon.

### 3.1 Time representation

- Maintain one canonical world-time authority. Place schedules, resident routines, lighting, weather presentation and event windows read from it; they do not maintain independent clocks.
- Keep world time distinct from device time. The relationship between real elapsed time and in-world time must be configurable and documented before implementation.
- Store schedules as authored time windows and state transitions, not dozens of per-minute scripts.
- Define deterministic behavior for pause, backgrounding, offline use, device clock changes, time-zone changes and returning after a long absence.
- Avoid surprise catch-up that makes the village appear to have undergone major irreversible changes while the learner was away.
- Let the learner understand the current day phase and any relevant event window without needing to inspect a calendar.

### 3.2 Schedule resolution

Author at three useful levels:
- **Place schedule:** when the venue is open, staffed, quiet, preparing, closing or under maintenance.
- **Resident routine:** broad commitments and presence windows, including work, travel, social visits, rest and private time.
- **Activity opportunity:** a specific interaction, event or ambient scene available within a place and state.

A place may be open without its usual specialist being present. A resident may visit a public place outside work. Neither fact should silently change the resident's job or make the service unusable.

## 4. Day-phase operations

These are coverage patterns, not fixed hours or a universal schedule.

| Phase | Village and service rhythm | Resident/social rhythm | Coast and nature | Learner-facing possibilities |
|---|---|---|---|---|
| Dawn / early morning | Food preparation, deliveries, cleaning, quiet setup; many customer-facing venues not yet active | Household routines, commutes, garden work, quiet personal time | Cool/soft light where climate supports it; birds and water ambience; harbour preparation | Observe the village waking, follow an optional route, use quiet listening or continue any available core lesson |
| Morning | More public services become active; workshops, library, shops and errands gain activity | Work and school/community commitments; visits and short breaks | Garden/orchard care, river paths and outdoor work | Directions, requests, instructions, reading public information, ordinary resident encounters |
| Midday | Food venues busy or changing shifts; deliveries and service replenishment | Meal breaks, social meetings, rest and shared tables | Stronger light and activity; beach use depends on season/weather/safety | Food and hospitality interactions, relaxed observation, games or an unrelated learning step |
| Afternoon | Retail, craft, repair, creative and recreation activity; some services quieter | Work continues or winds down; errands, hobbies and visits | Woodland paths, orchard, river and beach activity vary by conditions | Making, explaining, browsing, playing, exploring and optional focused practice |
| Evening | Some venues close; community/cultural spaces may host authored activities | Meals, gatherings, return journeys, household and social time | Sunset transition, harbour lights and changing wildlife ambience | Performances, invitations, storytelling, calm exploration; essential content remains available elsewhere |
| Night | Most services closed or limited; safe public routes and selected spaces remain legible | Residents rest; only justified night roles or events appear | Darker soundscape, night wildlife only where ecologically supported, safe coastal access restrictions | Quiet, optional reflection/listening, accessible return routes; no required night-only task |

The world should not expose every possible interaction at once. Contextual discovery presents a small number of relevant actions while allowing the learner to continue walking or observing.

## 5. Weekly rhythm without missable content

Weekly patterns should make the village feel socially coordinated, not create a timetable the learner must obey.

Candidate recurring patterns:
- A market variation with a wider mix of stalls or visiting traders.
- A community hall window for notices, clubs or public discussion.
- A rotating performance, reading, music or craft demonstration.
- A practical maintenance or community-care activity.
- A harbour or station arrival/departure rhythm that gives transport places visible purpose.
- A quieter interval in which residents rest, visit households or pursue hobbies.

These are event families, not a commitment to run every one in the first release. Their cadence and calendar labels require authored content and cultural review.

Rules:
- Events have a visible or discoverable window, a clear location and a simple explanation of what is happening.
- A learner who arrives late can still understand the scene; no confusing failed-state presentation.
- Essential story facts and curriculum outcomes have a repeatable or alternate access path.
- A one-off optional moment may remain special, but it must not contain exclusive required progress.
- Do not create a daily checklist from the weekly calendar.
- Residents can decline, leave or be absent for believable reasons; never force all core residents into a public gathering.

## 6. Seasonal operations and environmental coupling

Season changes should be visible across the entire valley, not applied as a cosmetic colour filter. The precise climate, seasonal duration, plant species and weather probabilities remain open pending ecology review.

| Domain | Seasonal changes to author | Continuity and safety constraints |
|---|---|---|
| Vegetation | Growth, flowering, fruiting, leaf change, dormancy and maintenance | Species and timing must fit the approved ecology |
| Agriculture/gardens | Planting, care, harvest, rest and soil/water needs | No punitive crop failure or compulsory daily tending |
| Village spaces | Decorations, shade, lighting, sheltered seating and maintenance | Architecture remains coherent; no arbitrary building redesign |
| Clothing/props | Plausible layers, rain protection, sun protection and work gear | Character identity and canonical appearance remain consistent |
| Food/market | Seasonal produce and authored menu/display variation | Never fabricate stock or imply guaranteed availability |
| Wildlife | Habitat use, calls, migration or seasonal behavior where supported | No species added solely for decoration without ecological basis |
| River/estuary/harbour | Water appearance, tide presentation and operational precautions | Hydrology and navigability remain geographically coherent |
| Beach/sea | Access, surf/wind presentation, shade and seasonal use | Unsafe conditions can restrict water entry without blocking all coastal exploration |
| Sound/light | Day length, ambience, insects/birds and interior lighting | Captions, reduced motion, visual alternatives and sound controls |

Weather is not the same as season. A rainy day can occur within more than one seasonal phase if the final climate supports it. Weather should influence atmosphere and selected activities, not arbitrarily close every place or strand the learner.

## 7. Place operating profiles

Every selected place receives a compact operating profile. The following matrix establishes the expected rhythm categories; it does not set exact hours.

| Place family | Preparation / quiet state | Active state | Closing / rest state | Weather or seasonal response |
|---|---|---|---|---|
| Bakery / food maker | Preparation, baking, deliveries, cleaning | Customer service and production | Cleanup, stock check, rest | Indoor work continues; seasonal products only when authored |
| Café / restaurant | Setup, table preparation, kitchen prep | Service, conversation, meal periods | Cleanup, reduced service, close | Outdoor seating adapts; safe indoor access remains |
| Market / retail | Displays, receiving deliveries | Browsing, sales, restocking | Secure stalls, cleanup | Stalls may adapt to rain/wind; no fake stock |
| Library / book space | Opening checks, quiet reading | Browsing, study, hosted activity | Quiet/closing | Reliable sheltered public option |
| Workshop / repair | Tool setup, work orders, safety checks | Skilled work, demonstrations, approved learner activity | Secure tools, cleanup | Outdoor tasks pause when unsafe |
| Garden / orchard | Care, watering where appropriate | Shared gardening, harvest or observation | Tools stored, quiet nature | Seasonal ecology drives changes; no daily chore |
| Community hall / arts | Setup and rehearsal | Meeting, performance or gathering | Pack-down and lock-up | Indoor fallback for authored events |
| Station / passenger areas | Staff preparation, timetable/arrival state | Passenger movement, announcements and travel | Lower activity, safe access state | Disruption is authored and recoverable, never arbitrary |
| Harbour / docks | Vessel and work preparation | Working harbour activity and passenger/cargo operations | Secure operations and reduced activity | Wind/tide/weather can affect operations; public boundaries remain clear |
| Beach / coastal route | Quiet or maintenance state | Public recreation when conditions permit | Reduced access after dark or in unsafe conditions | Tide, wind, surf and seasonal safety shape access |
| Homes / residential lanes | Household routines | Visits, departures, domestic life | Privacy and rest | Weather changes behavior, not residents' identity or home ownership |
| Public green / square | Maintenance and setup | Passing, informal gathering, authored event | Quiet public space | Shade/shelter and seasonal planting alter use |

A venue's closed state should still be part of the world: lights, shutters, cleaning, distant voices, delivery traces or quiet frontage can communicate a believable state without requiring an interaction.

## 8. Resident schedule and presence design

Each core resident's schedule should be authored as a human routine, not a full surveillance trace.

A resident record should define:
- Home anchor and private/home access rules.
- Primary occupation or stable role, if any.
- Work or responsibility windows.
- Typical travel corridors and plausible travel duration.
- Breaks, rest, personal interests and preferred social places.
- Household and relationship commitments.
- Optional social-presence eligibility and learner-selected place pairings.
- Story-specific availability windows, if any.
- Exceptions and recovery behavior.
- What the resident knows, may discuss and must keep private.

### 8.1 Scheduling rules

- A resident cannot occupy two places simultaneously.
- Do not teleport a resident between distant anchors to satisfy a requested social pairing.
- A learner-selected social-presence choice is a preference within valid availability, not a command that overrides work, privacy, travel or story continuity.
- Core residents remain renameable through the established display-name customization rule; changing a display name does not change their authored identity, relationships, memories, voice or story.
- Cassidy remains governed by her separate character bible and is not included in the resident rename setting.
- Specialist work and story-critical/curriculum roles remain fixed or qualification-gated.
- Supporting, occasional and ambient population are outside the initial core-resident rename feature.
- If a resident is unavailable, communicate this naturally and offer other world activities; do not create a fake duplicate or guilt message.

### 8.2 Simulation fidelity

Use tiers:
1. **Foreground:** fully authored position, animation, interaction and immediate context for the active scene.
2. **Nearby:** simplified movement and state updates sufficient for believable visible behavior.
3. **Off-screen:** schedule/state transitions only; no continuous path simulation required.
4. **Dormant/backgrounded:** deterministic catch-up within explicit limits, with no unapproved irreversible events.

This keeps the village coherent and Android performance practical.

## 9. Event authoring and lifecycle

Every event must have a structured authored definition:
- Stable event ID and version.
- Purpose and world value independent of rewards.
- Place, access tier and required setup.
- Start window, duration range and recurrence/replay policy.
- Participating residents and availability constraints.
- Public description and discovery cues.
- Activities and interaction states.
- Learning relationship, objective and evidence if learning is explicit.
- Accessibility, language support and cultural review.
- Weather/season fallback or cancellation rule.
- Persistence and post-event state.
- Recovery path if interrupted, missed or unavailable.

Lifecycle: planned → setup → active → winding down → complete, with cancelled or postponed only for authored reasons. A generated conversation may describe an event state but cannot transition it.

## 10. The coast, harbour and water calendar

The coast is a connected part of the valley's daily life, not a detached postcard. Maintain distinct but related operating systems:
- Freshwater stream/river and riverwalk.
- Lower tidal/brackish estuary.
- Working harbour with controlled operational zones.
- Sheltered sea bay.
- Public coastal route and beach beyond the built village.

Operational distinction:
- Harbour workers, vessels and cargo follow authored working states.
- Beach users follow public access and environmental safety states.
- Passenger travel and cargo handling remain spatially separated where required.
- Tide and weather may alter water appearance, exposed shore, vessel activity and safe access, but exact tidal behavior must wait for the chosen geographic/environmental model.
- The beach can remain explorable as a landscape even when swimming or water-entry activities are unavailable.
- Never imply the sea is safe for entry merely because a scene is visually calm.

## 11. Language learning integration

The calendar creates context; it does not replace curriculum design.

- Core curriculum steps remain available independently of resident shifts, weather, event timing or property ownership.
- Optional focused practice may use a place's active state, but an equivalent route must exist if the place is closed.
- Embedded language use can arise naturally from an available service or social activity.
- Ambient exposure includes signs, announcements and overheard language; it is not counted as mastery evidence.
- Leisure remains leisure unless a clearly identified learning objective is intentionally activated.
- Do not convert every recurring event or casual conversation into a quiz.
- A resident's absence must not block a core learning step unless the curriculum explicitly uses that character and supplies a fair recovery path.

## 12. Re-entry, offline behavior and time discontinuities

When the learner returns after absence:
- Present a concise, non-judgmental sense of the current world state.
- Do not dump a log of every off-screen resident action.
- Preserve important authored continuity and completed learning.
- Summarize only meaningful, grounded changes that actually occurred.
- Do not imply residents waited sadly for the learner.
- Do not simulate a large backlog of missed events, failed crops, unpaid costs or lost opportunities.
- If world time was paused or limited offline, resume deterministically and explain only when the difference matters.
- If device time changed, use the canonical clock policy and protect event/curriculum state from exploit-like or accidental jumps without blaming the learner.

## 13. Content production and validation workflow

For each place:
1. Confirm its purpose, neighbourhood, access boundaries and coordinate anchor.
2. Select the operating profile and define meaningful states.
3. Assign approved residents and verify household, work and travel feasibility.
4. Define day-phase and weekly coverage without exact hours until the clock model is approved.
5. Add seasonal/weather variants only where ecology and place design support them.
6. Author optional events with recurrence and recovery.
7. Connect language opportunities to explicit learning design or mark them as non-assessed.
8. Review accessibility, privacy, all-ages suitability and cultural authenticity.
9. Validate the quiet state, closed state, no-resident state, interruption and return path.
10. Profile the visible simulation scope for Android budgets once a runtime is selected.

## 14. Open decisions

The following remain intentionally unresolved:
- Canonical world clock, time compression, pause/background and offline rules.
- Real-world calendar convention and exact weekly cadence.
- Exact day-phase boundaries and opening hours for each approved place.
- Final climate profile, season duration, species and weather probabilities.
- Named resident cast, household assignments, occupations and individual schedules.
- Which optional events belong in the first release.
- Exact coastal/tidal model and water-safety content.
- Runtime performance budgets and implementation strategy.

These are not reasons to leave the design vague: the operating framework is established, while values that depend on product-owner approval, environmental research or technical evidence remain open.

## 15. Acceptance criteria

The operational calendar is ready for detailed content authoring when:
- Every approved place has a defined operating profile and meaningful quiet/closed state.
- The village has coherent day-phase coverage without a single synchronized schedule.
- Resident routines respect work, travel, home, privacy, rest and selected social-presence preferences.
- Weekly and seasonal events are optional and recoverable where they contain important content.
- The coast, harbour, estuary, river and beach follow one coherent environmental model.
- Core learning is not blocked by time, weather, resident presence or optional participation.
- No ambient or leisure activity is misrepresented as mastery evidence.
- Re-entry and offline/time-discontinuity behavior do not punish absence.
- Simulation fidelity is tiered for mobile performance.
- All exact clock values, cast schedules and environmental probabilities are traceable to approved decisions.

## 16. Related specifications

- [Services, Occupations and Daily Activity Matrix](EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md)
- [Place Activity and Interaction Blueprint](EMERALD_VALLEY_PLACE_ACTIVITY_AND_INTERACTION_BLUEPRINT.md)
- [Resident-to-Place Coverage Plan](EMERALD_VALLEY_RESIDENT_TO_PLACE_COVERAGE_PLAN.md)
- [Resident Roster and Household Masterplan](EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md)
- [Character Design and Personality Bible](EMERALD_VALLEY_CHARACTER_DESIGN_AND_PERSONALITY_BIBLE.md)
- [Natural World and Ecology Bible](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md)
- [Coastal Region and Beach Masterplan](EMERALD_VALLEY_COASTAL_REGION_AND_BEACH_MASTERPLAN.md)
- [Complete World Integration and Spatial Masterplan](EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md)
- [Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md)
- [World Simulation Specification](WORLD_SIMULATION_SPEC.md)
- [Learning Design](LEARNING_DESIGN.md)
- [UX and Accessibility](UX_AND_ACCESSIBILITY_SPEC.md)




## 17. Cinema operating profile — PLA-056

The cinema is an optional cultural venue with a fictional authored programme schedule. Its operating profile may include opening/closing, screening setup, audience arrival, screening, intermission only where authored, exit/cleanup and quiet periods. Exact hours, screening frequency, staffing, room capacity and event calendar remain open until release scope and operations are approved.

Private personal playback uses a separate room/session state. It may be available only while the venue is in an open/accessible state, but must not require a scheduled film, ticket, concession, points or lesson completion. The selected local video is not part of the world calendar, resident knowledge, memory or public programme. A private session can be paused or ended at any time; no absence penalty or missable-content mechanic applies.

Public foyer activity must remain proportionate to venue capacity and route state. Do not create crowds that block the culture-quarter pedestrian network or emergency exits. Closure/maintenance states must be visible and offer a safe return route. All schedules, staff roles and event states remain proposals pending validation.
