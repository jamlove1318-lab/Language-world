# Language World

A living, explorable universe where people learn languages by inhabiting distinct worlds, meeting people, discovering places, and sharing meaningful experiences.

## Core vision

This is not a conventional language-learning dashboard with a world map attached. The world is the primary experience. Learning happens through exploration, stories and mysteries, games, conversations, creative work, cultural experiences, discovery, and everyday life. Cassidy is the heart of this universe; residents are one part of its much larger cast and world—not the whole experience.

## World structure

- **Emerald Valley** is the home world: the emotional anchor and place to return to.
- Every language has its own distinct world, with its own geography, climate, ecosystems, architecture, settlements, inhabitants, culture, soundscape, stories, landmarks, and learning experiences.
- Worlds may share underlying technology, but must not become reskinned copies of one generic map.
- Travel between worlds should feel meaningful and preserve continuity.

## Cassidy

Cassidy is a central **human female character** with physical presence in the world. She is not an animal, mascot, decorative reward, or chatbot widget.

Her canonical design and character details are maintained in the GoPAL-AI reference repository. Those references are the source of truth; do not redesign her. The new project will build an independent character runtime around her identity, personality, autonomy, movement, expressions, conversations, memory, relationships, and participation in world life.

## Technology principles

- **No Expo.** The engine/runtime is an explicit architecture decision and must be selected through Android proof-of-concept testing.
- Evaluate suitable candidates (including Godot, Unity, and Unreal) against real device performance, rendering, animation, interaction, scene transitions, loading, memory, battery/thermal behavior, build size, and low-end fallbacks.
- Use 2D, 2.5D, and 3D where each is appropriate.
- Start with replaceable low-poly/placeholders; establish asset manifests, dimensions, origins, collision, animation, and scene contracts before polishing content.
- Keep simulation/domain logic independent from rendering.
- Design for local-first persistence, versioned data, and explicit synchronization.

## Reference repository boundary

GoPAL-AI is a **read-only idea reference**. Transfer product ideas, experience patterns, and lessons only. Do not transfer its code, images, models, audio, media, other assets, or production pipeline. Do not modify GoPAL-AI. Reimagine and improve selected ideas here; do not copy its implementation.



## Current Emerald Valley browser prototype

- [Open the live browser preview](https://jamlove1318-lab.github.io/Language-world/) — use landscape orientation for exploration.
- [Preview visual quality audit](docs/EMERALD_VALLEY_PREVIEW_QUALITY_AUDIT.md) — records the first correction pass and remaining gaps.
- [Preserved pre-correction preview](preview/baseline-2026-12-10.html) — retained for direct comparison.
- [Canonical 23-route preview data](test/data/route-network.js) — generated from the authored route atlas.

## Project status

The project is in blueprint consolidation and product-definition stage. Emerald Valley now has integrated world geography, normalized planning anchors, a complete candidate place portfolio, resident/community systems, coastal region, learner personalization rules and cross-domain specifications. The blueprint still requires final content/quality review and explicit product-owner approval before implementation. No engine has been selected; the eventual first implementation milestone should be a measured Android vertical slice, not a large speculative scaffold.

See [Foundation](docs/FOUNDATION.md), [Architecture Decisions](docs/ARCHITECTURE_DECISIONS.md), [Source Audit](docs/SOURCE_AUDIT.md), and [Roadmap](docs/ROADMAP.md).

## Audit documents

- [Source repository audit](docs/SOURCE_AUDIT.md)
- [GoPAL-AI Idea Recovery and Transfer Audit](docs/GOPAL_IDEA_RECOVERY_AUDIT.md) — recovered product ideas, experience patterns, evidence limits, failure lessons, and explicit no-assets transfer decisions.
- [Blueprint Reconciliation](docs/BLUEPRINT_RECONCILIATION.md) — missing product decisions, document inconsistencies, and the remaining approval path.
- [Technical Architecture](docs/TECHNICAL_ARCHITECTURE.md) — engine-neutral domain, runtime, data, event, content, privacy, and testing architecture.
- [UX and Accessibility](docs/UX_AND_ACCESSIBILITY_SPEC.md) — user journeys, navigation principles, accessibility, localization, and recovery UX.
- [Product systems audit — Cassidy, living world, relationships, and learning](docs/PRODUCT_SYSTEMS_AUDIT.md)
- [Architecture decisions](docs/ARCHITECTURE_DECISIONS.md)
- [Project roadmap](docs/ROADMAP.md)
- [Android-first engine evaluation](docs/ENGINE_EVALUATION.md)
- [Cinematic experience blueprint](docs/CINEMATIC_EXPERIENCE_BLUEPRINT.md)
- [Graphics and asset handoff standard](docs/ASSET_HANDOFF_STANDARD.md)
- [Replaceable assets and cinematic pipeline](docs/ASSET_AND_CINEMATIC_PIPELINE.md)


## GoPAL-AI source archive review

The new build preserves the valuable product ideas from the original repository while rejecting its old implementation and 3D production pipeline. See the [GoPAL-AI Archive → Language-world Product Gap Audit](docs/GOPAL_ARCHIVE_TO_LANGUAGE_WORLD_GAP_AUDIT.md) for recovered requirements, evidence boundaries, missing systems, cinematic travel, and the placeholder-to-final asset strategy.


- [Living Conversations and Resident Social Life](docs/LIVING_CONVERSATIONS_AND_RESIDENT_SOCIAL_LIFE.md) — AI-grounded resident-to-resident and learner conversations, continuity, learning, safety and privacy.


- [Emerald Valley — Spatial World Layout Plan](docs/EMERALD_VALLEY_WORLD_LAYOUT.md) — working district map, connections, residential plots, Cassidy's home, nature, transport and release staging.


- [Emerald Valley — Spatial World Layout Plan](docs/EMERALD_VALLEY_WORLD_LAYOUT.md) — includes the whole-village requirement: neighbourhoods, resident homes, streets, everyday spaces, workplaces, nature and countryside, not only featured destinations.


- [Emerald Valley — Residents, Neighbourhoods and Community Bible](docs/EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md) — population tiers, neighbourhoods, households, resident identities, relationships, routines, community events and simulation.


- [Emerald Valley — Residents, Neighbourhoods and Community Bible](docs/EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md) — provisional neighbourhood identities, population tiers, households, resident relationships and village life.

- [Emerald Valley — Village Visual Identity and Art Direction](docs/EMERALD_VALLEY_VILLAGE_VISUAL_IDENTITY.md) — rich village architecture, human-scale homes, layered streets, distinctive residents, clothing, animation, interiors and mobile visual-quality standards.

- [Emerald Valley — Street, Access and Transport Network Plan](docs/EMERALD_VALLEY_STREET_AND_TRANSPORT_NETWORK.md) — connected streets, neighbourhood routes, pedestrian priority, accessibility, wayfinding and resident movement.
- [Emerald Valley — Natural World, Landscape and Ecology Bible](docs/EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md) — terrain, watershed, habitats, vegetation, wildlife, seasons, environmental discoveries and mobile ecology requirements.
- [Emerald Valley — Complete Geographic and Neighbourhood Masterplan](docs/EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md) — integrated valley geography, neighbourhood adjacency, waterways, transport corridors, settlement grain, resident distribution and mapping workflow.

## Project documentation

- [Master Blueprint](docs/MASTER_BLUEPRINT.md) — central product specification (working draft; not approved for implementation).
- [Blueprint Work Register](docs/BLUEPRINT_WORK_REGISTER.md) — tracks research, supporting specifications, open decisions, and approval gates.
- [Emerald Valley Blueprint Consistency and Completion Audit](docs/EMERALD_VALLEY_BLUEPRINT_CONSISTENCY_AND_COMPLETION_AUDIT.md) — reconciles established decisions, remaining content work, approval gates and validation requirements.
- [Emerald Valley Canonical Place Register](docs/EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md) — indexes all 50 spatial anchors and defines the place-by-place authoring and completion requirements.
- [Cassidy Character Bible](docs/CASSIDY_CHARACTER_BIBLE.md) — independent working character specification, pending review.
- [World & Universe Bible](docs/WORLD_UNIVERSE_BIBLE.md) — universe structure, Emerald Valley foundation, and distinct world-authoring standard.
- [Experience Catalogue](docs/EXPERIENCE_CATALOGUE.md) — experience families, 60 research game seeds, learning integration, authoring, persistence, accessibility, and quality gates.
- [Learning Design](docs/LEARNING_DESIGN.md) — language capability evidence, adaptive practice, assessment limits, speech honesty, privacy, and accessibility.
- [World Simulation Specification](docs/WORLD_SIMULATION_SPEC.md) — world time, weather, seasons, resident life, ecology, plants, events, and offline continuity.
- [World Objects and Spaces](docs/WORLD_OBJECTS_AND_SPACES.md) — spatial hierarchy, buildings/interiors, object lifecycles, interactions, navigation, inventory, and replaceable assets.
- [Travel Experience Specification](docs/TRAVEL_EXPERIENCE_SPEC.md) — inter-world routes, transport, cinematic journeys, arrival, and interruption-safe handoff.
- [Audio, Voice, and Soundscape](docs/AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md) — world sound identity, music, character voice, learning audio, captions, and accessibility.
- [Narrative and Story Continuity](docs/NARRATIVE_AND_STORY_CONTINUITY_SPEC.md) — world canon, mysteries, clues, meaningful choices, resident stories, and long-term continuity.

- [Persistence, Privacy, and Synchronization](docs/PERSISTENCE_PRIVACY_AND_SYNC.md) — learner identity, offline-first data, sync/conflicts, memory provenance, privacy, security, export, deletion, and recovery.

- [Creative Experiences and Personal Archive](docs/CREATIVE_EXPERIENCES_AND_PERSONAL_ARCHIVE.md) — journal, phrasebook, postcards, comics, collections, museum, time capsules, transcript archive, editable source, media lifecycle, privacy, and cultural integrity.

- [Product Scope and Release Definition](docs/PRODUCT_SCOPE_AND_RELEASE_DEFINITION.md) — Emerald Valley as home, broad learning choices, points, upgradeable buildings/scenarios, and the first-release framework.


The product direction also includes a fixed but varied learning progression (character meetings, stories, audio, quizzes, puzzles, games, and renewed resident interactions), a two-axis scrollable Emerald Valley map, learner-buildable plots and houses/items, Cassidy's own home, and animated experiences throughout. See the Product Scope, Experience Catalogue, World Objects and Spaces, UX, Cassidy, and World Universe specifications for details.


- [Emerald Valley — Building and Place Catalogue](docs/EMERALD_VALLEY_BUILDING_AND_PLACE_CATALOGUE.md) — whole-village homes, commerce, workplaces, civic and cultural places, nature, transport, access tiers, resident/service coverage, upgrades and authoring contracts.


- [Emerald Valley — Resident-to-Place Coverage and Everyday Life Plan](docs/EMERALD_VALLEY_RESIDENT_TO_PLACE_COVERAGE_PLAN.md) — households, resident population tiers, occupations, service coverage, social relationships, daily routines, movement, AI knowledge boundaries and whole-village community life.


- [Emerald Valley — Services, Occupations and Daily Activity Matrix](docs/EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md) — language-first design for village services, occupations and everyday activities while preserving free exploration, play, creativity and learner choice.


- [Language Learning Across the Universe — Integrated Learning World Plan](docs/LANGUAGE_LEARNING_ACROSS_THE_UNIVERSE.md) — the product-wide relationship between structured language learning, free exploration, dedicated language worlds, stories, residents, games, culture, creativity, travel, evidence and learner agency.

- [Emerald Valley — Complete Residential and Housing Masterplan](docs/EMERALD_VALLEY_RESIDENTIAL_AND_HOUSING_MASTERPLAN.md) — residential neighbourhood structure, housing typologies, household coverage, gardens and shared courts, home privacy, Cassidy's separate home, learner-owned plots, placement safeguards and Android visual/simulation tiers.

- [Emerald Valley — Neighbourhood Composition and Everyday Life Plan](docs/EMERALD_VALLEY_NEIGHBOURHOOD_COMPOSITION_AND_LIFE_PLAN.md) — integrates residential fabric, places and services, residents, routes, natural systems, daily activity, learning freedom and atmosphere across the five candidate neighbourhoods.

- [Emerald Valley — Complete Place and Landmark Masterplan](docs/EMERALD_VALLEY_COMPLETE_PLACE_AND_LANDMARK_MASTERPLAN.md) — neighbourhood-aware candidate portfolio for anchor places, local services, public spaces, nature destinations, transport gateways, special discoveries, resident use, access tiers and repeat visits.

- [Emerald Valley — Place Activity and Interaction Blueprint](docs/EMERALD_VALLEY_PLACE_ACTIVITY_AND_INTERACTION_BLUEPRINT.md) — defines operational, social, learner, language, leisure and repeat-visit activity at candidate places throughout the village.

- [Emerald Valley — Resident Roster and Household Masterplan](docs/EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md) — defines the resident tiers, household model, candidate role coverage, neighbourhood distribution, social graph, independent daily lives and character authoring gates.

## Emerald Valley living world operations

- [Living Calendar and Place Operations Masterplan](docs/EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md) — day, week, season, events, resident routines, venue operations, coastal rhythm and re-entry rules.

## Emerald Valley character and coastal expansion

- [Emerald Valley — Character Design and Personality Bible](docs/EMERALD_VALLEY_CHARACTER_DESIGN_AND_PERSONALITY_BIBLE.md) — resident visual/personality/voice/animation identity, learner-editable core-resident display names, and compatible learner-selected place assignments.
- Emerald Valley's working geographic baseline is a temperate coastal valley with northern highlands, a freshwater-to-estuary water system, a navigable harbour and a sheltered sea bay with a public beach beyond the village. See the Complete World Integration Masterplan and Relative Coordinate Atlas; detailed terrain and ecology remain subject to review.

- [Emerald Valley — Coastal Region and Beach Masterplan](docs/EMERALD_VALLEY_COASTAL_REGION_AND_BEACH_MASTERPLAN.md) — the sea-and-beach destination beyond the village, its geographic relationship to the harbour, routes, ecology, activities, safety and open decisions.

- [Emerald Valley — Complete World Integration and Spatial Masterplan](docs/EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md) — the integrated home-world baseline: geography, normalized district anchors, neighbourhoods, routes, whole-village places, resident placement, coast, progression, learning, time/weather, exploration and Android quality.

- [Emerald Valley — Relative Coordinate Atlas and Route Network](docs/EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md) — normalized place anchors, neighbourhood/landmark coordinates, route corridors, waterways, elevation bands, accessibility and map-authoring rules.


## Emerald Valley place-by-place authoring

- [Emerald Valley — Canonical Place Dossiers, Volume 1](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_1.md) — detailed working design contracts for the village square, café, market, library, station forecourt, railway station and public beach; draft status and open dependencies are explicit.

- [Emerald Valley — Canonical Place Dossiers, Volume 2](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_2.md) — residential lanes, Brookside, Highland Edge, Cassidy's protected home domain and learner plot candidates.


- [Emerald Valley — Canonical Place Dossiers, Volume 3](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_3.md) — detailed working dossiers for the bakery, general shop and community room / public notice point, with open dependencies and acceptance checks.


- [Emerald Valley — Canonical Place Dossiers, Volume 4](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_4.md) — Garden and Culture Quarter working dossiers: residential garden lanes, orchard, nursery, sanctuary, museum/archive, theatre, creative studio and makers' workshop.


- [Emerald Valley — Canonical Place Dossiers, Volume 5](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_5.md) — riverwalk, transport, harbour and coastal transition working dossiers, with public/restricted boundaries and safety dependencies.


- [Emerald Valley — Canonical Place Dossiers, Volume 6](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_6.md) — final coastal working dossiers; completes first-pass dossier coverage for all 50 canonical place anchors.


- [50 Place / 16 Landscape Integration Reconciliation Register](docs/EMERALD_VALLEY_50_PLACE_16_LANDSCAPE_INTEGRATION_RECONCILIATION.md) — historical 50-place checkpoint; superseded by the current 56/16/23 register.


- [Emerald Valley — Route Segment and Access-Class Register](docs/EMERALD_VALLEY_ROUTE_SEGMENT_AND_ACCESS_CLASS_REGISTER.md) — first-pass segmentation and public/private/staff/restricted/passenger/habitat movement rules for all 17 route corridors, with explicit unresolved geometry and access issues.


- [Emerald Valley — Resident, Place and Household Assignment Register](docs/EMERALD_VALLEY_RESIDENT_PLACE_AND_HOUSEHOLD_ASSIGNMENT_REGISTER.md) — 50-place assignment-readiness matrix separating households, fixed jobs, specialist access, social presence, visitors and ambient life without inventing the resident cast.


- [Emerald Valley — Proposed Core Cast and Household Coverage](docs/EMERALD_VALLEY_PROPOSED_CORE_CAST_AND_HOUSEHOLD_COVERAGE.md) — a reviewable ten-person core-cast proposal, supporting-service portfolio and provisional neighbourhood household distribution; not final canon.


- [Emerald Valley — Resident Daily Routines and Presence Windows](docs/EMERALD_VALLEY_RESIDENT_DAILY_ROUTINES_AND_PRESENCE_WINDOWS.md) — distinct phase-based routines for the proposed core cast, weekly rhythm patterns, service coverage and bounded off-screen continuity; exact clock values remain open.


- [Emerald Valley — Weekly, Seasonal Events and Social Network Integration](docs/EMERALD_VALLEY_WEEKLY_SEASONAL_EVENTS_AND_SOCIAL_NETWORK_INTEGRATION.md) — integrated weekly patterns, four-season expression, candidate recurring events, social-circle scaffolds, attendance resolution and learning-content fairness.

- [Emerald Valley — Core Resident Identity and Character Concept Dossiers](docs/EMERALD_VALLEY_CORE_RESIDENT_IDENTITY_AND_CHARACTER_CONCEPT_DOSSIERS.md) — ten differentiated proposed resident identities with motivations, contradictions, interests, conversation/performance direction, boundaries and optional learning contributions; not final canon.

- [Emerald Valley — Proposed Resident Relationship Network and Story Arcs](docs/EMERALD_VALLEY_PROPOSED_RESIDENT_RELATIONSHIP_NETWORK_AND_STORY_ARCS.md) — sparse candidate social graph, overlapping circles, relationship provenance/privacy, optional story arcs and absence-safe participation; not final canon.

- [Emerald Valley — Household Life and Residential Identity Blueprint](docs/EMERALD_VALLEY_HOUSEHOLD_LIFE_AND_RESIDENTIAL_IDENTITY_BLUEPRINT.md) — nine proposed household identity directions plus one reserve, residential routines, privacy/access boundaries and neighbourhood life; not final occupancy canon.

- [Emerald Valley — 53 Place / 16 Landscape / 20 Route Integration Reconciliation](docs/EMERALD_VALLEY_53_PLACE_16_LANDSCAPE_20_ROUTE_INTEGRATION_RECONCILIATION.md) — historical 53-place checkpoint; superseded by the current 56/16/23 register.
- [Emerald Valley — Canonical Place Dossiers, Volume 7](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_7.md) — three supplemental place dossiers for the Community School (PLA-051), General Hospital (PLA-052) and Mall (PLA-053), with operating, access, privacy/safeguarding, activity and validation requirements.

- [Emerald Valley — Public Realm Ambient Life and Cross-Place Activity Blueprint](docs/EMERALD_VALLEY_PUBLIC_REALM_AMBIENT_LIFE_AND_CROSS_PLACE_ACTIVITY_BLUEPRINT.md) — public-realm activity grammar, cross-place flows, crowd-density/fallback rules and environmental modulation; proposal only.


- [Emerald Valley — Interactive Objects and Physical Environment Blueprint](docs/EMERALD_VALLEY_INTERACTIVE_OBJECTS_AND_PHYSICAL_ENVIRONMENT_BLUEPRINT.md) — object taxonomy, interaction tiers, collision, environment, asset replacement, scenic seating/camera anchors, accessibility and Android performance.
- [Emerald Valley — Canonical Place Dossiers, Volume 8](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_8.md) — Highridge Valley Overlook (PLA-054) and Ocean Crown Overlook (PLA-055), both non-learning scenic destinations.
- [Emerald Valley — 55 Place / 16 Landscape / 22 Route Integration Reconciliation](docs/EMERALD_VALLEY_55_PLACE_16_LANDSCAPE_22_ROUTE_INTEGRATION_RECONCILIATION.md) — historical checkpoint, superseded by the current 56/16/23 reconciliation.


- [Emerald Valley — Object and Physical Environment Coverage Matrix](docs/EMERALD_VALLEY_OBJECT_AND_PHYSICAL_ENVIRONMENT_COVERAGE_MATRIX.md) — first-pass object families, interaction focus, environmental response and access/safety coverage for all 56 candidate places.


- [Emerald Valley — Scenic Seat, Camera, Companion and Viewpoint Anchor Register](docs/EMERALD_VALLEY_SCENIC_SEAT_CAMERA_COMPANION_AND_VIEWPOINT_ANCHOR_REGISTER.md) — stable logical anchors and detailed camera, seating, accessibility-candidate, companion-autonomy, quiet-mode, route/weather and Android behaviour for PLA-054/055; not surveyed or implementation-approved.


- [Emerald Valley — Detailed Object Inventory, Batch 01: Village Core and Brookside](docs/EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_01_VILLAGE_CORE_AND_BROOKSIDE.md) — proposed semantic object IDs, interaction tiers, access/collision/state contracts and acceptance checks for PLA-001–003 and PLA-007–010; not placed or implementation-approved.


- [Emerald Valley — Detailed Object Inventory, Batch 02: Highland, Woodland and Residential Lanes](docs/EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_02_HIGHLAND_WOODLAND_AND_RESIDENTIAL_LANES.md) — proposed object IDs and access/interaction/collision/state contracts for PLA-011–019, with explicit privacy and route safeguards; not implemented or physically validated.


- [Emerald Valley — Detailed Object Inventory, Batch 03: Garden, Orchard and Sanctuary](docs/EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_03_GARDEN_ORCHARD_AND_SANCTUARY.md) — proposed semantic object IDs and access/interaction/collision/state contracts for PLA-023–026, with ecology, privacy and no-chore safeguards; not implemented or approved.


## Emerald Valley — whole-world audit and cinema addition

- [Emerald Valley — Whole-World Cross-System Audit](docs/EMERALD_VALLEY_WHOLE_WORLD_CROSS_SYSTEM_AUDIT.md) — repository-backed audit of geography, 56 candidate places, routes, residents, operations, learning/leisure, ecology, objects, accessibility, privacy and Android readiness; documents remaining blockers.
- [Emerald Valley — Cinema and Personal Theatre Blueprint](docs/EMERALD_VALLEY_CINEMA_AND_PERSONAL_THEATRE_BLUEPRINT.md) — proposed dedicated cinema and privacy-first local playback of learner-selected videos.
- [Emerald Valley — Canonical Place Dossiers, Volume 9](docs/EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_9.md) — place dossier for PLA-056 Cinema and Personal Theatre.
- [Emerald Valley — Detailed Object Inventory, Batch 13](docs/EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_13_CINEMA_AND_PERSONAL_THEATRE.md) — proposed semantic object IDs and interaction/access/privacy contracts for PLA-056.

**Current working planning baseline:** 56 candidate PLA anchors, 16 GEO macro-landscape anchors and 23 proposed RTE corridors. These are design records, not final terrain, engineering, implementation or approval.


- [Emerald Valley — 56 Place / 16 Landscape / 23 Route Integration Reconciliation](docs/EMERALD_VALLEY_56_PLACE_16_LANDSCAPE_23_ROUTE_INTEGRATION_RECONCILIATION.md) — current candidate place/landscape/route crosswalk, including PLA-056 cinema and RTE-23.


- [Emerald Valley — Complete Learner Experience Journey](docs/EMERALD_VALLEY_COMPLETE_LEARNER_EXPERIENCE_JOURNEY.md) — integrated first-launch-to-exit journey covering onboarding, learning, free exploration, residents, leisure, cinema, plots, stories, travel, return, privacy and approval gates; working draft.




- [Emerald Valley — Object Production Metadata Schema and Audit](docs/EMERALD_VALLEY_OBJECT_PRODUCTION_METADATA_SCHEMA_AND_AUDIT.md) — canonical object record fields, validation rules, promotion gates and the gap between 651 semantic proposals and production-ready records.




- [Emerald Valley — Owner Requirement Traceability](docs/EMERALD_VALLEY_OWNER_REQUIREMENT_TRACEABILITY.md) — maps the established experience and world requirements to design evidence, status, open decisions and validation tasks.




**Latest Emerald Valley inventory checkpoint (9 December 2026):** 56 candidate places, 16 landscape anchors, 23 route corridors and 658 unique semantic object proposals across 13 inventory batches. These are blueprint coverage counts, not production approval or implementation status.


## Emerald Valley world scale

The active `emerald-valley-prototype` branch is the canonical working branch for the browser prototype. Its world planning envelope is now **10,000 m × 10,000 m (100 km²)**. Place and landscape coordinates use the expanded metric grid; the existing authored buildings, paths and interactable objects retain their real-world dimensions as the geography expands.

The 10 km world is a prototype planning space, not a claim that every square metre has final art or authored activities. Continue adding neighbourhoods, natural regions, roads, water, resident homes and user-placeable lots across the expanded map.

- [Open the Emerald Valley prototype](https://jamlove1318-lab.github.io/Language-world/)
- [Browse the canonical working branch](https://github.com/jamlove1318-lab/Language-world/tree/emerald-valley-prototype)
