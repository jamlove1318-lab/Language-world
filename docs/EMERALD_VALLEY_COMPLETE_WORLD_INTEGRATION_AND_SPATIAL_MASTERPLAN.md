# Emerald Valley — Complete World Integration and Spatial Masterplan

**Status:** Integrated working baseline for final blueprint review  
**Authority:** Consolidates the existing Emerald Valley spatial, geographic, neighbourhood, place, housing, resident, activity, ecology, coast, travel and visual specifications. If a detail conflicts, the dedicated domain specification remains authoritative and this document records the integrated world-level decision.  
**Purpose:** Move Emerald Valley from many compatible candidate documents toward one complete, coherent home-world plan.  
**Production gate:** Blueprint only. No engine, prototype, asset creation, implementation or production is authorized.


> **Spatial-dimension authority (9 Dec 2026):** Metric placement, site envelopes, building footprints/heights, landscape extents/elevations, water dimensions and route widths/lengths are governed by the [Dimensioned World Layout and Placement Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md). This file remains authoritative for its own domain (place behavior, geography narrative, household logic or dossier interactions), but older statements that exact physical dimensions/scale are still wholly open are superseded by that specification. Dimensions are authored design values, not a real-world survey or tested runtime geometry.

---

## 1. The finished-world promise

Emerald Valley is a complete, explorable home world: a rich village with connected neighbourhoods, homes, public spaces, workplaces, culture, recreation, countryside, highlands, freshwater, a working harbour, a sea and a beach beyond the village.

It must feel like somewhere people genuinely live. It is not a small collection of lesson buildings, a theme-park hub, a generic suburb, a resort, a city, or a life-simulation game that happens to contain language lessons.

The learner can:
- Explore the village and surrounding landscape freely.
- Enter selected buildings and discover their interiors.
- Walk along streets, paths, bridges, riverbanks and the coast.
- Visit Cassidy, residents, public places and everyday businesses.
- Observe residents living their own lives or join suitable interactions.
- Learn through the fixed, varied curriculum and use language in optional real-feeling contexts.
- Play, create, read, listen, relax, travel, personalize a home and contribute to approved shared improvements.
- Leave an activity or the world and return without guilt, penalties or lost essential progress.

The village remains the centre of the home world. The countryside and coast are meaningful destinations, not empty borders.

## 2. Integrated design decisions

The following decisions are adopted as the working baseline to prevent the blueprint from remaining an endless collection of alternatives. They can be revised during the final product-owner review, but future documents should use them consistently unless a clear reason is recorded.

| Topic | Working baseline | Why |
|---|---|---|
| Overall geography | A green, temperate, coastal valley with a central village, northern highlands, freshwater river system, southern estuary/harbour and a sheltered sea bay | Supports the established village, stream, ships, sea and beach in one coherent landform |
| Climate | Mild maritime temperate climate with four readable seasonal phases; avoid extreme tropical or arid assumptions | Supports green village identity, seasonal change and coastal weather without prematurely assigning a real-world culture |
| Water | Freshwater stream descends from the highlands, passes Brookside and the village river corridor, widens into a navigable lower estuary/harbour and opens into the sea | Resolves the small-stream-versus-large-ship conflict |
| Coast | A natural public beach on the sheltered outer bay, beyond the built village; working harbour occupies a separate protected inlet/working waterfront | Makes the beach a real destination while keeping passenger and cargo operations safe |
| Settlement | Five connected neighbourhoods around a mixed-use central heart, not five isolated themed districts | Preserves whole-village density and everyday route life |
| Map | Two-axis pannable world map with stable normalized planning coordinates and streamed regions | Supports the requested 360-degree feeling without one giant always-loaded scene |
| Place scenes | Landscape-oriented exploration scenes; learning interfaces remain vertical-friendly | Preserves immersive exploration and practical learning usability |
| Architecture | Rich, human-scale, varied and lived-in; no bungalow colony, mansion district or identical house repetition | Matches the desired village character |
| Cast | Core recurring residents, supporting residents, visitors and ambient population; each core character has a full identity | Supports believable community life |
| Personalization | Learner may rename core residents and change supported place-presence assignments later | Gives ownership without rewriting canon |
| Cassidy | Fixed canonical character with a separate private home and independent life | Protects the user's established Cassidy vision |
| Learning | Fixed, varied curriculum plus optional focused practice, embedded use, ambient exposure and non-learning leisure | Keeps language learning the primary purpose while preserving freedom |
| Progression | Learning-earned points may support optional learner property and approved shared-world improvements; no essential learning is gated | Gives visible development without coercion |
| Technology | Android-first, engine-neutral, asset-replaceable and performance-tiered | Avoids premature implementation lock-in |

## 3. Geographic form and water logic

### 3.1 Landform

The valley is a green, gently enclosed coastal valley:
- Northern high ground forms the valley's upper landscape edge.
- Slopes descend through woodland, gardens and residential edges into the central settlement.
- The village occupies buildable terraces and lower slopes around a central mixed-use heart.
- A freshwater river corridor moves from the northern catchment through Brookside and the lower village.
- The lower river widens into an estuary/harbour with sufficient navigable water for the established ship-travel system.
- The estuary opens into a sheltered sea bay.
- A public beach occupies a separate, naturally sheltered stretch of the bay beyond the built settlement.
- Coastal headlands and countryside routes give the learner a sense of leaving the village and reaching a wider landscape.

This is a coherent planning geography, not a claim that every landform has already been mapped at engineering scale.

### 3.2 Water system

Use one connected but differentiated water system:
1. **Upper stream:** smaller freshwater channel in the highlands/woodland.
2. **Brookside stream:** a more intimate freshwater corridor with bridges, footpaths and homes set back from the banks.
3. **Village river:** a wider freshwater reach through the riverwalk and lower valley.
4. **Lower estuary:** a gradual widening and tidal transition, with the navigable harbour on a protected working reach.
5. **Sea bay:** saltwater beyond the estuary mouth, with the public beach on a separate sheltered shoreline.

The estuary transition must be visibly and ecologically credible. The beach is not placed inside a working dock. The narrow upper stream never carries large ships.

### 3.3 Coast and harbour separation

- Harbour: working docks, passenger boarding, vessel operations, deliveries, maintenance and transport services.
- Public waterfront: safe viewing and walking areas separated from restricted operations.
- Beach: natural/recreational shoreline beyond the village; no cargo handling or ship boarding through the beach.
- Sea: open horizon, coastal weather, wildlife and marine ambience.

The harbour and beach may share the wider bay, but their access routes and activity zones remain distinct.

## 4. Normalized spatial reference plan

### 4.1 Coordinate convention

For planning, use a normalized 0–1000 map plane:
- Origin (0,0) = north-west corner.
- X increases eastward from 0 to 1000.
- Y increases southward from 0 to 1000.
- Values are relative planning anchors, not engine units, metres or final placement transforms.
- A point represents a district anchor or place cluster, not every building footprint.
- Neighbourhoods overlap at their edges; the map is not divided into hard rectangular boxes.

This coordinate system is adopted to make future map revisions measurable and comparable. Detailed path curves, building footprints, elevation, collision and camera projection are authored later from this baseline.

### 4.2 District anchor coordinates

| District / anchor | Planning X,Y | Spatial role |
|---|---:|---|
| Emerald Highlands | 500, 80 | Northern high ground, woodland, viewpoints and trail network |
| Forest and upper watershed | 360, 150 | Woodland edge and freshwater source |
| Garden and Sanctuary Quarter | 690, 240 | Gardens, orchard lanes, nursery and sanctuary |
| Highland Edge neighbourhood | 360, 285 | Lower-slope homes, trail access and quiet village edge |
| Cassidy's Home Enclave | 220, 320 | Separate private residence and garden; connected but not on a public through-route |
| Brookside | 260, 455 | Freshwater stream, bridges, residential lanes and small local places |
| Old Village / Centre Lanes | 500, 485 | Historic/mixed-use core and everyday village heart |
| Village Green / Community Square | 500, 500 | Primary orientation and gathering anchor |
| West Residential Lanes and learner plots | 180, 560 | Mixed residential fabric and learner-owned plots in multiple pockets |
| Learning and Culture Quarter | 745, 470 | Library, museum/archive, theatre, studio and workshop |
| Garden/Orchard residential edge | 710, 380 | Housing and growing spaces integrated together |
| Riverwalk and lower village | 650, 650 | Bridges, riverside paths, outdoor activity and lower water corridor |
| Station and Travel Quarter | 490, 760 | Railway station, road/bus interchange and passenger arrival |
| Lower Estuary / Harbour | 300, 850 | Navigable water, docks, passenger and working waterfront |
| Coastal approach / countryside transition | 700, 790 | Connected route out of the built settlement toward the bay |
| Public Beach / Sheltered Bay | 820, 900 | Natural sea-and-beach destination beyond the village |
| Coastal headland / viewpoint | 930, 760 | Coastal outlook, trail connection and landscape landmark |
| Outer expansion reserve | Distributed edge pockets | Future additions without blocking existing routes or ecology |

Coordinates should be treated as the first stable spatial baseline. If detailed terrain proves a location unsuitable, move the anchor and record the reason rather than silently changing the overall topology.

### 4.3 Neighbourhood footprints and character

The five established neighbourhoods remain:

1. **Old Village / Centre Lanes:** central mixed-use heart, older lanes, square, café, market, everyday services, small courtyards and homes above/behind businesses.
2. **Brookside:** stream-side residential streets, small bridges, waterside paths, varied homes, local services and everyday freshwater life.
3. **Garden and Orchard Lanes:** gardens, orchard, nursery, greenhouse/allotments where justified, planted residential streets and sanctuary connection.
4. **Highland Edge:** lower-slope homes, woodland/trail access, viewpoints, quiet greens and a gradual transition to upland nature.
5. **Station and Harbour Quarter:** railway, road/bus interchange, working waterfront, passenger routes, logistics, nearby homes and the route toward the coast.

These are connected identities, not walls. Residents cross neighbourhoods for work, relationships, shopping, leisure and visits.

## 5. Complete route hierarchy

### 5.1 Primary village connections
- Village Green ↔ Old Village / Centre Lanes.
- Village Green ↔ Brookside.
- Village Green ↔ West Residential Lanes and learner plots.
- Village Green ↔ Learning and Culture Quarter.
- Village Green ↔ Garden and Orchard Lanes.
- Village Green ↔ Riverwalk.
- Village Green ↔ Station and Travel Quarter.

### 5.2 Secondary and landscape routes
- Brookside ↔ upper watershed / Highland Edge.
- Highland Edge ↔ Emerald Highlands trailheads.
- Garden and Orchard Lanes ↔ sanctuary and nature paths.
- Riverwalk ↔ lower estuary public edge.
- Station Quarter ↔ Harbour Quarter via a legible passenger/road route.
- Harbour public waterfront ↔ coastal approach where a safe public route exists.
- Village/countryside path ↔ Beach arrival.
- Beach ↔ coastal viewpoint/headland trail, with safe return options.

### 5.3 Route quality
- Use loops and cross-links; do not force all movement through the central square.
- Include bridges and crossings only where water/terrain requires them.
- Give important destinations more than one reasonable approach where geography permits.
- Provide accessible alternatives around steep, narrow, sandy or restricted terrain.
- Separate pedestrians from rail, road, cargo and vessel operations.
- Give every route a recognizable landmark, sign or visual cue.
- Avoid dead ends that appear traversable but are not.
- The learner can leave and re-enter an activity without penalty.

## 6. Whole-village place portfolio: complete coverage

The place portfolio is organized by purpose and access depth. The list below is the integrated target coverage, not a demand that every service become a separate large building or full interior.

### 6.1 Village heart
- Village Green and Community Square.
- Café with indoor/outdoor seating.
- Market street/court with food and everyday goods.
- Bakery/food counter or equivalent local food service.
- General shop/convenience store.
- Community notice point and small civic/community room.
- Pocket greens, lane junctions, seating and covered public edges.

### 6.2 Culture, learning and creativity
- Library with reading/listening/study areas.
- Local museum/archive or curated exhibit space.
- Theatre/performance/community arts venue.
- Art/music/creative studio.
- Makers' workshop or craft/repair space.
- Small exhibition and event spaces.

### 6.3 Residential and domestic life
- Varied resident homes distributed across all five neighbourhoods.
- Shop-homes and live/work homes where credible.
- Shared courts, small gardens, front steps and residential greens.
- Learner-owned plots distributed within the village rather than isolated in one gated estate.
- Cassidy's separate private home and garden.
- Select full interiors, partial interiors and exterior-only homes according to narrative and interaction value.

### 6.4 Work and everyday services
- Food production/supply and market roles.
- Repair/craft services.
- Growing/orchard/nursery activity.
- Transport/station/harbour services.
- Public maintenance and landscape care.
- Community/cultural coordination.
- Small retail and visitor information.
- Storage/delivery/service access that makes workplaces believable.

Services may share buildings when that creates a coherent village. Avoid a checklist of one building per occupation.

### 6.5 Nature and recreation
- Brookside stream corridor and bridges.
- Village riverwalk and public waterfront.
- Community gardens/orchard and sanctuary.
- Woodland and highland trail network.
- Viewpoints and quiet nature areas.
- Lower estuary observation edge.
- Coastal approach.
- Main public beach and quieter shoreline.
- Coastal headland/viewpoint.
- Pocket parks, play/recreation spaces and outdoor gathering areas.

### 6.6 Transport and travel
- Railway station and passenger forecourt.
- Road/bus interchange.
- Local road and pedestrian network.
- Harbour, docks and passenger embarkation.
- Working/service waterfront distinct from public waterfront.
- Sea travel connection for journeys to other worlds, with cinematic departure/arrival sequences.
- In-world local cars and buses where appropriate; walking remains a first-class way to explore.

### 6.7 Place-depth tiers

| Tier | Meaning | Examples |
|---|---|---|
| A — Anchor explorable | Signature exterior and meaningful interior/interaction depth | Square, café, library, station, harbour passenger zone, beach |
| B — Recurring explorable | Smaller but repeatable place with meaningful activity | Workshop, market, studio, garden, community room |
| C — Exterior-active | Walkable exterior with visible life and selective interaction | Homes, shops, small courts, bridges, lane corners |
| D — Scenic/ambient | Contributes to atmosphere, geography and discovery | Distant homes, fields, woodland pockets, coastal horizon |
| E — Future reserve | Deliberately reserved for expansion | Outer plots, future trail branches, later service sites |

No place is promoted to Tier A solely because it is visually attractive. It needs a distinct purpose and recurring value.

## 7. Building, housing and architectural completion rules

- The village must read as a whole settlement when viewed from above: connected streets, housing grain, back lanes, gardens, small greens, workspaces, service routes and public spaces.
- Use varied house forms and frontage widths, heights, rooflines, materials, gardens and construction periods.
- Mix attached, semi-attached, detached, upper-floor, shop-home and shared-court forms where geography and household logic support them.
- Avoid repetitive identical houses, luxury bungalow colonies, oversized mansions, suburban uniformity and random fantasy clutter.
- Let practical details create richness: chimneys, window boxes, steps, walls, gates, signage, rainwater details, wood/stone/brick/plaster variations, outdoor storage and lived-in objects.
- Buildings must have believable entrances, paths, service access and public/private boundaries.
- Collision and movement rules must prevent the learner from walking through physical buildings or major objects.
- Interior depth should be selective: important places fully explorable, some places focused/partial, many homes exterior-active or story-specific.
- Cassidy's home remains separate from learner-owned property and is not a purchasable upgrade.
- Learner plots should feel integrated into neighbourhoods and be expandable without replacing existing residents' homes or public space.

## 8. Residents: whole-community model

### 8.1 Population layers
- Core recurring residents: fully authored people with homes/households, routines, relationships, interests, voices, histories and stable IDs.
- Supporting recurring residents: consistent community members with lighter dossiers.
- Occasional visitors: temporary presence with explicit arrival/departure context.
- Ambient population: bounded background figures who do not silently become canon characters.

Do not invent an arbitrary headcount. Determine final population by role coverage, household variety, place schedules, visible density, social relationships, routes and Android performance.

### 8.2 Resident distribution
- Every neighbourhood needs resident presence, not just one central cluster.
- Each core resident has a canonical home/household assignment or an explicit documented exception.
- Workplaces, public spaces and homes must be connected by feasible routes.
- Residents can cross neighbourhood boundaries and spend personal time away from work.
- Residents continue life independently of the learner.
- No resident is required to be permanently on duty or always available.
- Empty/quiet periods are valid and do not imply a broken simulation.

### 8.3 Core resident naming
- Every core resident has a stable resident ID and authored/default name.
- Every core resident can receive a learner-specific custom display name, changed later or reset to the authored default.
- Custom names are per learner/save and do not change canonical identity, shared story canon, voice or another learner's profile.
- Text/captions may use the custom label; arbitrary pronunciation is not promised in voice playback.
- Duplicate custom labels may be allowed if resident profiles remain distinguishable.
- Cassidy is fixed and excluded from this feature under the current canon.

### 8.4 Core resident place assignment
Use three classes:
1. Fixed canon assignment.
2. Learner-selectable place-presence slot.
3. Contextual/temporary appearance.

For general social-presence and optional-companion slots, the default choice pool is the full core cast: the learner can choose whichever core resident they want to see at that place. Specialist, operational, story-critical and mandatory curriculum roles remain fixed or qualified. A presence choice is not a profession swap or teleportation system. A resident retains their own expertise, relationships, knowledge, schedule, home and personal story.

Selectable slots should prioritize community presence, optional activity companion, regular visitor and social host roles. They must not replace mandatory curriculum characters, story-critical cast or essential service expertise.

Default assignment is authored by the content team. Learners may change eligible slots later or restore defaults. Changes apply at safe transitions and respect travel, schedule and active-scene constraints.

### 8.5 Cassidy
Cassidy remains the heart of the home-world introduction and an ongoing companion, but not the only reason Emerald Valley exists. She has her own home, interests, relationships, routines, agency and boundaries. The learner may visit and interact, but the world does not use guilt, absence penalties or artificial loneliness.

## 9. Place and resident relationship matrix

This is the final slot architecture for planning. Exact resident IDs are filled only after the core roster is authored.

| Place family | Fixed roles/characters | Learner-selectable presence | Contextual presence |
|---|---|---|---|
| Village Green / Square | Required civic/event authority where story requires | Community companion / familiar face | Residents passing through, groups, visitors |
| Café | Essential service operation and any story-critical staff | Regular social presence / optional conversation companion | Customers, friends, visitors, staff shifts |
| Market | Vendors/service roles needed for credible transactions | Optional browsing companion / regular presence | Traders, shoppers, deliveries |
| Library | Essential library service and curriculum-specific scene cast | Reading/study companion / optional conversation presence | Readers, event attendees, visiting speakers |
| Workshop / Studio | Required specialist for any authored skill-specific activity | Optional maker companion where qualified | Learners, makers, visitors |
| Garden / Orchard | Required horticultural expertise for guided activity | Optional gardening/nature companion | Gardeners, neighbours, visitors |
| Community/Culture venue | Event organizer or fixed story role where needed | Optional event companion | Performers, participants, visitors |
| Station | Operational transport staff and mandatory travel-scene roles | Optional waiting/travel companion | Passengers, visitors, staff shifts |
| Harbour | Operational dock/ship roles and fixed travel characters | Optional public-waterfront companion | Crew, passengers, workers |
| Riverwalk / Nature | No permanent staffing requirement | Optional walking/observation companion | Residents walking, groups, wildlife observers |
| Beach / Coast | Safety/operations roles only if the approved design includes them | Optional leisure companion or resident visit slot | Families/groups, walkers, visitors |
| Cassidy's home | Cassidy and canonically approved visitors | No reassignment of Cassidy | Visits only when authored/consented |

A selectable slot is only published when compatibility, schedule, route, privacy and story rules are defined. A character can have multiple legitimate place associations (home, workplace, occasional social venue), but not incompatible simultaneous duties.

## 10. Character and place life

Each core resident needs:
- Visual identity: silhouette, face, hair, clothing, accessories, posture and distance readability.
- Personality: motivations, preferences, contradictions, humour and emotional range.
- Independent life: home, household, work, rest, hobbies, projects and relationships.
- Language identity: proficiency, conversational style, register and reviewed pronunciation/variety.
- Animation identity: idle, movement, listening, speaking, work, social, object handling and rest.
- Place identity: reasons to be at each assigned place and the limits of their expertise.
- Memory boundary: what is remembered, what is private, what is temporary and what is never invented.

Every place must have a reason to exist when no lesson is active. Residents should use spaces for their own purposes. Repeated visits may reveal new context, changing service state, a different group, weather, a conversation or simply a familiar scene. Do not guarantee a new reward or generated line every visit.

## 11. Everyday time, weather and seasonal rhythm

Use a coherent environmental cycle that gives the village life without forcing real-time attendance.

### 11.1 Daily phases
- Early morning: preparation, deliveries, opening routines, quiet streets and changing light.
- Morning: school/work/community activity, markets and practical errands.
- Midday: busier public spaces, meals, work breaks and outdoor activity.
- Afternoon: ongoing services, hobbies, visits, creative activity and nature walks.
- Evening: social gatherings, performances, quieter streets and warm interior light.
- Night: rest, closed services, safe lighting, ambient wildlife and quiet atmosphere.

Exact clock mapping and time acceleration are implementation decisions. Learners must never lose content because they did not visit at a particular real-world hour.

### 11.2 Weather
- Clear, cloudy, light rain, heavier rain, wind, fog/mist and suitable coastal weather states.
- Weather must be coherent with season, terrain, water and resident activity.
- Storms and hazardous coastal states require safe routes and access restrictions.
- Weather may change ambience, clothing, outdoor service use and scenery, but must not block essential learning.

### 11.3 Seasons
Use four readable seasonal phases with distinct but plausible changes to vegetation, light, clothing, outdoor activity, water, wildlife and community events. The exact calendar, local cultural festivals and species timing are authored only after cultural/ecological review. Seasonal content is repeatable and never tied to a one-time attendance deadline.

## 12. Upgrade and world-development system

Learning can fund optional world development, but the learner is not the village's unpaid maintenance manager.

### 12.1 Upgrade categories
- Learner-owned home/plot: rooms, furnishing, garden, personal workshop/creative space and approved expansions.
- Shared public places: seating, lighting, planting, accessibility, community equipment, cultural displays and approved interior improvements.
- Street and setting: paths, bridges, signs, lamps, public art, planted edges, viewpoints and route comfort.
- Nature stewardship: approved habitat interpretation, accessible observation points and low-impact restoration visuals.
- Event infrastructure: stages, seasonal decoration, community gathering equipment and creative facilities.

### 12.2 Rules
- Points come primarily from meaningful learning evidence, not chores or time spent.
- Upgrades are optional and never gate core lessons, essential residents, basic navigation, safe access or required story scenes.
- Public improvements benefit the shared world; they do not privatize the square, beach, river or other public commons.
- No decay, rent, upkeep debt, resident unhappiness or punishment for absence.
- Preview changes before spending; explain what changes visually and functionally.
- Allow reversible cosmetic choices where feasible.
- Cassidy's private home is not a learner purchase/upgrade target.
- The beach and sea are not ownable property; any future public amenity improvement must preserve access and ecology.
- The economy must be reviewed as a complete system before costs or award amounts are finalized.

## 13. Learning architecture inside Emerald Valley

The village supports five clearly distinguished learning relationships:
1. Core learning: sequenced curriculum with explicit objectives and valid evidence.
2. Optional focused practice: learner-selected activities with clear learning goals.
3. Embedded language use: meaningful exchanges in everyday places.
4. Ambient exposure: overheard language, signs, announcements and environmental context.
5. Non-learning leisure: stories, games, creative work, exploration, socializing and rest.

The fixed curriculum has a clear next step and varied rhythm: character introduction, story context, listening/audio, guided practice, quizzes, puzzles/games, resident application, review and new context. This is a design pattern, not a rigid identical loop for every unit.

Rules:
- Optional world activities never silently reorder or replace the core path.
- Not every resident conversation becomes a quiz.
- Ambient exposure and leisure do not claim mastery.
- The learner can ask for hints, slower language, translation or explanation without shame.
- Essential curriculum access is independent of points, property, upgrades, events and optional visits.
- Learners may pause, skip an optional activity, leave and return.
- Language use is natural, contextual and age-appropriate.

## 14. Exploration, navigation and camera

### 14.1 World map
- Scroll/pan in both X and Y directions.
- Stable world coordinates and recognizable north orientation.
- Zoom/detail levels from valley overview to neighbourhood and destination.
- Clear learner position, destination selection and optional route preview.
- Landmark-based orientation and a simple way to recenter.
- Touch gesture alternatives and accessible destination list.
- Region streaming so the full valley does not need to be loaded at maximum detail.

### 14.2 Location scenes
- Exploration scenes designed for landscape/horizontal composition.
- Multiple camera angles where useful; no single fixed portrait corridor.
- Learner can move around and enter accessible buildings/areas.
- Physical buildings, walls, furniture and major objects have credible collision and occlusion.
- Camera does not clip through walls or reveal inaccessible interiors.
- Learning activities and text-heavy panels remain comfortable in vertical-friendly layouts and must not depend on forced landscape reading.

### 14.3 Movement and access
- Walk as the default; optional faster movement where justified.
- Clear interaction range and feedback.
- Avoid motion sickness and abrupt camera snapping.
- Provide reduced-motion, camera sensitivity and navigation alternatives.
- Restricted/private areas are visibly communicated rather than silently blocked.

## 15. Cinematic first arrival and Cassidy introduction

First launch sequence:
1. Establish Emerald Valley as a beautiful, living home world through a short cinematic landscape reveal.
2. Introduce Cassidy with the user-owned canonical design and an authored, warm welcome.
3. Cassidy explains that Emerald Valley is the learner's home base and that the wider universe contains other places and experiences.
4. She shows the village centre and gives a small, non-overwhelming sense of geography.
5. Cassidy asks what language the learner wants to learn; language choice is a deliberate learner decision, not a forced default.
6. The learner can continue, skip or replay the introduction.
7. Transition into free exploration with one clear optional next step into the curriculum.

Do not make the cinematic long enough to delay learning or exploration. It must not make Cassidy the sole gatekeeper of the world.

## 16. Travel and world-boundary logic

Emerald Valley is the home world. Other language worlds are future universe destinations and are not part of this completion scope.

- Train: the signature departure route from the station where geography and destination justify it.
- Plane: longer intercontinental journeys where appropriate.
- Car and bus: local and regional transport within a world.
- Ship: sea/harbour travel and routes that justify a maritime journey.
- Each journey has departure, transition, arrival and re-entry states, with the destination and transport mode grounded in geography.
- Travel is optional and never required to finish Emerald Valley's core curriculum.
- No fake journey metrics or impossible geography.

## 17. Sound, animation and atmosphere

- Distinct sound zones: square, lanes, café, library, workshop, stream, woodland, station, harbour, riverwalk, coast and beach.
- Layer ambience by distance and time; avoid every sound playing everywhere.
- Character animation is purposeful, not constant motion.
- Water, foliage, flags, clothing, weather, lighting and crowd movement respond to context within performance budgets.
- Quiet is a valid world state.
- Captions, sound controls, reduced motion and low-effects mode are supported.
- Avoid repetitive voice loops, intrusive announcements and artificial urgency.

## 18. Android-first quality and performance

- Region streaming and level-of-detail tiers.
- High-detail interactive foreground, mid-detail neighbourhoods, simplified distant settlement and lightweight off-screen state.
- Bound active residents, wildlife, shadows, reflections, water simulation, particles, facial animation and voice playback.
- Preserve navigation/collision identity across visual quality tiers.
- Support low-memory fallback, reduced effects, pause/resume and device thermal limits.
- Asset replacement slots must allow the graphics designer's future high-quality models and environments to replace placeholders without rewriting world canon.
- No engine selection or implementation is made by this document.

## 19. Complete Emerald Valley content coverage checklist

A world-level review must confirm all of the following:
- [ ] The entire village reads as a connected settlement, not a handful of landmarks.
- [ ] All five neighbourhoods have homes, routes, resident presence and everyday life.
- [ ] Village centre has clear orientation, social life and recurring services.
- [ ] Cassidy's separate home and learner-owned plots are both represented correctly.
- [ ] Culture, creativity, learning, recreation and civic life have meaningful places.
- [ ] Workplaces, supply routes, maintenance and back-of-house functions make sense.
- [ ] Freshwater system is continuous and ecologically coherent.
- [ ] Lower estuary and harbour support the established ship-travel idea.
- [ ] Sea and beach exist beyond the built village and are reachable by connected routes.
- [ ] Working harbour and public beach are safely distinct.
- [ ] Highland, woodland, garden, river, coast and village transitions are coherent.
- [ ] Every core resident has home, work/role, relationships, interests and feasible schedule.
- [ ] Fixed and learner-selectable resident/place assignments are explicit.
- [ ] Learner custom names can be changed and reset without changing canon.
- [ ] Place activities work when no lesson is active.
- [ ] Core curriculum remains clear, fixed and accessible.
- [ ] Optional play, leisure and creative activities are meaningful but non-coercive.
- [ ] Points/upgrades affect optional development only.
- [ ] Day/night, weather and seasons create life without attendance pressure.
- [ ] Map navigation, camera, collision, access and orientation are consistent.
- [ ] Audio, animation, accessibility and Android performance tiers are specified.
- [ ] First-arrival cinematic introduces the world and Cassidy without blocking freedom.
- [ ] Content, assets and implementation remain replaceable and engine-neutral.

## 20. Remaining approvals versus work that can proceed

### Decisions established as working baseline
- Complete connected village, five neighbourhoods and surrounding countryside.
- Temperate coastal-valley direction as the current geographic baseline.
- Freshwater-to-estuary-to-sea system.
- Harbour and beach as distinct destinations.
- Normalized 0–1000 planning coordinates.
- Learner-editable core resident display names.
- Learner-selectable compatible resident presence slots.
- Cassidy remains fixed and separately housed.
- Core learning remains sequenced; leisure remains free.
- Android-first, engine-neutral, replaceable assets.

### Details that remain content-authoring or validation work
- Final names, biographies, ages, households and exact count of residents.
- Exact service staffing and schedules.
- Exact building footprints, interior room layouts and coordinates.
- Final coastal species, tide/wave detail and safety boundaries.
- Exact calendar, festival names and cultural content.
- Economy amounts, upgrade costs and reward tuning.
- Device-specific performance budgets and final engine decision.
- Voice casting, recorded dialogue and localization.
- Final art assets and designer handoff.

These are not reasons to stop designing the world. They are scoped authoring/validation tasks with clear dependencies. Do not fabricate named canon or production measurements to make the document appear finished.

## 21. Final integration acceptance criteria

Emerald Valley's blueprint is considered structurally complete when:
1. Every world system has one authoritative specification and cross-document references are consistent.
2. The normalized geography connects every major district, route, water body and destination.
3. The whole village and its outskirts have complete place-family coverage.
4. Resident, household, workplace, schedule and place relationships can be reconciled without impossible assignments.
5. Learner personalization is defined without damaging character canon.
6. The sea, beach and harbour fit one coherent coastal geography.
7. Learning, leisure, progression, home development and social life do not contradict each other.
8. Accessibility, privacy, safety and Android performance are considered throughout.
9. Open content-authoring decisions are explicit and assigned to later authoring, not left as vague foundational gaps.
10. No production or implementation is implied before explicit blueprint approval.

**This document is the integrated world-level baseline for completing Emerald Valley. Dedicated specifications remain in force for their domains. The document does not authorize implementation or production.**

## 22. Relative coordinate atlas

Detailed normalized anchors and route corridors are listed in the [Emerald Valley — Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md). Use that atlas for consistent district/place references and the 0–1000 map plane. The coordinate atlas supplements this integrated world plan; it does not replace the geographic, place, street, ecology or resident domain specifications.


## Living calendar and place operations

The day/week/season/event operating model, place-state profiles, resident schedule constraints, coastal operations, and re-entry/offline continuity rules are specified in the [Emerald Valley Living Calendar and Place Operations Masterplan](EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md). Exact clock values, named schedules and climate probabilities remain open pending their relevant approval and research gates.


## 23. Supplemental civic, healthcare and retail institutions

The whole-village plan now includes three additional candidate anchors, extending the original 50-place baseline to 53:

- **PLA-051 Emerald Valley Community School:** a genuine community school with classrooms, assembly/multipurpose space, supervised outdoor activity, reception, staff/student boundaries and safeguarding. It is not a mandatory location for the app's core language curriculum.
- **PLA-052 Emerald Valley General Hospital:** a community general hospital with a reviewed service scope, public reception/outpatient functions, controlled clinical areas and a dedicated emergency/ambulance approach. It is not a clinic reskin or a medical minigame.
- **PLA-053 Emerald Valley Mall:** a proportionate indoor shopping destination with an atrium, curated tenant mix, food court, public amenities and separate loading/back-of-house circulation. It complements rather than replaces the market and general shop.

The additions are integrated into the existing village geography and neighbourhood framework. Their candidate anchors are (610,355), (390,555) and (610,535), respectively, in the normalized 0–1000 planning plane. These are provisional planning coordinates, not surveyed footprints.

Three conceptual route corridors are added: RTE-18 to the school, RTE-19 to the hospital (including a distinct emergency vehicle approach), and RTE-20 to the mall (with separate loading access). They are not validated paths or engineered roads.

These institutions add real operational and social systems: school staff and safeguarding, healthcare roles and patient privacy, mall management/tenants and retail operations. Existing core residents are not silently reassigned to fill these jobs. Their calendars, access boundaries, staffing, environment, architecture, learning contexts and Android performance must be reconciled with the existing masterplan.

The school, hospital and mall are not curriculum gates, reward farms or required learner chores. They enrich the world and provide optional, authentic language contexts. Essential learning remains available independently of attendance, health status, property, shopping or spending.

**Historical catalogue update at this checkpoint:** 53 candidate PLA anchors, 16 GEO macro-landscape anchors and 20 proposed route corridors. This checkpoint is superseded by later scenic and cinema additions; the current authoritative baseline is 56 PLA / 16 GEO / 23 RTE in the 56/16/23 integration reconciliation. This historical section does not complete Emerald Valley or authorize implementation.


## 24. Scenic relaxation destinations and physical environment system

Two dedicated non-learning scenic destinations extend the integrated place plan:
- **PLA-054 Highridge Valley Overlook** at provisional (500,105), looking inward across the village, river corridor, garden/orchard slopes and distant highlands.
- **PLA-055 Ocean Crown Overlook** at provisional (900,735), looking outward to the ocean horizon from an elevated eastern coastal shoulder.

Proposed routes RTE-21 and RTE-22 connect them to public highland/coastal trail networks. The two destinations are distinct from PLA-046 Main Public Beach, PLA-039 Harbour Public Quay, PLA-041 Working Docks and PLA-049 Headland Viewpoint. The beach remains a shoreline recreation destination; the harbour remains a working/passenger waterfront; the new overlook is a quiet ocean-facing hilltop destination.

The [Interactive Objects and Physical Environment Blueprint](EMERALD_VALLEY_INTERACTIVE_OBJECTS_AND_PHYSICAL_ENVIRONMENT_BLUEPRINT.md) defines physical object families, interaction tiers, collision, seating, environmental response, asset replacement, accessibility and Android LOD. The [Volume 8 place dossiers](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_8.md) define the two viewpoint experiences.

Both viewpoints are non-learning leisure spaces. The learner can sit, look, listen and leave without prompts, lessons, quizzes, rewards or progression gates. The learner may invite Cassidy or any eligible resident; the character may accept, decline or be unavailable according to their own schedule, personality, boundaries and route feasibility. No penalty follows refusal; no teleporting or duplicate character presence is allowed.

**Historical working catalogue at this checkpoint:** 55 candidate PLA anchors, 16 GEO macro-landscape anchors and 22 proposed RTE corridors. This is superseded by the cinema addition (56/16/23) in the supplemental section below. Exact terrain, viewsheds, route geometry, safe edges, weather, accessibility, resident schedule compatibility and Android performance remain open. This is additive scope, not completion or implementation approval.



## Supplemental cinema integration — PLA-056 and RTE-23

The current working catalogue extends to 56 candidate places, 16 macro-landscape anchors and 23 proposed route corridors. PLA-056 Emerald Valley Cinema and Personal Theatre is proposed in the Learning and Culture Quarter at provisional (755,480), served by RTE-23. It remains separate from PLA-029 live-performance theatre and from the museum, creative studio and mall.

The cinema supports optional authored screenings and private local playback of a user-selected video. Personal media is not uploaded, shared, analysed by AI, remembered by residents or treated as learning evidence. The public foyer and screening rooms are separate from staff/projection/service spaces. See the cinema blueprint, Volume 9 dossier, Batch 13 inventory and 56/16/23 integration reconciliation.

**Open:** final siting, route geometry, public/staff boundaries, egress, accessibility, schedule, rights, audience policy, playback compatibility and Android device validation. This addition does not close the existing geographic, route, ecology or approval blockers.




## 25. Hybrid visual representation by distance

The world uses a deliberate distance-based hybrid: high-quality 2D/layered 2.5D for far valley panorama, mountain/sea horizons and distant settlement; 2.5D plus optimized 3D for semi-distant neighbourhoods and street blocks; premium stylized 3D for near, walkable, explorable locations, characters, interactive objects and interiors. Transitions must preserve the same landmark/building/character identity, world scale and lighting logic without visible popping or collision/interaction mismatch. This is a product visual requirement, not an engine selection. See the Village Visual Identity and Asset Pipeline specifications.
