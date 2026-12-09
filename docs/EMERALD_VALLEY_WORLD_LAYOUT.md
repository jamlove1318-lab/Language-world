# Emerald Valley — Spatial World Layout Plan



> **Spatial-dimension authority (9 Dec 2026):** Metric placement, site envelopes, building footprints/heights, landscape extents/elevations, water dimensions and route widths/lengths are governed by the [Dimensioned World Layout and Placement Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md). This file remains authoritative for its own domain (place behavior, geography narrative, household logic or dossier interactions), but older statements that exact physical dimensions/scale are still wholly open are superseded by that specification. Dimensions are authored design values, not a real-world survey or tested runtime geometry.

**Status:** Working spatial proposal for product-owner review  
**Purpose:** Define a coherent, expandable two-axis home-world layout before visual production or engine implementation  
**Important:** District names, relative distances, exact plot counts, scale and release scope are proposals, not locked canon.

## 1. Spatial design goals

Emerald Valley is the learner's home world: a place to return to, explore, personalize and inhabit. It is not a linear lesson map. The layout must:

- Support continuous two-axis panning across a large landscape on mobile.
- Preserve recognizable geography and orientation as the learner moves.
- Connect public places, residential spaces, nature and transport through believable paths.
- Include intentional empty learner-owned plots from the beginning, without making the valley feel unfinished.
- Give Cassidy a distinct personal home and independent routine.
- Support public building upgrades, scenario changes and learner-owned construction as separate systems.
- Provide social places where residents can have independent conversations and where learners can naturally join.
- Leave room for future districts and destinations without rebuilding the initial geography.
- Work with replaceable 2D, 2.5D and 3D presentation assets.

The map is a spatial overview, not a giant single scene that must all remain loaded at once. The runtime may stream or activate regions as needed while preserving stable world coordinates and continuity.

## 2. Working geography and orientation

Use a stable world coordinate convention. For this proposal, north is the upper edge of the map, east is right, south is lower edge and west is left. The learner can pan in both axes. This is a planning convention, not a requirement that the camera use a particular projection.

The valley is organized around a central community area, with residential space nearby, a river/green corridor, a wooded/hillside edge, and a transport/waterfront edge. Routes should branch naturally rather than form a mandatory sequence.

### Conceptual district arrangement

| Relative area | District | Main role |
|---|---|---|
| North | Emerald Highlands | Hills, forest paths, viewpoints, ecology and discovery |
| North-east | Garden and Sanctuary Quarter | Gardens, plants, wildlife sanctuary and quiet activities |
| Centre | Village Green and Community Square | Arrival, plaza, café, market and everyday social life |
| West | Residential Lanes | Learner-owned plots, homes, neighbourhood paths and shared greens |
| North-west | Cassidy's Home Enclave | Cassidy's private residence and nearby personal garden |
| East | Learning and Culture Quarter | Library, museum, theatre, studio and workshop |
| South-east | Riverwalk and Riverside Quarter | Stream, bridges, waterside paths and outdoor activities |
| South | Station and Travel Quarter | Railway station, road/bus interchange and routes beyond the valley |
| South-west | Harbour and Waterfront | Docks, boats, ships, coastal paths and water-based departures |
| Outer edges | Future expansion land | New neighbourhoods, landmarks, routes and world connections |

This is a relative arrangement. Terrain, water flow, sightlines, climate and path continuity must be checked in a future authored map bible.

## 3. Arrival and central community area

### Village Green and Community Square

This is the valley's recognizable social centre and a useful orientation landmark. It should include:

- A welcoming central green or plaza.
- Noticeboard or community-event point.
- Clear paths to café, market, residential lanes, library/culture quarter, riverwalk and transport.
- Seating, shade, public art, planting and small ambient activities.
- A visible but non-intrusive orientation aid for first visits.

The first arrival point should help the learner understand the geography without turning the entire map into a tutorial corridor. Cassidy's cinematic introduction may lead into this space, but Cassidy should not permanently occupy the square or be required for the valley to feel alive.

### Café

The café is a high-priority recurring social location, not a one-time lesson destination. It should support:

- Resident-to-resident conversations at different times.
- Regulars, staff, visitors and occasional new faces.
- Changing table groups, menu topics, community news and small events.
- Learner observation, natural conversation entry, optional language help and deliberate role-play.
- Interior and exterior seating, counter service and a readable connection to the square.

Its upgrades may add seating, a patio, menu options, kitchen capacity, events, accessibility features and new scenario variants. Upgrades can create new social opportunities, but must not gate essential learning.

## 4. Public places and shared buildings

### Market Street

A compact market street or market court connects the square to the culture quarter. Candidate spaces include produce stalls, bakery, general shop, flower stand and rotating vendors. It supports everyday transactions, descriptions, quantities, preferences, polite requests and resident encounters.

### Library and learning/culture quarter

The library is a calm public destination with reading areas, study tables, listening corners, archives and resident-led events. Nearby candidate buildings:

- Museum or local history gallery.
- Small theatre or performance hall.
- Creative studio for art, postcards, comics and projects.
- Workshop or maker space for construction and practical vocabulary.
- Puzzle/investigation venue for optional mysteries.

These are experiences and public facilities, not separate mandatory lesson menus. Each can host stories, culture, games, creative activities and optional learning.

### Community facilities

Potential later additions include a clinic/pharmacy for carefully authored everyday scenarios, community hall, sports ground, music venue and public services. Their inclusion and age-appropriate content require separate review.

## 5. Residential spaces and learner-owned plots

### Residential Lanes

The residential area should feel like a lived-in neighbourhood rather than a row of identical purchase pads. Use varied plot shapes, gardens, shared paths, trees, small public greens and sightline breaks.

Empty plots must be deliberately designed as available places: maintained ground, boundary markers, subtle signs or a visible foundation/landscape cue. They should look like intentional opportunities, not missing assets.

### Learner-owned property

The learner may acquire and personalize designated plots with houses, buildings, gardens, decorations, furniture and functional objects. This is a separate ownership domain from shared public building upgrades.

A future placement system must define:
- Plot boundaries and allowed footprint.
- Placement grid or free-placement rules.
- Collision, path access, entrances and emergency/service clearance.
- Inventory, storage, relocation and replacement.
- Ownership persistence, purchase confirmation and interrupted transaction recovery.
- Functional versus decorative item behaviour.
- Upgrade levels, capacity and content compatibility.
- Accessible interaction targets and camera framing.

Personal property should have meaningful uses: private practice, creative work, collections, gardening, hosting approved activities or quiet reflection. It must not become a paywall for essential curriculum, social belonging or basic accessibility. Prices, plot count, acquisition method and economy remain open.

## 6. Cassidy's home enclave

Cassidy's residence is a distinct personal home, not a learner-owned plot, public building or purchasable reward. The proposed north-west enclave offers a recognizable, quieter residential setting while remaining connected to the village by a clear path.

Her home should support her independent life and canon:
- Bedroom.
- Library/study.
- Kitchen.
- Other rooms only where consistent with her approved character design and story.
- Personal garden or small outdoor area if approved.
- Objects, routines, reading, cooking, quiet scenes and story moments.

Access respects her boundaries and context. She may invite the learner into appropriate spaces; she is not permanently waiting at the door or in one room. The location should be physically coherent and explorable, with appropriate collision and interior transitions.

## 7. Nature, ecology and discovery

### Emerald Stream and Riverwalk

A stream or river corridor should be a major geographic feature, not merely decorative water. It creates bridges, paths, sound zones, gathering points, plant habitats and route choices. The exact water source and direction of flow need a terrain and hydrology pass.

### Gardens and Sanctuary

The garden quarter supports planting, seasonal change, pollinators, quiet activities and optional learner-owned gardening where appropriate. A sanctuary can support authored wildlife observation and care experiences without turning animals into props.

### Emerald Highlands and forest

The northern edge provides trails, lookout points, forest clearings, caves or sheltered discoveries only where they fit the world bible. Use distance layers and sightlines to make the valley feel larger than the immediately accessible area. Wildlife, weather, plant growth and ambient sound should follow coherent world rules.

Nature spaces should offer experiences even when no lesson or resident conversation is active.

## 8. Station, roads and harbour

### Railway station

The station is the primary candidate for the cinematic train journey to another language world. Include a forecourt, ticket/arrival area, platform(s), waiting space, signs, staff and a believable connection to the village road/path network.

### Road and bus interchange

Local roads connect districts and support cars, buses and other suitable transport. A bus stop or small interchange near the station can support local travel scenarios. Vehicles should follow safe, legible routes and not make pedestrian spaces unpleasant.

### Harbour and ship docks

The south-west waterfront provides a distinct sea-facing transport route. Include a dock, quay, mooring area, passenger boarding point and working harbour atmosphere. Ships are appropriate for island, coastal and sea-connected destinations; they should not be inserted into destinations where geography makes no sense.

The harbour must have a believable waterway connection and a pedestrian route back to the square and station. Ship journeys should have their own cinematic beats and travel state, not be a reskinned train sequence.

An airport/airfield is not assumed for the initial valley. It remains a future option if world geography and travel needs justify it.

## 9. Route network and wayfinding

Use a small number of clear primary routes plus secondary paths:

- Square ↔ Café ↔ Market Street.
- Square ↔ Residential Lanes ↔ learner plots.
- Residential Lanes ↔ Cassidy's home path, with privacy-aware access.
- Square ↔ Library/Culture Quarter.
- Square ↔ Riverwalk ↔ Gardens/Sanctuary.
- Square ↔ Station/Bus interchange.
- Station/road network ↔ Harbour/Waterfront.
- Nature trails ↔ Highlands and future outer-edge destinations.

Paths should intersect at recognizable nodes. Avoid long dead ends unless they intentionally lead to a viewpoint, private home, hidden discovery or future expansion boundary. Learners should be able to understand where they are through landmarks, map labels, a minimap/overview when needed and accessible navigation alternatives to fine camera gestures.

## 10. Location-scene presentation on mobile

The valley overview and individual location scenes are different navigation surfaces:

- **Valley overview:** two-axis panning, with zoom or overview options only if usability testing supports them.
- **Individual location:** horizontal/landscape-oriented scene presentation on mobile, supporting horizontal movement/scroll where the location extends beyond the viewport.
- **Interior:** connected rooms and floors where relevant, with clear exits and spatial orientation.
- **Transitions:** show the relationship between the map location and the scene entered; preserve a clear return route.

Do not assume the entire application is locked to landscape. Device rotation, orientation lock and a landscape scene viewport remain open alternatives for real-device testing.

## 11. Upgrade and animation integration

Shared public buildings, learner property and Cassidy's home have separate ownership and change rules.

Public upgrades may change building appearance, interior, equipment, capacity, accessibility, activities, dialogue opportunities and scenario variants. Learner property may change through owned construction and item placement. Cassidy's home changes only through authored character/story development and approved content.

Animation coverage applies across the map and locations: residents, wildlife, foliage, water, weather, vehicles, ships, doors, construction, object interactions, social conversations, stories, games, learning feedback and transitions. Motion should communicate state and intent, not run constantly. Provide reduced-motion alternatives, skip/pause for nonessential cinematics, interruption recovery and performance tiers.

## 12. Living social spaces

The layout should make recurring social life spatially legible:
- Café: regular conversations, staff routines and changing groups.
- Market: vendor relationships, deliveries, customer interactions and community news.
- Library: recommendations, study groups, readings and quiet exchanges.
- Square: public announcements, chance meetings, events and celebrations.
- Station: arrivals, departures, travel questions and reunions.
- Harbour: crews, visitors, weather and ship-related activity.
- Gardens: neighbours, gardeners, nature guides and seasonal events.

The Living Conversation System determines dialogue and learner participation; the spatial plan provides believable places, routes, schedules and social groupings. Neither system should require a lesson to activate a location.

## 13. Release staging proposal

### Foundational valley slice

A candidate initial scope for review:
- Village Green and Community Square.
- Café with recurring social life.
- Market Street or a compact market area.
- Library.
- A small connected residential lane with at least one learner plot concept.
- Cassidy's home exterior and required approved interior rooms.
- Stream/riverwalk segment and one garden/nature space.
- Railway station and a minimal but coherent departure/arrival environment.
- A small harbour/dock only if the first-release travel route requires it; otherwise reserve its land and geography now.

### Later expansion

Potential additions:
- More learner plots, house styles and functional property.
- Museum, theatre, studio and workshop.
- Full sanctuary and highlands/forest trail network.
- Larger harbour and ship routes.
- Additional neighbourhoods, public facilities, festivals and outer districts.
- Further transport infrastructure if justified.

This staging is a planning proposal. It must be reconciled with release budget, content capacity, target Android performance and the first destination world.

## 14. Decisions still open

- Exact world scale, coordinates, projection and camera behaviour.
- Final district names and terrain/water layout.
- Number, size, placement and acquisition rules for learner plots.
- First-release building and interior count.
- Which public buildings and scenarios have upgrade trees.
- Point economy, costs and earning rules.
- Whether the harbour is included in the first playable release.
- Device-orientation behaviour for location scenes.
- Target Android performance tiers and streaming budgets.
- Exact resident population, schedules and social groupings.

No visual production, asset creation, engine experiment or implementation is authorized by this proposal. It is a reviewable spatial blueprint.


## 15. Whole-village requirement — complete settlement, not a destination cluster

The product-owner clarification is explicit: **Emerald Valley is the whole village. It must not be reduced to a handful of featured locations or a small hub surrounded by empty space.** The café, library, market, station and harbour are landmarks within a broader settlement. They are not the village itself.

The map must communicate a coherent, inhabited place at village scale. It needs connective tissue between named destinations: residential streets, lanes, footpaths, courtyards, gardens, small greens, front doors, shopfronts, workspaces, service buildings, ordinary meeting points, edges of settlement and transitions into countryside. The learner should be able to wander through these spaces and discover small moments without every space being a formal activity or lesson.

### 15.1 Village structure and neighbourhoods

Treat the following as planning zones, not isolated menu destinations. Boundaries should blend naturally and some uses may mix within the same street.

- **Village centre:** central square/green, café, shops, market street, small services, noticeboards, public seating and civic gathering points.
- **Residential neighbourhoods:** multiple streets or lanes with varied homes, front gardens, shared courtyards, small parks, footpaths, neighbourly spaces and learner-owned plots integrated into the settlement. Avoid making every home a learner purchase; residents need their own believable homes.
- **Community and civic quarter:** library, community hall, local administration/service points, gathering rooms and other facilities appropriate to the village's size and culture.
- **Work and commerce areas:** shops, bakery, workshop, studios, small businesses, storage/delivery areas and places where residents have believable jobs and routines.
- **Culture and recreation:** museum or local heritage space, performance venue, play/sports areas, creative spaces, public art and event grounds where justified.
- **Nature woven through the village:** gardens, planted streets, stream edges, bridges, ponds or other water features if geographically justified, woodland paths, small fields and green corridors.
- **Village edge and countryside:** farms/orchards or other locally suitable land use, trails, overlooks, woodland, open land and routes that make the settlement feel situated in a larger landscape.
- **Transport and arrival edges:** station, road/bus connections and harbour/docks where geography supports them, integrated into the village rather than floating as isolated travel menus.

Exact buildings and land use must be authored to fit Emerald Valley's final climate, terrain, culture, economy and story. The list is a completeness framework, not an instruction to add every possible facility.

### 15.2 Everyday village fabric

A complete village needs ordinary spaces that are not all labelled attractions. Examples include residential frontages, doorways, porches, balconies, fences, alleys and small courtyards; benches, crossings, street lamps, signs and appropriate street furniture; gardens, planting beds, trees, hedges, paths, stairs, ramps and retaining walls; back-of-house spaces for shops and public buildings; informal meeting places, quiet corners, viewpoints, shortcuts and places to sit or observe daily life.

Not every door needs a fully simulated interior. Use a deliberate mix of explorable interiors, meaningful exterior interactions, visible lived-in spaces and authored background façades. Clearly communicate which spaces can be entered. Avoid false doors that appear interactive but have no meaningful response.

### 15.3 Residents distributed across the whole village

Resident homes, work, errands, recreation and social routines must be distributed across neighbourhoods and village zones. The café should not be the only place where the population appears alive. Residents may leave home, commute, work, shop, visit friends, walk, tend gardens, attend events and return home according to authored routines and bounded simulation.

Living conversations should emerge at appropriate locations across the village: a shop counter, a street corner, a workshop, a garden, the library, a bus stop, the square or the harbour. The social system should understand spatial plausibility and resident schedules. It must not teleport everyone to a few hotspots just to make them visible.

### 15.4 Completeness and progressive detail

The whole village should be geographically present and coherent as a settlement, even if some regions have lower interaction density or are expanded in later content releases. Distinguish world completeness (coherent districts, streets, neighbourhoods, routes, terrain, landmarks and believable edges), interaction depth (selected buildings and activities receive richer simulation first), and content expansion (future updates add residents, interiors, stories, businesses and events without making the initial map feel like a disconnected demo hub).

Do not present a tiny cluster of five or six buildings as the complete Emerald Valley. Do not fill the map with meaningless empty terrain merely to claim scale. Every visible area should have a deliberate purpose, visual identity, route logic, environmental detail or a clear future-expansion treatment. The first release should represent the whole village at a coherent baseline level, while selected locations can have deeper interaction systems.

### 15.5 Village-scale acceptance checks

- The learner can recognize Emerald Valley as a complete village, not a menu of isolated destinations.
- There are multiple connected residential streets/lanes and homes belonging to residents as well as designated learner plots.
- Public, commercial, civic, cultural, recreational, natural and transport spaces are integrated into a coherent geography.
- Everyday details and small discoveries make routes between major places worthwhile.
- Residents are distributed across homes, workplaces and public places with plausible routines.
- The map supports meaningful two-axis exploration and accessible wayfinding.
- Low-interaction areas still look intentional and geographically complete.
- The village can expand without breaking its established streets, routes, resident addresses or spatial continuity.
- Performance budgets use streaming, level-of-detail and activation strategies rather than shrinking the village to a few screens.

This whole-village requirement supersedes any interpretation of the earlier foundational slice as a small set of locations constituting all of Emerald Valley. Release staging may prioritize interaction depth, but must preserve the complete village identity and geography.


## 16. Resident population and community structure

The village's streets and buildings must be populated by a believable community. Resident homes, households, workplaces, social circles, daily routines and community events are distributed across multiple neighbourhoods. The population uses authored tiers—core recurring residents, supporting recurring residents, occasional visitors and ambient population—so character quality and simulation cost can be balanced without arbitrary headcount promises. The learner's own plots are additional to resident housing, and Cassidy's home remains separate. See [Emerald Valley — Residents, Neighbourhoods and Community Bible](EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md) for resident identity contracts, social graph, routine design, work/service structure, autonomy, event life and simulation tiers.


## 17. Candidate neighbourhood identities

To move beyond generic districts, the village can be authored around several neighbourhood identities. These names and placements are provisional; the final geography must be drawn as one connected settlement with varied architecture, terrain and social life.

- **Old Village / Centre Lanes:** older, closely connected streets around the square, with mixed homes, small shops, the café, everyday services and familiar meeting points. This is the social heart, not the whole village.
- **Brookside:** homes and footpaths near the stream, bridges and green corridor. The area should feel calm and connected to the centre, with appropriate flood/terrain logic and water-edge safety.
- **Garden and Orchard Lanes:** lower-density residential edges blending into gardens, cultivated land or orchards if supported by the world bible. It can support gardening, seasonal change and outdoor community activity.
- **Highland Edge:** homes or small clusters near rising terrain and forest paths, with distinct views and access routes. Avoid isolating residents from services or making this a disconnected scenic set.
- **Station/Harbour Quarter:** working and residential streets near transport infrastructure, with appropriate noise transitions, services, workers' homes and visitor accommodation if the geography supports it.

These are planning identities, not a requirement for five isolated zones or equal population. Some may merge; new ones may emerge after terrain and population planning. Cassidy's home should remain a distinct authored residence within a believable residential context, not a gated neighbourhood themed only around her. Learner-owned plots should be distributed deliberately and not displace resident housing.

## 18. Whole-village planning safeguards

- Design terrain, water, street hierarchy and neighbourhood adjacency before filling the map with buildings.
- Ensure every neighbourhood has more than one plausible route to the village's shared services where geography allows.
- Use a hierarchy of main streets, local streets, pedestrian lanes, trails and service access; do not make every path equally wide or visually prominent.
- Provide quiet areas and lively areas with gradual sound/activity transitions.
- Avoid placing all useful activities in the central square; each neighbourhood should have reasons to visit and recognizable local identity.
- Make the village legible through landmarks, sightlines, signs and map support without turning it into a rigid guided route.
- Reserve future expansion edges while ensuring the initial whole-village map has coherent boundaries and believable countryside transitions.
- Keep resident housing, public buildings, learner property and Cassidy's residence distinct in the spatial and ownership data.

## 19. Rich village visual identity

Emerald Valley must read as a richly authored village, not a luxury bungalow colony, generic suburb, theme park or sparse destination hub. Richness comes from human-scale architectural variety, craftsmanship, layered streets, courtyards, gardens, lived-in public spaces, resident activity, material quality and environmental storytelling—not oversized villas or expensive finishes.

Homes should be varied and characterful: compact attached/semi-attached homes, modest detached homes, shop-homes, courtyard homes, worker/craft homes and a small number of larger family homes. Use coherent rooflines, balconies, porches, shutters, window boxes, awnings, signs, fences, gates, planting, small courtyards and locally appropriate materials. Avoid identical house rows, giant private lawns and repeated gated compounds.

Street richness includes main streets, neighbourhood lanes, pedestrian shortcuts, courtyards, pocket greens, river/garden paths, bridges, steps and accessible routes. Include useful street furniture, lamps, paving, drainage, benches, shop displays, delivery activity, trees and small social spaces. Details must have a reason and preserve route readability.

The people must be visually authored individuals, not generic NPCs: recognizable faces and silhouettes, varied hair, proportions, clothing, accessories, posture, gait, expressions, gestures and occupation-linked actions. Wardrobes must fit character, climate, culture and work; avoid stereotype and superficial recolour-only differentiation. Core recurring residents receive stronger facial and animation coverage; supporting and ambient populations use appropriate fidelity tiers while retaining authored variation.

See [Village Visual Identity and Art Direction](EMERALD_VALLEY_VILLAGE_VISUAL_IDENTITY.md) for the full architecture, resident appearance, animation, interior, asset and Android-quality requirements.

## 20. Street, access and transport network

The village must be authored as a connected street-and-path network rather than isolated destination scenes. A hierarchy of village main streets, neighbourhood streets, narrow lanes, pedestrian passages, nature trails and service access provides different rhythms and uses. The central square is an orientation node, not a mandatory chokepoint; residential streets should offer multiple plausible connections where terrain allows. Brookside paths, bridges, garden/orchard routes, highland trailheads, station approaches and harbour links must follow believable terrain and land-use logic.

Walking is the primary way to inhabit the village. Vehicle and delivery access should complement pedestrian-first public spaces rather than dominate them. Routes need crossings, accessible alternatives, clear landmarks, resident home/work links, service access and safe water/terrain boundaries. Journeys between locations are part of the experience and can contain small discoveries and everyday resident activity without forcing constant interaction.

See [Emerald Valley — Street, Access and Transport Network Plan](EMERALD_VALLEY_STREET_AND_TRANSPORT_NETWORK.md) for the candidate network topology, route hierarchy, nodes, accessibility, vehicle coexistence, resident movement and spatial authoring contracts. Normalized district/place anchors and route corridors are now established in the Relative Coordinate Atlas; detailed terrain geometry and building footprints remain open.


## 21. Building and place catalogue

The whole-village layout must be populated as a coherent settlement, not a small collection of landmark buildings. Homes and everyday street fabric sit alongside commerce, workplaces, civic/community services, culture/recreation, nature, transport/logistics and a small number of justified discoveries. Each place needs a purpose, neighbourhood relationship, resident/service coverage, access tier, activity rhythm and appropriate visual/audio/animation depth.

See [Emerald Valley — Building and Place Catalogue](EMERALD_VALLEY_BUILDING_AND_PLACE_CATALOGUE.md) for the candidate place families, access tiers, neighbourhood coverage, place-record contract, upgrade/ownership boundaries and review criteria. The catalogue is provisional; it does not lock building counts, exact locations, costs, interiors or production scope.

## 22. Natural landscape and ecology

The complete village must sit within a coherent natural landscape. Terrain, water flow, habitats, vegetation, wildlife, weather, seasons and environmental discoveries shape neighbourhood placement, street routes, resident routines and the atmosphere between destinations. Nature is woven through streets, courtyards, stream edges, gardens, woodland, highland paths and settlement boundaries; it is not merely a scenic border or a compulsory task list.

See [Emerald Valley — Natural World, Landscape and Ecology Bible](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md) for the landscape hierarchy, watershed requirements, habitat network, plant and wildlife authoring, seasonal profile, environmental storytelling, accessibility, ecological review and Android simulation tiers. Climate, exact terrain, species and map geometry remain open decisions.


## 23. Complete geographic and neighbourhood masterplan

The connected spatial proposal is consolidated in [Emerald Valley — Complete Geographic and Neighbourhood Masterplan](EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md). It reconciles the valley landform hypothesis, neighbourhood roles and adjacency, street/path network, transport corridors, resident and service distribution, settlement density, nature integration and mobile map requirements. It also records the navigable-water dependency for the ship harbour. The masterplan is provisional; the integrated baseline adopts a temperate coastal valley, freshwater-to-estuary-to-sea water system and normalized district anchors; detailed terrain, elevation, neighbourhood edges and building footprints remain subject to review.

## 24. Residential and housing masterplan

The [Emerald Valley — Complete Residential and Housing Masterplan](EMERALD_VALLEY_RESIDENTIAL_AND_HOUSING_MASTERPLAN.md) develops the residential fabric across the provisional neighbourhoods: housing grain and typologies, household/home records, frontages and public-to-private thresholds, gardens and shared courts, residential route connections, interior access tiers, Cassidy's separate personal home, and learner-owned plots. It preserves a rich, lived-in, human-scale village character and keeps architecture, household assignments and plot counts provisional; use the adopted geographic baseline and coordinate atlas for relative placement while detailed footprints remain to be authored.

## 25. Integrated neighbourhood composition and everyday life

The [Emerald Valley — Neighbourhood Composition and Everyday Life Plan](EMERALD_VALLEY_NEIGHBOURHOOD_COMPOSITION_AND_LIFE_PLAN.md) integrates the five candidate neighbourhoods across housing, services, resident presence, daily activities, routes, ecology, atmosphere and contextual language experiences. It describes how the Old Village/Centre Lanes, Brookside, Garden and Orchard Lanes, Highland Edge, and Station and Harbour Quarter can feel distinct while remaining one connected settlement. The plan is provisional and does not lock boundaries, coordinates, content counts or canon.

## 26. Integrated world baseline and normalized district anchors

Use [Emerald Valley — Complete World Integration and Spatial Masterplan](EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md) as the world-level spatial baseline. It establishes a normalized 0–1000 planning plane, district anchor coordinates, the temperate coastal-valley direction, the freshwater-to-estuary-to-sea relationship, the lower estuary harbour and the public beach beyond the village. The earlier conceptual district arrangement remains valid as a relationship diagram; use the integrated anchor table for current relative placement. These are planning coordinates, not engine units or surveyed geometry.

## 27. Detailed relative coordinate atlas

Use the [Emerald Valley — Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md) for normalized anchors for major place clusters, connected route corridors, waterways, relative elevation bands and sightline/accessibility checks. The conceptual district table in this document remains an overview; the coordinate atlas is the current detailed relative placement reference.
