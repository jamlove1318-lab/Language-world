# Language-world Blueprint Work Register

**Status:** Active design phase — no implementation authorized  
**Last updated:** 9 December 2026  
**Purpose:** Track blueprint research, decisions, documents, dependencies, and approval gates so the project does not drift into premature development.

## Project boundary

- GoPAL-AI is a read-only reference archive.
- All new product design, specifications, assets, architecture, and implementation belong in Language-world.
- No Expo.
- No reuse of the legacy GoPAL 3D pipeline or its models, rigs, animations, scripts, tools, exporters, validators, or pipeline-specific contracts.
- Engine selection remains open pending representative Android evaluation.
- Temporary assets are acceptable; the asset architecture must support reliable replacement.
- No application implementation until the Master Blueprint and required supporting specifications are reviewed and explicitly approved.

## Current authoritative documents

| Document | Role | Current state |
|---|---|---|
| [Master Blueprint](MASTER_BLUEPRINT.md) | Central product vision and system index | Working draft v0.3+; idea recovery, reconciliation and technical architecture linked; approval pending |
| [Emerald Valley Final Blueprint Audit and Design-Freeze Gate](EMERALD_VALLEY_FINAL_BLUEPRINT_AUDIT_AND_DESIGN_FREEZE_GATE.md) | Consolidated audit verdict, verified counts, unresolved decisions and handoff to visual design | Audit plus dimensioned spatial/visual follow-up recorded; production gates remain |
| [Emerald Valley Dimensioned World Layout and Placement Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md) | Metric map scale, 56 place dimensions/looks, 16 landscape extents/elevations, water geometry, 23 route dimensions and architecture direction | Authored design baseline v1.0; suitable for blockout, not surveyed or engine-tested |
| [Product Systems Audit](PRODUCT_SYSTEMS_AUDIT.md) | Evidence and limitations from selected reference files | Sections 1–57; ongoing |
| [Archive Gap Audit](GOPAL_ARCHIVE_TO_LANGUAGE_WORLD_GAP_AUDIT.md) | Recovered product concepts and new-product gaps | Working research document |
| [Cassidy Character Bible](CASSIDY_CHARACTER_BIBLE.md) | Independent Language-world character canon and production direction | Working draft v0.1; review required |
| [World & Universe Bible](WORLD_UNIVERSE_BIBLE.md) | Universe hierarchy, Emerald Valley, distinct world standards and registry | Working draft v0.1; world canon incomplete |
| [Experience Catalogue](EXPERIENCE_CATALOGUE.md) | Experience taxonomy, 60 research seeds, learning integration, authoring and quality gates | Working draft v0.1; portfolio and scope require review |
| [Learning Design](LEARNING_DESIGN.md) | Capability/evidence model, adaptive support, evaluation, speech honesty, privacy and accessibility | Working draft v0.1; language scope and validation remain open |
| [World Simulation Specification](WORLD_SIMULATION_SPEC.md) | Canonical time, climate/weather, residents, ecology, plants, events, offline and performance | Working draft v0.1; clock model and world profiles remain open |
| [World Objects and Spaces](WORLD_OBJECTS_AND_SPACES.md) | Spatial hierarchy, buildings/interiors, objects, interactions, navigation, inventory and personal spaces | Working draft v0.1; launch scope and technical contracts remain open |
| [Emerald Valley Natural World and Ecology](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md) | Emerald Valley terrain, watershed, habitats, plants, wildlife, climate dependencies, environmental discoveries and mobile ecology | Working draft; geography, climate and species canon remain open |
| [Emerald Valley Complete Geographic Masterplan](EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md) | Integrated valley landform, neighbourhood adjacency, water/transport corridors, settlement grain, resident distribution and mapping workflow | Macro geography retained; metric extents/elevations and place dimensions now governed by the dimensioned placement specification |
| [Travel Experience Specification](TRAVEL_EXPERIENCE_SPEC.md) | Route graph, transport, journey state, cinematic staging, arrival and recovery | Working draft v0.1; first route remains to be authored |
| [Audio, Voice, and Soundscape](AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md) | World sound identity, cue/mix contracts, character voice, learning audio, captions and accessibility | Working draft v0.1; engine, voice scope and production plan remain open |
| [Narrative and Story Continuity](NARRATIVE_AND_STORY_CONTINUITY_SPEC.md) | Story canon, mysteries, clues, choices, resident autonomy, quests, journal and re-entry | Working draft v0.1; initial story portfolio and canon remain open |
| [Persistence, Privacy, and Synchronization](PERSISTENCE_PRIVACY_AND_SYNC.md) | Learner identity, local-first data, sync, conflicts, memory, privacy, security, export, deletion, recovery | Working draft v0.1; identity, backend, offline promise, and policies remain open |
| [Creative Experiences and Personal Archive](CREATIVE_EXPERIENCES_AND_PERSONAL_ARCHIVE.md) | Journal, phrasebook, postcards, comics, boards, museum, capsules, conversation archive, editable source and media lifecycle | Working draft v0.1; launch scope, sharing, and creative workflow decisions remain open |
| [Technical Architecture](TECHNICAL_ARCHITECTURE.md) | Domain ownership, runtime, data/event contracts, offline, content, security and testing | Working draft v0.1; engine/backend-neutral; review pending |
| [UX and Accessibility](UX_AND_ACCESSIBILITY_SPEC.md) | User journeys, navigation, activity lifecycle, accessibility, localization and recovery UX | Working draft v0.1; journey maps and review pending |
| [Product Scope and Release Definition](PRODUCT_SCOPE_AND_RELEASE_DEFINITION.md) | Product promise, Emerald Valley as home, learning choice, points, building/scenario upgrades, first-release framework and exclusions | Working draft v0.1; audience, economy, launch portfolio and approval remain open |
| [Source Audit](SOURCE_AUDIT.md) | Reference repository inventory and audit scope | Ongoing |
| [Foundation](FOUNDATION.md) | Initial product principles | Established foundation |
| [Architecture Decisions](ARCHITECTURE_DECISIONS.md) | Accepted constraints and unresolved choices | Maintained |
| [Engine Evaluation](ENGINE_EVALUATION.md) | Engine comparison and Android proof plan | Preliminary; no engine selected |
| [Cinematic Experience Blueprint](CINEMATIC_EXPERIENCE_BLUEPRINT.md) | First-open, travel, character reveals, sequence lifecycle and cinematic quality gates | Working draft strengthened; runtime and content authoring still require review |
| [Asset Handoff Standard](ASSET_HANDOFF_STANDARD.md) | Designer delivery, semantic IDs, animation and replacement rules | Working draft strengthened with validation and authoritative boundaries |
| [Asset and Cinematic Pipeline](ASSET_AND_CINEMATIC_PIPELINE.md) | Replaceable asset contracts and engine-neutral cinematic pipeline | Working draft strengthened with ownership, versioning and independent-pipeline rules |
| [Android-First 3D Asset Production Pipeline Evaluation](ANDROID_FIRST_3D_ASSET_PRODUCTION_PIPELINE_EVALUATION.md) | Phone-first procedural geometry, visual finishing, runtime assembly and Android validation workflow | Research-backed provisional pipeline; Sculta/Mesh Editor/Godot pilot not yet run on device |
| [Roadmap](ROADMAP.md) | High-level phases and exit gates | Pre-implementation |

## Work completed

### Product boundary and foundational direction

- [x] Confirm Language-world as the independent product.
- [x] Record GoPAL-AI as read-only reference material.
- [x] Record no-Expo constraint.
- [x] Reject reuse of the legacy 3D pipeline and its artifacts/tooling.
- [x] Establish Emerald Valley as home world, with genuinely distinct language worlds.
- [x] Establish Cassidy as a canonical human female character and emotional anchor, not the whole universe.
- [x] Record broad experiences beyond residents and dialogue: exploration, stories, mysteries, games, culture, creativity, and learning.
- [x] Record first-open introduction, cinematic travel, resident reveals, and replaceable placeholder assets.
- [x] Recover Cassidy's written visual canon, record conflicts, and create an independent character bible draft.
- [x] Recover Emerald Valley geography and Japanese/French world seeds; create an independent universe bible draft.
- [x] Inspect the 60-game research catalogue, game selection/session foundation, story threads, quest seed, event director, and activity primitives; record evidence limits.

### Reference recovery

- [x] Inspect major world, Cassidy, learning, narrative, memory, and language-world systems (selected files; not every source path).
- [x] Record object archetypes, placed objects, buildings, interiors, inventory, and crafting findings.
- [x] Record environment, time, weather, festivals, events, and offline simulation findings.
- [x] Record audio contracts, animation semantics, first-meeting cinematic, and no-Expo implications.
- [x] Inspect audio cue/mix contracts, profiles, playback adapter, semantic animation vocabulary, departure and first-meeting cinematic sources; record Expo and ownership limitations.
- [x] Record local persistence, account scoping, fallback, and cross-domain reliability findings.
- [x] Record creation studio, Memory Museum, Journey Book, time capsules, discovery progression, and transport infrastructure findings.
- [x] Inspect creation templates, archive screens, time capsule unlock flow, transcript archive truthfulness, and LocalStore object methods.

### Blueprint

- [x] Create central Master Blueprint structure.
- [x] Expand it with recovered requirements and supporting specification plan.
- [x] Add Cassidy Character Bible as the first detailed character specification.
- [x] Add World & Universe Bible as the universe/world authoring foundation.
- [x] Create Experience Catalogue working specification with all 60 ideas clearly marked as research seeds, not completed games.
- [x] Define experience families, learning relationship types, Cassidy participation boundaries, authoring contract, persistence classes, accessibility/safety, and quality gates.
- [x] Inspect contextual learning, capability tracking, adaptive conversation, response evaluation, scenario content, and multi-domain learning flow.
- [x] Create Learning Design working specification with separate evidence dimensions and explicit limits on speech/pronunciation claims.
- [x] Inspect legacy time, weather, resident routine, ambient event, NPC runtime, and actor simulation sources.
- [x] Create World Simulation working specification covering clock policy, climate, residents, ecology, plants, events, offline recovery, and performance tiers.
- [x] Inspect object schemas/catalogues/factories, entrances, interactions, personal-object storage, inventory helpers, and location contracts.
- [x] Create World Objects and Spaces working specification with explicit object lifecycle, state ownership, interior, and asset-replacement requirements.
- [x] Inspect local transport networks, vehicle loops, destination arrival scenes, and arrival timeline sources.
- [x] Create Travel Experience working specification with durable journey states, cinematic staging, arrival handoff, and recovery requirements.
- [x] Create Audio, Voice, and Soundscape working specification with world sound bibles, voice/audio integrity, captions, interruption, and delivery requirements.
- [x] Strengthen cinematic sequence lifecycle, track ownership, interruption/version migration, and quality gates.
- [x] Strengthen artist handoff and asset/cinematic pipeline documents with validation, authoritative boundaries, versioning, and independent-production constraints.
- [x] Inspect quest, resident story, clue investigation, story choice, event direction, and narrative trace sources.
- [x] Create Narrative and Story Continuity working specification with canon/knowledge ownership, fair mystery, resident autonomy, durable re-entry, and ethical quest requirements.
- [x] Create Creative Experiences and Personal Archive working specification with editable source, object lifecycle, privacy, media, AI boundaries, cultural integrity, and acceptance tests.
- [x] Consolidate GoPAL-AI product ideas, experience patterns, selected source evidence, limitations, and transfer decisions in `GOPAL_IDEA_RECOVERY_AUDIT.md`; establish explicit ideas-only/no-assets boundary.
- [x] Link the Master Blueprint from README.
- [ ] Complete product-owner review and approval.

## Current reference-audit status

The Product Systems Audit currently contains 57 numbered sections. It is substantial but not complete. The current review is based on selected files from a complete repository tree inventory; it must not be described as a line-by-line audit of all source files or as proof that features work end-to-end.

Remaining high-value review areas include:
- Full source trace of transport and travel state, including interruption and re-entry.
- Full source trace of object memories, plant/personal-space lifecycle, and collection ownership.
- Detailed account lifecycle, anonymous mode, sign-out/account switching, sync and deletion behaviour.
- RLS policy completeness and security boundaries (schema declarations alone are not a security audit).
- Accessibility implementation evidence and reduced-motion/audio/subtitle behaviour.
- Remaining high-value product-content and navigation reachability checks. GoPAL-AI asset inspection and legacy pipeline review are explicitly out of scope under the user's ideas-only instruction.

## Supporting specification queue

Create and review in dependency order:

1. [x] `WORLD_UNIVERSE_BIBLE.md` — first working draft created; Emerald Valley/world canon still needs product-owner review and completion.
2. [x] `CASSIDY_CHARACTER_BIBLE.md` — first working draft created; canonical artwork and open questions require review.
3. [x] `EXPERIENCE_CATALOGUE.md` — working draft created; taxonomy and quality gates are defined, launch portfolio remains unapproved.
4. [x] `LEARNING_DESIGN.md` — working draft created; capability/evidence, adaptive support, assessment limits, speech honesty, privacy and accessibility defined.
5. [x] `WORLD_SIMULATION_SPEC.md` — working draft created; simulation domains and clock/offline decisions documented, world-specific profiles remain open.
6. [x] `WORLD_OBJECTS_AND_SPACES.md` — working draft created; spatial hierarchy, object lifecycle, interaction, interiors, inventory, and replaceable assets defined.
7. [~] `CINEMATIC_EXPERIENCE_BLUEPRINT.md` and `ASSET_AND_CINEMATIC_PIPELINE.md` were strengthened with sequence lifecycle, track ownership, recovery, version migration, and approval gates; full content/engine review remains.
8. [x] `TRAVEL_EXPERIENCE_SPEC.md` — working draft created; route graph, transport modes, durable journey states, arrival handoff, and interruption recovery defined.
9. [~] `ASSET_HANDOFF_STANDARD.md` and `ASSET_AND_CINEMATIC_PIPELINE.md` were reconciled at the boundary level; final importer/schema/engine-specific validation contract remains open.
10. [x] `AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md` — working draft created; world sound identity, mix, voice, learning audio integrity, captions, accessibility, interruption, and delivery defined.
11. [x] `NARRATIVE_AND_STORY_CONTINUITY_SPEC.md` — working draft created; canon, mysteries, choices, resident autonomy, quests, journal/re-entry and durable events defined.
12. [x] `PERSISTENCE_PRIVACY_AND_SYNC.md` — working draft created; identity, local-first behaviour, sync, security, privacy, export, deletion and recovery defined.
13. [x] `CREATIVE_EXPERIENCES_AND_PERSONAL_ARCHIVE.md` — working draft created; archive families, editable source, media lifecycle, ownership, privacy, cultural review and acceptance tests defined.
14. [x] `TECHNICAL_ARCHITECTURE.md` — working engine-neutral draft created; domain boundaries, runtime, data, event, privacy, content and test contracts defined; review pending.
15. [x] `UX_AND_ACCESSIBILITY_SPEC.md` — working draft created; user journeys, navigation principles, activity lifecycle, accessibility, localization and recovery UX defined; final journey mapping and review pending.
16. [ ] `PRODUCTION_AND_QUALITY_PLAN.md` — production roles, content workflows, acceptance criteria, testing and release gates.

## Open decisions register

These are intentionally unresolved; do not invent answers.

- [ ] Primary audience, age range, age policy, and supported proficiency levels.
- [ ] First target Android device(s) and minimum supported device class.
- [ ] Online/offline product promise and account model.
- [ ] Single-player versus optional connected/social experiences.
- [ ] First language worlds and launch scope.
- [ ] First release experience scope and content volume.
- [ ] Engine choice after representative device testing.
- [ ] Backend, sync, voice, speech recognition, and privacy architecture.
- [ ] Cultural review model and language-quality assurance process.
- [ ] Accessibility requirements and test methodology.
- [ ] Production capacity, team roles, content budget, and release expectations.

## Approval gates

### Gate A — Product definition
- [ ] Complete product vision and audience.
- [ ] Universe structure and world identity rules.
- [ ] Cassidy and character canon.
- [ ] Experience catalogue and learning philosophy.
- [ ] Scope and safety boundaries.

### Gate B — System specifications
- [ ] World simulation, objects/spaces, narrative, travel, and cinematics (working specifications exist; full review and approval remain).
- [ ] Asset/creative pipeline and audio (working drafts exist; require final review and scope approval).
- [ ] Persistence, privacy, accounts, sync, and offline.
- [ ] UX and accessibility.
- [ ] Acceptance criteria and traceability.

### Gate C — Technical evidence
- [ ] Engine comparison updated with current evidence.
- [ ] Representative Android prototype plan agreed.
- [ ] Target device(s) agreed.
- [ ] Performance and reliability budgets defined.
- [ ] No legacy pipeline dependency.

### Gate D — Product-owner approval
- [ ] Full document set reviewed.
- [ ] Open decisions resolved or explicitly deferred.
- [ ] Contradictions and dependencies checked.
- [ ] Product owner explicitly approves the blueprint for implementation.

**Current state: Gate A is being designed. Gates B–D are not complete. No implementation work should begin.**


## Ideas-only source recovery checkpoint

- [x] Retrieve the GoPAL-AI main repository tree without truncation and inventory its files.
- [x] Review the principal master vision, project overview, full feature audit, implementation tracker, world specification, game catalogue, learning-variety notes, and 173-concept product specification.
- [x] Inspect selected high-value source domains: world/simulation, learning, Cassidy, residents, narrative, travel, objects, mini-games, audio, economy, memory, creation, journey, events, local storage, and database schema.
- [x] Review early product-specification ideas (1–88), later cross-industry idea waves (89–173), and the current player-facing surface taxonomy/reachability lesson.
- [x] Create the consolidated GoPAL-AI Idea Recovery and Transfer Audit.
- [x] Record the user's explicit rule: ideas only; no GoPAL-AI assets, code, media, or production pipeline.
- [ ] Continue targeted product-content and navigation research where it changes the Language-world blueprint.
- [ ] Product-owner review of the recovered ideas and transfer matrix.

This checkpoint is not a claim that every GoPAL-AI source line was inspected or every old feature was runtime-verified. It is a consolidated product-idea recovery with explicit evidence limits.


## Blueprint reconciliation checkpoint

- [x] Compare the recovered GoPAL-AI idea families against the current Master Blueprint and supporting specifications.
- [x] Record product-level gaps, open decisions, cross-document contradictions, and recommended work order in BLUEPRINT_RECONCILIATION.md.
- [x] Correct Master Blueprint supporting-document links and stale work-order text.
- [x] Align the Roadmap with the user's ideas-only/no-legacy-assets boundary.
- [x] Create Technical Architecture working draft; review and cross-document reconciliation pending.
- [x] Create UX/accessibility/navigation working draft; journey maps and product-owner review pending.
- [ ] Resolve product audience, age policy, first-release promise, AI/voice governance, and commercial/progression boundaries.


## Technical architecture checkpoint

- [x] Create TECHNICAL_ARCHITECTURE.md as an engine/backend-neutral working specification.
- [x] Define domain ownership, state classes, command/event contracts, durable operations, runtime lifecycle, clocks, offline/sync, content/asset boundaries, AI/voice boundaries, security, observability, and test strategy.
- [ ] Reconcile architecture against UX/navigation, product scope, AI/voice governance, and production/quality specifications.
- [ ] Product-owner review and approval.


## UX and accessibility checkpoint

- [x] Create UX_AND_ACCESSIBILITY_SPEC.md with world-first information architecture principles and end-to-end journey requirements.
- [x] Define activity entry/exit/resume, touch/spatial interaction, accessible alternatives, localization, notifications, and recovery UX.
- [ ] Confirm audience/age policy and accessibility conformance target.
- [ ] Complete concrete first-release journey maps and product-owner review.


## Product scope and progression checkpoint

- [x] Record Emerald Valley as home and everyday-life space, not the singular learning goal.
- [x] Specify a broad universe-wide choice of learning formats, including conversations, games, quizzes, puzzles, stories, investigations, and focused practice.
- [x] Record upgradeable buildings, interiors, facilities, locations, and scenarios.
- [x] Define the proposed points-to-upgrades relationship and healthy progression safeguards.
- [x] Define candidate home-life, learning-choice, building-development, story/discovery, and travel loops.
- [x] Create PRODUCT_SCOPE_AND_RELEASE_DEFINITION.md and link it from the Master Blueprint and README.
- [ ] Review the candidate first-release slice and decide audience, language scope, points economy, upgrade trees, and launch portfolio.
- [ ] Reconcile product scope with Experience Catalogue, Learning Design, World Objects and Spaces, UX, Technical Architecture, and roadmap.
- [ ] Product-owner approval; implementation remains blocked.


## Additional product-owner requirements checkpoint

- [x] Record the fixed, intentionally varied learning progression (character interaction → stories/audio → quizzes/puzzles/games → renewed resident interaction; repeat with fresh content).
- [x] Keep structured curriculum progression distinct from open-ended Emerald Valley home life.
- [x] Specify two-axis scroll/pan for the Emerald Valley mobile map.
- [x] Specify horizontal/landscape-oriented mobile composition and horizontal scrolling within individual locations; leave device-orientation policy open pending testing.
- [x] Record intentional empty/buildable plots and learner-owned houses, buildings, decorations, furniture, gardens, and items.
- [x] Distinguish learner property, shared/public upgrades, and Cassidy's own residence.
- [x] Record Cassidy's home and personal rooms (bedroom, library/study, kitchen) with canon/access review pending.
- [x] Record product-wide animation expectations with reduced-motion, performance, and interruption safeguards.
- [x] Reconcile the fixed varied learning sequence with Learning Design; the first curriculum cycle remains to be authored.
- [ ] Define map scale, plot rules, build catalogue/economy, Cassidy room access, mobile orientation, and animation budgets.
- [ ] Product-owner review and approval; implementation remains blocked.

- [x] Update Learning Design to specify a fixed, varied curriculum sequence while preserving optional home-world exploration, review, pause, and retry.


## Living conversation system checkpoint

- [x] Create a provider-neutral blueprint for dynamic resident-to-resident and resident-to-learner conversation.
- [x] Define resident identity, knowledge, memory, schedule, place and event grounding.
- [x] Define learner modes: observe, join, ask, request language support, deliberate practice and leave.
- [x] Separate lightweight background social simulation from bounded AI dialogue generation.
- [x] Keep AI dialogue from directly mutating authoritative state or changing the fixed curriculum.
- [x] Add safety, age suitability, cultural review, privacy, accessibility, offline fallback, cost and acceptance requirements.
- [ ] Decide first-release text/voice scope, pilot residents/locations, provider/budget, memory defaults and quality thresholds.
- [ ] Review and approve the complete blueprint before implementation.

Specification: [Living Conversations and Resident Social Life](LIVING_CONVERSATIONS_AND_RESIDENT_SOCIAL_LIFE.md).


## Emerald Valley spatial layout checkpoint

- [x] Create a two-axis spatial proposal with relative districts and adjacency.
- [x] Connect the central square, café, market, residential lanes, learner plots, Cassidy home, culture quarter, river/nature spaces, station and harbour.
- [x] Distinguish shared public upgrades, learner-owned property and Cassidy's private residence.
- [x] Include ship docks and future expansion corridors.
- [x] Define mobile map versus individual horizontal location-scene behaviour.
- [x] Identify recurring social spaces for resident-to-resident and learner conversations.
- [ ] Review and approve exact geography, scale, coordinates, plot count, first-release scope and device orientation.

Specification: [Emerald Valley — Spatial World Layout Plan](EMERALD_VALLEY_WORLD_LAYOUT.md).


## Whole-village requirement checkpoint

- [x] Clarify that Emerald Valley is a complete village, not a small set of featured places.
- [x] Add multiple neighbourhoods, residential streets, resident homes and everyday street fabric to the spatial plan.
- [x] Include civic, commercial, work, culture, recreation, nature, countryside and transport spaces.
- [x] Distribute resident routines and living social encounters across the settlement.
- [x] Separate whole-world geographic completeness from interaction depth and future content expansion.
- [ ] Review final village scale, neighbourhood count, population, building inventory, terrain and detailed geography.

Specification: [Emerald Valley — Spatial World Layout Plan](EMERALD_VALLEY_WORLD_LAYOUT.md), section 15.


## Resident community checkpoint

- [x] Define population tiers without inventing an unsupported final headcount.
- [x] Define neighbourhood, household and resident-home requirements.
- [x] Define stable resident identity contracts and authored canon boundaries.
- [x] Define social relationships, privacy/knowledge scope and social circles.
- [x] Define work, services, daily/weekly routines and community events.
- [x] Define resident autonomy and non-manipulative learner boundaries.
- [x] Define tiered simulation for mobile performance and off-screen continuity.
- [ ] Author the actual resident roster, neighbourhood identities, household map and social network.
- [ ] Validate population density, activity schedules and performance budgets on target Android devices.

Specification: [Emerald Valley — Residents, Neighbourhoods and Community Bible](EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md).


## Neighbourhood identity checkpoint

- [x] Propose provisional neighbourhood identities to make village geography and resident distribution concrete.
- [x] Define community coverage checks for households, services, work routes, social circles and everyday activity.
- [ ] Review and approve terrain, water, neighbourhood boundaries, street hierarchy and service locations.
- [ ] Author the named resident roster and household/social network after the geography is reviewed.
- [ ] Validate density, routine plausibility and simulation cost on target Android tiers.

Working proposals: sections 17–18 of [Emerald Valley — Spatial World Layout Plan](EMERALD_VALLEY_WORLD_LAYOUT.md) and [Emerald Valley — Residents, Neighbourhoods and Community Bible](EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md).

## Village visual identity checkpoint

- [x] Record the user's direction: rich village atmosphere, neither ordinary/generic nor luxury bungalow-style.
- [x] Define human-scale architectural variety, coherent building families, layered streets, courtyards, public-space detail and lived-in environmental storytelling.
- [x] Define resident visual individuality through face, hair, silhouette, clothing, accessories, posture, gait, expression, gestures and occupation-linked actions.
- [x] Define wardrobe/cultural review, animation coverage, interior coherence, camera-distance strategy and mobile performance gates.
- [x] Link the visual identity requirements to village layout, resident community, world objects and Master Blueprint.
- [ ] Review and approve final climate, architecture/cultural influences, visual style, palette, building families and resident design direction.
- [ ] Create independently sourced visual reference boards and representative design sheets only after the user authorizes visual production.
- [ ] Validate visual richness and performance on target Android devices.

Specification: [Emerald Valley — Village Visual Identity and Art Direction](EMERALD_VALLEY_VILLAGE_VISUAL_IDENTITY.md).

## Village street and transport network checkpoint

- [x] Define a hierarchy of main streets, neighbourhood streets, pedestrian lanes/passages, nature trails and service access.
- [x] Propose connected route relationships between the centre, residential areas, Brookside, gardens/highlands, culture quarter, station and harbour.
- [x] Define pedestrian priority, vehicle/service coexistence, crossings, accessibility, wayfinding and resident movement constraints.
- [x] Treat journeys and ordinary street fabric as part of the lived village experience.
- [x] Link the network plan to the spatial layout and Master Blueprint.
- [ ] Review terrain, water flow, elevation, neighbourhood boundaries and actual route topology.
- [ ] Approve street names, surfaces, widths, slopes, vehicle access and first-release route scope.
- [ ] Validate spatial legibility, accessibility and resident pathing on target Android devices.

Specification: [Emerald Valley — Street, Access and Transport Network Plan](EMERALD_VALLEY_STREET_AND_TRANSPORT_NETWORK.md).


## Emerald Valley building and place catalogue checkpoint

- [x] Define whole-village place families beyond a small set of landmarks: homes, commerce, workplaces, civic/community, culture/recreation, nature, transport/logistics and discoveries.
- [x] Define truthful access-depth tiers from full landmark experiences to lived-in background fabric.
- [x] Establish candidate neighbourhood-to-place coverage and the requirement for everyday street fabric in every area.
- [x] Define a canonical place-authoring contract covering purpose, residents, routines, access/privacy, services, learning/story opportunities, sound, animation, accessibility, assets and performance.
- [x] Separate shared/public upgrades, learner-owned property and Cassidy's private home.
- [x] Define repeated-visit, atmosphere, production-priority and content-review principles.
- [ ] Review the candidate place families against final terrain, neighbourhood boundaries and cultural direction.
- [ ] Allocate named residents, households, occupations, services and routines to specific places.
- [ ] Select first-release anchor places and decide which receive full or focused interiors.
- [ ] Review place coverage against release scope, Android budgets and accessibility requirements.

Specification: [Emerald Valley — Building and Place Catalogue](EMERALD_VALLEY_BUILDING_AND_PLACE_CATALOGUE.md).


## Emerald Valley resident-to-place coverage checkpoint

- [x] Define population tiers for core recurring residents, supporting residents, occasional visitors and ambient population.
- [x] Define household/home coverage principles without inventing the final cast or family histories.
- [x] Establish candidate social and activity coverage for every provisional neighbourhood.
- [x] Define resident-to-place relationship types for home, work, regular, social, service, route, story, temporary and restricted contexts.
- [x] Define service/workforce coverage questions and avoid implausible staffing.
- [x] Define social graph knowledge/privacy boundaries and resident autonomy.
- [x] Define flexible daily, weekly and seasonal routine patterns.
- [x] Define plausible resident movement, route feasibility and interruption recovery.
- [x] Define resident-to-resident life, AI dialogue grounding and durable memory boundaries.
- [x] Define bounded near/nearby/distant/off-screen simulation and visual fidelity tiers.
- [ ] Approve named residents, household structures, occupations and character designs.
- [ ] Assign approved residents and routines to specific place IDs and route networks.
- [ ] Review service staffing, event calendar, schedule conflicts and target-device budgets.

Specification: [Emerald Valley — Resident-to-Place Coverage and Everyday Life Plan](EMERALD_VALLEY_RESIDENT_TO_PLACE_COVERAGE_PLAN.md).


## Language-first village services and daily activity checkpoint

- [x] Make language learning the explicit primary purpose of the universe and free-world participation its experiential setting.
- [x] Distinguish core curriculum, optional focused learning, embedded language use, ambient exposure and non-learning leisure.
- [x] Require every place/activity to have an independent world purpose, even when it also supports language learning.
- [x] Define candidate service families and authentic language opportunities across food, retail, craft, growing, civic life, culture, recreation, transport and nature.
- [x] Define daily activity rhythms without compulsory attendance or synchronized resident schedules.
- [x] Protect learner freedom to explore, socialize, play, create, travel, observe and relax.
- [x] Keep assessed learning claims tied to explicit objectives and valid evidence.
- [ ] Decide first-release services and their access/interior tiers.
- [ ] Map approved residents, staffing, supply routes and operating patterns to selected services.
- [ ] Select core curriculum scenarios that use these places without exhausting their free-world value.
- [ ] Review balance of curriculum visibility, free exploration and optional activities with learners.

Specification: [Emerald Valley — Services, Occupations and Daily Activity Matrix](EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md).


## Integrated language learning across the universe checkpoint

- [x] Define language learning as the primary purpose of the complete universe.
- [x] Establish the complementary core curriculum and free-world experience layers.
- [x] Distinguish core learning, optional focused practice, embedded language use, ambient exposure and non-learning leisure.
- [x] Define the home-world role of Emerald Valley and distinct learning-world requirements.
- [x] Connect stories, residents, games, culture, creativity, travel and home-world activities to language learning without making every activity compulsory.
- [x] Define balanced skill coverage, valid evidence, transfer and learner-controlled scaffolding.
- [x] Establish AI, privacy, authenticity and non-coercive progression boundaries.
- [ ] Define proficiency framework, language varieties and first curriculum scope.
- [ ] Author and review the first complete language-world curriculum map.
- [ ] Select first-release experiences and verify learning-to-free-world transfer.
- [ ] Validate learner agency, accessibility and learning outcomes with representative users.

Specification: [Language Learning Across the Universe — Integrated Learning World Plan](LANGUAGE_LEARNING_ACROSS_THE_UNIVERSE.md).


## Emerald Valley natural world and ecology checkpoint

- [x] Establish that Emerald Valley's village is embedded in a coherent natural landscape rather than placed on empty terrain.
- [x] Define the landscape hierarchy from valley-wide geography to neighbourhood, local and close-up scales.
- [x] Define watershed, terrain, habitat, vegetation and wildlife authoring requirements without prematurely selecting incompatible species or biomes.
- [x] Connect natural spaces to neighbourhoods, streets, resident activity, discovery, sound, weather and optional language experiences.
- [x] Preserve quiet observation and non-learning leisure; nature is not a compulsory task or reward farm.
- [x] Define ecological review, accessibility, bounded simulation, LOD and Android performance requirements.
- [ ] Choose the coherent geographic/climatic inspiration and seasonal model for Emerald Valley.
- [ ] Review terrain, watershed, habitat distribution, plant palette and wildlife roster as one connected environmental direction.
- [ ] Integrate the approved landscape with neighbourhood boundaries, street topology, resident households and named places.
- [ ] Approve the natural-world canon before visual reference production or implementation.

Specification: [Emerald Valley — Natural World, Landscape and Ecology Bible](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md).


## Emerald Valley geographic masterplan checkpoint

- [x] Reconcile the spatial layout, street network, ecology, resident coverage and place catalogue into one geographic proposal.
- [x] Define provisional valley-wide landform and settlement relationships without pretending exact geography is decided.
- [x] Define neighbourhood roles, adjacency, route relationships and whole-village settlement grain.
- [x] Integrate resident/service distribution, natural corridors, transport and mobile map orientation.
- [x] Identify the navigable-water requirement created by the ship harbour; a narrow stream alone is not sufficient.
- [ ] Approve geographic/climatic inspiration and broad valley character.
- [ ] Resolve watershed and harbour water-body type.
- [ ] Approve neighbourhood boundaries, density, transport corridors and map scale.
- [ ] Create relative coordinate map only after the above dependencies are settled.
- [ ] Review and approve the complete geographic masterplan before visual map production or implementation.

Specification: [Emerald Valley — Complete Geographic and Neighbourhood Masterplan](EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md).

## Emerald Valley residential and housing masterplan checkpoint

- [x] Define residential design principles for a rich, lived-in, human-scale village rather than a bungalow suburb or luxury estate.
- [x] Map provisional residential character and relationships across the five candidate neighbourhoods.
- [x] Define a varied housing typology framework without locking counts or architectural canon.
- [x] Specify household/home identity records, frontages, public-to-private thresholds, gardens, courtyards and residential route relationships.
- [x] Preserve a deliberate mix of explorable interiors, focused interiors, exterior-active homes and background façades.
- [x] Keep Cassidy's personal home distinct from shared/public places and learner-owned property.
- [x] Define learner-owned plot integration, placement/access/persistence safeguards and non-coercive progression boundaries.
- [x] Add privacy, resident autonomy, accessibility, replaceable asset and Android simulation requirements.
- [ ] Approve Emerald Valley's geographic/climatic inspiration and coherent architectural language.
- [ ] Approve residential density, neighbourhood boundaries and housing distribution.
- [ ] Author and approve named household/home assignments and the resident roster.
- [ ] Decide interior access tiers, Cassidy's precise home placement and learner plot locations/counts.
- [ ] Reconcile housing with the final street, service, ecology and coordinate map.
- [ ] Review and approve the complete residential masterplan before visual reference production or implementation.

Specification: [Emerald Valley — Complete Residential and Housing Masterplan](EMERALD_VALLEY_RESIDENTIAL_AND_HOUSING_MASTERPLAN.md).

## Emerald Valley neighbourhood composition checkpoint

- [x] Integrate the five candidate neighbourhood identities into one composition framework.
- [x] Define neighbourhood-by-neighbourhood relationships between housing, places/services, residents, everyday activity, routes, nature and atmosphere.
- [x] Preserve the distinction between core curriculum, optional practice, embedded language, ambient exposure and non-learning leisure.
- [x] Define cross-neighbourhood journey relationships and review requirements without inventing distances or coordinates.
- [x] Add an integrated review worksheet and acceptance criteria.
- [ ] Approve geographic/climatic inspiration, watershed and architectural/cultural language.
- [ ] Approve neighbourhood boundaries, density, service distribution and street topology.
- [ ] Author named household, resident, place and daily activity assignments.
- [ ] Resolve Cassidy's home placement and learner plot distribution.
- [ ] Reconcile the complete village into a relative coordinate map after dependencies are approved.
- [ ] Review and approve the integrated neighbourhood composition before visual map production or implementation.

Specification: [Emerald Valley — Neighbourhood Composition and Everyday Life Plan](EMERALD_VALLEY_NEIGHBOURHOOD_COMPOSITION_AND_LIFE_PLAN.md).

## Emerald Valley complete place and landmark masterplan checkpoint

- [x] Define the distinction between anchor places, neighbourhood places, public spaces, residential places, nature places, transport places, discoveries and street fabric.
- [x] Establish candidate village-wide anchors with purpose, resident life, learner possibilities, learning relationship and depth expectations.
- [x] Define candidate place roles across all five neighbourhoods without forcing duplicate services into every area.
- [x] Include public-space landmarks, nature destinations and special/discovery places as part of the authored village.
- [x] Specify access/interior-depth tiers, repeated-visit value, resident/service coverage and learning/leisure boundaries.
- [x] Preserve separate upgrade/ownership domains for shared places, learner property and Cassidy's home.
- [x] Add atmosphere, animation, accessibility, Android performance and place-authoring QA requirements.
- [ ] Approve geographic/climatic inspiration, watershed and architectural/cultural language.
- [ ] Approve the final anchor portfolio, service distribution and place combinations.
- [ ] Assign named residents, households, owners, workers and service routines to approved places.
- [ ] Decide first-release place inclusion, interior depth and special-place canon.
- [ ] Reconcile place distribution with final street topology, ecology and relative coordinate map.
- [ ] Review and approve the complete place portfolio before visual production or implementation.

Specification: [Emerald Valley — Complete Place and Landmark Masterplan](EMERALD_VALLEY_COMPLETE_PLACE_AND_LANDMARK_MASTERPLAN.md).

## Emerald Valley place activity and interaction checkpoint

- [x] Define activity layers shared across places: operations, resident social life, learner services, authored experiences, language, ambient exposure, leisure and authorized world change.
- [x] Author place-specific candidate activity models for the square, café, market, bakery, library, workshop, repair service, garden/orchard, civic/community spaces, culture venue, museum/gallery, recreation, station, harbour, streets/courtyards and nature places.
- [x] Specify service states, learner participation, language support, repeat-visit variation and graceful exits.
- [x] Preserve resident feasibility, privacy, canon and domain-authority boundaries for AI conversations and world state.
- [x] Define QA for absence, closure, interruption, repetition, privacy, accessibility and no-lesson states.
- [ ] Approve first-release place portfolio and activity scope.
- [ ] Assign approved residents, jobs, shifts, household links and service coverage.
- [ ] Author final service data, schedules, events, inventories and place-specific content.
- [ ] Map activity records to the approved core curriculum and evidence model.
- [ ] Review and approve activity content before production or implementation.

Specification: [Emerald Valley — Place Activity and Interaction Blueprint](EMERALD_VALLEY_PLACE_ACTIVITY_AND_INTERACTION_BLUEPRINT.md).

## Emerald Valley resident roster and household checkpoint

- [x] Define tiered population architecture: core recurring residents, supporting recurring residents, occasional visitors and ambient population.
- [x] Establish roster sizing by service, household, story, schedule, visual and performance coverage rather than arbitrary headcount.
- [x] Define candidate role families across community life, commerce, craft, ecology, transport and ordinary household life.
- [x] Define varied household structures, explicit home assignment states and household identity records.
- [x] Establish candidate resident and household coverage across all five neighbourhoods.
- [x] Preserve Cassidy's canonical identity and separate personal home.
- [x] Define resident dossiers, social graph, knowledge/privacy boundaries, route feasibility and independent daily life.
- [ ] Approve Emerald Valley's cultural and community direction.
- [ ] Approve resident role coverage and final population size.
- [ ] Author and review named core and supporting resident dossiers.
- [ ] Approve household records and home assignments.
- [ ] Validate resident schedules, place coverage and simultaneous scene feasibility.
- [ ] Approve social graph, language profiles and story/curriculum participation.
- [ ] Approve visual/audio/animation briefs before production.

Specification: [Emerald Valley — Resident Roster and Household Masterplan](EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md).

## Emerald Valley character identity and learner personalization checkpoint

- [x] Define a reusable character identity dossier across silhouette, face, clothing, personality, interests, voice, gesture and animation.
- [x] Establish cast differentiation checks beyond colour swaps and generic NPC traits.
- [x] Define learner-specific custom display names for eligible core residents, including later edits and reset to authored defaults.
- [x] Preserve stable resident IDs and canonical names, biographies, relationships, occupations, knowledge and story facts beneath learner-facing labels.
- [x] Define fixed, learner-selectable and contextual resident/place assignment classes.
- [x] Establish compatibility, schedule, privacy, story and curriculum constraints for learner-selected place slots.
- [ ] Approve the final core cast and identify which residents are renameable.
- [ ] Approve the eligible place slots, defaults, compatibility rules and fixed story-critical assignments.
- [ ] Review custom-name behaviour across text, captions, voice, localization, shared devices and sync.
- [ ] Approve character dossiers and differentiation before visual/voice/animation production.

Specification: [Emerald Valley — Character Design and Personality Bible](EMERALD_VALLEY_CHARACTER_DESIGN_AND_PERSONALITY_BIBLE.md).

## Emerald Valley coastal extension checkpoint

- [x] Add a sea-and-beach destination beyond the village as part of Emerald Valley's surrounding explorable geography.
- [x] Separate the natural/recreational coast from working harbour and ship-boarding operations.
- [x] Preserve the distinction between freshwater village waterways, navigable harbour water and coastal sea.
- [ ] Approve the geographic/climatic inspiration and coastline form.
- [ ] Reconcile the coast, harbour, watershed, countryside and village route network.
- [ ] Author coastal habitats, safety boundaries, resident use and accessible paths.
- [ ] Add the coast to the final village overview and relative-coordinate map.
- [ ] Approve the coastal place portfolio and first-release interaction depth.

Specifications: [Natural World and Ecology Bible](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md), [Complete Geographic Masterplan](EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md), [Building and Place Catalogue](EMERALD_VALLEY_BUILDING_AND_PLACE_CATALOGUE.md), and [Street and Transport Network](EMERALD_VALLEY_STREET_AND_TRANSPORT_NETWORK.md).

## Emerald Valley coastal region and beach masterplan checkpoint

- [x] Establish the sea-and-beach destination beyond the village as part of Emerald Valley.
- [x] Define the distinction between the natural coast, freshwater village waterways and working harbour.
- [x] Define candidate coastal place zones, resident life, optional activities, learning boundaries, safety, ecology, accessibility and Android performance requirements.
- [x] Preserve open choices for coastline type, climate, route, coordinates, habitats and water-entry policy.
- [ ] Approve the geographic/climatic direction and coastal landform.
- [ ] Reconcile coast, harbour, watershed and village-to-coast route in the complete map.
- [ ] Approve coastal habitats, resident use, safety boundaries and first-release place depth.
- [ ] Review and approve the coastal region before visual production or implementation.

Specification: [Emerald Valley — Coastal Region and Beach Masterplan](EMERALD_VALLEY_COASTAL_REGION_AND_BEACH_MASTERPLAN.md).

## Emerald Valley complete world integration checkpoint

- [x] Consolidate the village, five neighbourhoods, countryside, freshwater, estuary/harbour, sea and beach into one world-level baseline.
- [x] Establish a coherent working geographic/climatic direction: temperate coastal valley with a freshwater-to-estuary-to-sea system.
- [x] Add normalized 0–1000 planning coordinates and relative district anchors.
- [x] Define complete route hierarchy and village-to-coast connections.
- [x] Integrate whole-village place coverage, resident distribution, home/household logic and fixed/selectable/contextual place presence.
- [x] Integrate learner-customized core resident names and reversible place assignments.
- [x] Reconcile time/weather/seasons, optional upgrades, learning/leisure boundaries, navigation, first arrival and Android performance.
- [ ] Reconcile detailed place footprints, elevation, route geometry, household assignments and resident schedules against the normalized map.
- [ ] Complete authored resident dossiers, place operations and content schedules.
- [ ] Review coastal habitat/safety detail and final visual direction.
- [ ] Conduct full cross-document contradiction and link audit.
- [ ] Present the complete Emerald Valley blueprint for product-owner approval before any implementation or production.

Integrated baseline: [Emerald Valley — Complete World Integration and Spatial Masterplan](EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md).

## Emerald Valley living calendar and place operations checkpoint

- [x] Inspect existing daily-activity and place-interaction schedules to avoid duplicating their broad day-phase guidance.
- [x] Define a coordinated day-phase, weekly, seasonal and authored-event calendar model.
- [x] Establish place operating profiles, resident schedule constraints, event lifecycle, coast/harbour operations, re-entry and offline continuity rules.
- [x] Preserve curriculum independence, optional participation, privacy, accessibility and Android-oriented simulation tiers.
- [ ] Resolve exact clock behavior, calendar convention, opening hours, resident schedules, climate probabilities and first-release event scope through the appropriate approval/research gates.

**Specification:** [Emerald Valley Living Calendar and Place Operations Masterplan](EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md). This is an operational framework; it does not finalize exact hours, named resident schedules or climate canon.

## Emerald Valley relative coordinate atlas checkpoint

- [x] Establish a normalized 0–1000 planning coordinate convention.
- [x] Assign relative anchors to the macro landscape, five neighbourhoods, civic/cultural places, residential pockets, transport, harbour, beach and coastal viewpoints.
- [x] Define connected route corridors and waypoint sequences.
- [x] Reconcile the freshwater stream, village river, lower estuary, harbour basin and sea bay.
- [x] Define elevation bands, sightline checks, accessibility and collision requirements.
- [ ] Refine building footprints, terrain/elevation geometry, path curves and detailed local maps during approved production planning.

Specification: [Emerald Valley — Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md).


## Emerald Valley consistency and completion audit checkpoint

- [x] Compare the integrated world baseline, coordinate atlas, living calendar, place catalogue, housing, resident roster, resident-place coverage, place activity and service/activity matrix.
- [x] Identify and correct stale statements that reopened the adopted coastal-valley/neighbourhood baseline or core-resident customization rules.
- [x] Separate established working decisions from provisional content, product-owner approvals and technical validation.
- [x] Record the remaining domain-by-domain work and recommended authoring order.
- [ ] Build and reconcile canonical place, resident/household, resident-place, learning-experience, upgrade, environment and production/QA registers.
- [ ] Complete product-owner review and explicit blueprint approval before implementation or asset production.

**Audit:** [Emerald Valley Blueprint Consistency and Completion Audit](EMERALD_VALLEY_BLUEPRINT_CONSISTENCY_AND_COMPLETION_AUDIT.md). This audit confirms documentation consistency at the reviewed scope; it is not a full automated broken-link scan or implementation-readiness certification.


## Emerald Valley canonical place register checkpoint

- [x] Import all 50 PLA spatial anchors into a stable-ID place register.
- [x] Include the 16 GEO macro-landscape anchors as linked environmental/place obligations.
- [x] Define mandatory place-record fields across identity, spatial geometry, routes, access, depth, occupancy, operations, activities, learning, leisure/story, upgrades, audio/animation, safety/accessibility, production and release.
- [x] Add place completion gates and resident/route/learning/upgrade reconciliation worksheets.
- [x] Identify candidate cluster split/merge questions without inventing final place counts.
- [ ] Resolve all 50 anchors into approved canonical places or documented parent clusters; assign final names, footprints, access/depth and release tiers.
- [ ] Populate each approved place record with validated resident, activity, schedule, learning, upgrade, environment and production links.

**Register:** [Emerald Valley Canonical Place Register and Place-Authoring Ledger](EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md). The register indexes all anchors but does not mark them fully authored.


## Emerald Valley canonical place dossiers — Volume 1

- [x] Author detailed place dossiers for PLA-001 Village Green / Community Square, PLA-002 Café, PLA-003 Market Court / Market Street, PLA-027 Library, PLA-035 Station Forecourt, PLA-036 Railway Station and PLA-046 Main Public Beach.
- [x] Cover spatial composition, access boundaries, movement, operating states, resident-life dependencies, learner interactions, five learning/leisure relationships, audio/animation, upgrades, accessibility, Android constraints and acceptance checks for this first batch.
- [x] Keep unresolved resident assignments, exact schedules, geography/climate decisions, production briefs and technical validation explicitly open.
- [x] Update the canonical place register to distinguish seven drafted dossiers from the remaining 43 undetailed anchors.
- [ ] Resolve dossier dependencies and obtain product-owner review/approval for these seven places.
- [ ] Author detailed dossiers for all remaining anchors or document approved parent/child cluster resolutions; do not equate an index entry with a completed place.

**Specification:** [Emerald Valley — Canonical Place Dossiers, Volume 1](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_1.md). This is a drafting milestone only; no implementation or asset production is authorized.


## Emerald Valley canonical place dossiers — Volume 2

- [x] Author detailed working dossiers for PLA-007 through PLA-022: residential courtyard; Brookside bridge, local green, shop-home and stream path; Highland Edge homes, trailhead and lookout; Cassidy's protected home and garden/approach; west residential lane clusters; shared residential green; and three learner plot-pocket candidates.
- [x] Define residential public/semi-private/private access, household and resident assignment dependencies, interior-depth honesty, everyday activity, learning/leisure boundaries, route continuity, accessibility, privacy, upgrades and Android constraints.
- [x] Preserve Cassidy's existing character/home canon and prohibit learner-owned modification or unrestricted entry by default.
- [x] Keep learner plot pockets optional and unresolved as to final count, allocation, unlocks and economy.
- [x] Update the canonical register for 16 drafted Volume 2 dossiers.
- [ ] Reconcile all home/household assignments, route geometry, architecture, ecology and plot economy before completion/approval.
- [ ] Continue with PLA-004, PLA-005 and PLA-006, then the Garden and Culture Quarter and remaining landscape/transport anchors.

**Specification:** [Emerald Valley — Canonical Place Dossiers, Volume 2](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_2.md). Drafting milestone only; no implementation or asset production is authorized.


## Emerald Valley canonical place dossiers — Volume 3

- [x] Author detailed working dossiers for PLA-004 Bakery / food counter, PLA-005 General shop and PLA-006 Community room / notice point.
- [x] Distinguish the bakery from café/market food service, the general shop from market and mixed-use retail, and the community room from the Village Green, Library and transport information.
- [x] Define spatial layers, public/staff/restricted access, service states, role dependencies, grounded information rules, learning/leisure relationships, upgrades, accessibility, animation/audio, Android constraints and acceptance checks.
- [x] Preserve open decisions for named staffing, exact schedules, product/menu catalogues, prices, event calendars, footprints, economy and production validation.
- [x] Update the canonical place register and completion audit; keep dossier status distinct from approval and production readiness.
- [ ] Resolve the three dossiers' resident, household, route, operating-calendar, learning, economy, architectural and release dependencies.
- [ ] Continue with Garden and Culture Quarter anchors PLA-023 through PLA-031, verifying exact labels and cross-document dependencies before drafting.

**Specification:** [Emerald Valley — Canonical Place Dossiers, Volume 3](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_3.md). This is a documentation milestone only; no implementation, engine selection or asset production is authorized.


## Emerald Valley canonical place dossiers — Volume 4

- [x] Author detailed working dossiers for PLA-023 Garden/orchard lanes, PLA-024 Community orchard, PLA-025 Nursery / greenhouse cluster and PLA-026 Garden sanctuary.
- [x] Author detailed working dossiers for PLA-028 Museum / local archive, PLA-029 Theatre / community performance venue, PLA-030 Art/music/creative studio and PLA-031 Makers' workshop / repair place.
- [x] Preserve PLA-027 Library's existing Volume 1 dossier rather than duplicating it.
- [x] Define distinct place identities, spatial/access layers, operations, resident-role dependencies, learning/leisure boundaries, privacy/canon/safety constraints, upgrades, accessibility, audio/animation and Android presentation.
- [x] Update the canonical register and completion audit; keep final footprints, species, staffing, event rights/capacity, schedules and production validation open.
- [ ] Reconcile the eight dossiers against resident/household assignments, routes, ecology, calendar, learning, upgrades, architecture and release scope.
- [ ] Continue with remaining anchors PLA-032 through PLA-050, excluding already-drafted PLA-035, PLA-036 and PLA-046; select the next batch by geography and operational dependency.

**Specification:** [Emerald Valley — Canonical Place Dossiers, Volume 4](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_4.md). Documentation milestone only; no implementation or asset production is authorized.


## Emerald Valley canonical place dossiers — Volume 5

- [x] Author detailed working dossiers for PLA-032 Riverwalk main landing, PLA-033 Riverwalk bridge and PLA-034 Riverside outdoor activity lawn.
- [x] Author detailed working dossiers for PLA-037 Bus/road interchange and PLA-038 Transport service yard.
- [x] Author detailed working dossiers for PLA-039 Harbour public quay, PLA-040 Passenger terminal / ship boarding, PLA-041 Working docks / cargo zone and PLA-042 Harbour workshop / stores.
- [x] Author detailed working dossiers for PLA-043 Estuary public viewpoint, PLA-044 Coastal approach trailhead and PLA-045 Beach arrival / orientation point.
- [x] Preserve existing Volume 1 dossiers for PLA-035 Station forecourt, PLA-036 Railway station and PLA-046 Main Public Beach; avoid duplicate records.
- [x] Define public/restricted access, passenger/cargo separation, route and service truthfulness, water/coastal safety dependencies, learning/leisure, accessibility and Android constraints.
- [x] Update the canonical register and completion audit; do not imply engineering or safety approval.
- [ ] Reconcile all 12 dossiers with resident/household assignments, route geometry, transport schedules, hydrology, ecology, calendar, learning, upgrades and release scope.
- [ ] Draft the final four coastal anchors PLA-047–PLA-050, then perform full 50-anchor/16-landscape integration reconciliation.

**Specification:** [Emerald Valley — Canonical Place Dossiers, Volume 5](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_5.md). Documentation milestone only; no implementation or asset production is authorized.


## Emerald Valley canonical place dossiers — Volume 6 and first-pass catalogue coverage

- [x] Author detailed working dossiers for PLA-047 Quiet shoreline, PLA-048 Coastal nature area, PLA-049 Headland viewpoint and PLA-050 Coastal rest/shelter point.
- [x] Distinguish quiet shoreline, protected coastal habitat, safe headland viewpoint and practical rest/shelter from the main beach and beach arrival point.
- [x] Define public access, ecological/safety constraints, truthful facility claims, learning/leisure boundaries, accessibility and Android presentation.
- [x] Update the canonical register and completion audit.
- [x] Complete first-pass detailed working-dossier coverage for all 50 PLA anchors across Volumes 1–6.
- [ ] Perform full 50-PLA / 16-GEO integration reconciliation across geography, routes, households/residents, operations, calendar, learning, ecology, upgrades, accessibility, architecture and release scope.
- [ ] Resolve or explicitly disposition every contradiction, duplicate, missing dependency and open owner decision.
- [ ] Obtain product-owner review and approval before implementation planning; no implementation or asset production is authorized by dossier coverage alone.

**Specification:** [Emerald Valley — Canonical Place Dossiers, Volume 6](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_6.md). All 50 anchors have first-pass working dossiers, not final approval or production certification.


## Emerald Valley integration reconciliation — first-pass traceability

- [x] Create a 50-PLA to 16-GEO crosswalk using stable IDs and the relative coordinate atlas.
- [x] Cross-reference all 17 RTE route corridors and record place-level dependencies.
- [x] Record cross-domain gates for terrain/hydrology, routes/access, residents/schedules, operations/service truth, learning/leisure, ecology/safety, upgrades/ownership and Android production.
- [x] Record 14 integration contradiction/risk classes and evidence required for resolution.
- [ ] Validate all route segments against terrain, access classes, restricted boundaries and accessible alternatives.
- [ ] Reconcile all residents, households, workplaces, schedules and travel times.
- [ ] Finalize the coherent climate/ecology and hydrology model with reviewed species and safety boundaries.
- [ ] Reconcile place operations, service truth, learning coverage, upgrades, ownership and release selection.
- [ ] Obtain product-owner review and explicit approval before implementation planning.

**Crosswalk:** [50 Place / 16 Landscape Integration Reconciliation Register](EMERALD_VALLEY_50_PLACE_16_LANDSCAPE_INTEGRATION_RECONCILIATION.md). This is traceability, not technical validation or approval.



## Emerald Valley route-segment and access-class reconciliation

- [x] Create a segment-level first-pass register for all 17 RTE corridors using the existing atlas waypoint order.
- [x] Define consistent public pedestrian, accessible-movement candidate, public-vehicle, passenger, residential-local, private, staff-only, restricted, habitat and managed-trail classes.
- [x] Explicitly protect Cassidy's home enclave, ordinary household interiors, learner-owned plots, transport service yard, working docks and harbour workshop/stores.
- [x] Separate passenger circulation from cargo/operational movement and identify public-to-controlled boundary obligations.
- [x] Record concrete route ambiguities and missing evidence, including RTE-13 origin, RTE-14 junction, RTE-16 beach continuity, RTE-02 accessible alternative, RTE-11 road status and RTE-17 security boundary.
- [ ] Resolve route-node and junction ambiguities against the canonical place register and geographic masterplan.
- [ ] Validate terrain, grade, surface, drainage, crossings, collision, water-edge, habitat, lighting, accessibility and Android navigation.
- [ ] Reconcile resident home/work/social schedules against permitted route segments and realistic travel buffers.

**Specification:** [Route Segment and Access-Class Register](EMERALD_VALLEY_ROUTE_SEGMENT_AND_ACCESS_CLASS_REGISTER.md). All 17 corridors have first-pass segment/access proposals; none is surveyed, engineered, safety-certified or approved for implementation.


## Emerald Valley resident, place and household assignment readiness

- [x] Create a 50-place assignment-readiness matrix using canonical PLA IDs and names.
- [x] Separate HOME, FIXED-WORK, SPECIALIST, REGULAR, SOCIAL, STORY, OPTIONAL-SOCIAL-SLOT, VISITOR, AMBIENT and NONE relationships.
- [x] Distinguish places that may need a named operator/team from public/natural places that do not need a permanent attendant.
- [x] Preserve Cassidy's private domain and learner-owned plots outside general household assignment.
- [x] Record staffing, household, route, schedule, access and optional social-presence constraints without inventing resident names or household identities.
- [ ] Approve first-release staffed-service scope and choose operator/team/rotating/automated models.
- [ ] Author the core cast and canonical resident identity dossiers.
- [ ] Assign households and home anchors; verify neighbourhood distribution and privacy.
- [ ] Link resident roles to route segments and validate schedule/travel feasibility.
- [ ] Define optional social-presence places and slot cardinality only after fixed assignments are stable.

**Specification:** [Resident, Place and Household Assignment Register](EMERALD_VALLEY_RESIDENT_PLACE_AND_HOUSEHOLD_ASSIGNMENT_REGISTER.md). All 50 anchors have explicit assignment obligations; zero named residents or households are approved by this register.


## Proposed core cast and household coverage

- [x] Draft a proposed 10-person core resident pool with distinct contribution areas beyond service jobs.
- [x] Separate Cassidy from the proposed general resident pool and preserve her canonical design/home authority.
- [x] Draft supporting-role bundles for market, retail, library/archive, nursery, workshop, rail, harbour passenger/cargo and shared-space upkeep.
- [x] Propose a nine-household neighbourhood distribution plus one deliberately unassigned reserve; no family relationships or exact addresses are invented.
- [x] Add place-family coverage and schedule/access guardrails; retain route geometry and travel-time validation as open.
- [ ] Review and approve/revise/reject the proposed core pool and household distribution.
- [ ] Decide core vs supporting role boundaries and first-release staffed service scope.
- [ ] Author canonical resident identities, relationships, visual/voice profiles and household records after cast approval.
- [ ] Validate home/work/social routes, operating hours, shift cover and schedule feasibility.

**Proposal:** [Proposed Core Cast and Household Coverage](EMERALD_VALLEY_PROPOSED_CORE_CAST_AND_HOUSEHOLD_COVERAGE.md). Ten is an editorial proposal, not an approved final resident count. No resident names, biographies or household relationships are canonized by this draft.


## Resident daily routines and presence windows

- [x] Draft distinct day-phase routine patterns for all ten proposed core residents without inventing exact clock hours.
- [x] Map candidate operating models and service coverage for café, bakery, market, retail, culture, growing, workshop, transport and harbour.
- [x] Separate passenger-facing resident presence from restricted rail/harbour operations.
- [x] Define weekly rhythm patterns that do not create attendance pressure or missable core learning.
- [x] Specify schedule invariants, route/access checks, optional social-presence constraints and bounded off-screen continuity.
- [ ] Approve the core cast, homes and household assignments before canonizing individual schedules.
- [ ] Decide world-time ratio, day length, calendar convention and weekly cadence.
- [ ] Approve first-release services, exact opening windows and supporting shift coverage.
- [ ] Validate home/work/social route chains and travel-time bands against final geometry.
- [ ] Reconcile authored story reservations, seasonal changes, offline behavior and Android simulation budgets.

**Specification:** [Resident Daily Routines and Presence Windows](EMERALD_VALLEY_RESIDENT_DAILY_ROUTINES_AND_PRESENCE_WINDOWS.md). All ten proposed residents have phase-pattern drafts; no exact clock times or final schedules are approved.


## Weekly, seasonal events and social-network integration

- [x] Reconcile the weekly pattern library with resident phase schedules and place operations.
- [x] Draft a four-season expression matrix aligned to the adopted temperate maritime/coastal valley baseline without inventing exact climate values or species.
- [x] Define a candidate event portfolio with stable proposed IDs, place anchors, purposes and recovery/fallback requirements.
- [x] Define overlapping social-circle design scaffolds while keeping all relationships non-canonical until individually authored.
- [x] Specify event participation resolution across season/weather, place state, resident commitments, access, route feasibility and learner-selected presence.
- [x] Separate core curriculum, optional focused practice, embedded language use, ambient exposure and non-learning events.
- [ ] Approve calendar convention, week length, cadence labels and first-release weekly patterns.
- [ ] Approve ecological details, seasonal timing, weather and hydrology/safety states.
- [ ] Author canonical resident relationship edges and complete first-release event records.
- [ ] Validate event capacity, schedules, routes, supporting staff, localization and Android performance.

**Specification:** [Weekly, Seasonal Events and Social Network Integration](EMERALD_VALLEY_WEEKLY_SEASONAL_EVENTS_AND_SOCIAL_NETWORK_INTEGRATION.md). This is an integration proposal, not final event canon or approval of the proposed cast.


- [x] Cross-check proposed event place anchors against the canonical place register; distinguish riverwalk landing/bridge/estuary viewpoint and public quay/passenger terminal, and preserve restricted/private boundaries.
- [ ] Validate final event footprints, route geometry, capacity, access implementation and safety; register-level ID matching is not spatial certification.


## Core resident identity and character concept dossiers

- [x] Translate all ten proposed core-resident IDs into differentiated identity concepts without inventing names, ages, cultural identities, family ties or final biographies.
- [x] Define each concept's inner driver, defining tension, independent interest, social energy and distinctive community contribution.
- [x] Add individual concept dossiers covering observable behaviour, conversation rhythm, performance vocabulary, personal boundaries, optional language value and possible story direction.
- [x] Compare concepts to expose overlap and preserve distinct community functions.
- [x] Define relationship-edge authoring requirements, growth/absence safeguards and language-learning evidence boundaries.
- [ ] Review and approve/revise/reject the proposed core pool and each identity concept.
- [ ] Research and approve cultural/architectural direction before names, visual design, language profiles or voice casting.
- [ ] Author canonical biographies, household arrangements, relationships, knowledge permissions and character arcs.
- [ ] Reconcile home/work/social routes and schedules against validated route geometry and operating hours.
- [ ] Complete visual, voice, animation, accessibility and Android feasibility dossiers after cast approval.

**Specification:** [Core Resident Identity and Character Concept Dossiers](EMERALD_VALLEY_CORE_RESIDENT_IDENTITY_AND_CHARACTER_CONCEPT_DOSSIERS.md). These are differentiated concepts, not canonical biographies or production-ready character specifications. Cassidy remains separately governed by her existing bible.


## Proposed resident relationship network and story arcs

- [x] Draft a sparse candidate relationship graph across the ten proposed core-resident IDs.
- [x] Define overlapping social-circle candidates without forcing a single clique or universal social hub.
- [x] Separate work familiarity, acquaintance, collaboration, friendship and household relationships.
- [x] Define relationship-state provenance, privacy permissions, reciprocity and canon/version requirements.
- [x] Add everyday, medium and long story-arc patterns with optional participation and absence-safe continuity.
- [ ] Review and approve/revise/reject candidate relationship edges and social-circle membership.
- [ ] Author canonical relationship histories, household ties and any conflict/repair arcs with explicit provenance.
- [ ] Validate all social scenes against resident schedules, routes, access rules and event capacity.
- [ ] Test AI dialogue against relationship knowledge/privacy boundaries and missed-event recovery.

**Specification:** [Proposed Resident Relationship Network and Story Arcs](EMERALD_VALLEY_PROPOSED_RESIDENT_RELATIONSHIP_NETWORK_AND_STORY_ARCS.md). All edges and circles are proposals; no friendship, family tie, romance, conflict history or shared memory is canonized.


## Household life and residential identity blueprint

- [x] Translate the nine proposed household groupings plus one reserve into distinct residential identity directions aligned to the existing cast proposal.
- [x] Preserve the EV-HH-02 either/or ambiguity; do not place CORE-02 and CORE-03 in one household by assumption.
- [x] Define household records, occupancy provenance, public/shared/private thresholds and selective interior-access strategy.
- [x] Design everyday home-life activity families with privacy, consent and bounded simulation safeguards.
- [x] Separate learner-owned plots, shared-place upgrades and Cassidy's home from core resident households.
- [x] Define neighbourhood-specific residential life, home typology and route/access validation requirements.
- [ ] Approve the household identity framework and final household count/occupancy.
- [ ] Author named household records, occupant relationships, home anchors and access permissions.
- [ ] Validate footprints, routes, slopes, drainage, noise, accessibility and home/interior scope.
- [ ] Review cultural/architectural direction, Android simulation budgets and asset replacement contracts.

**Specification:** [Household Life and Residential Identity Blueprint](EMERALD_VALLEY_HOUSEHOLD_LIFE_AND_RESIDENTIAL_IDENTITY_BLUEPRINT.md). Nine household directions and one reserve are proposed only; no occupancy, family tie, exact home or interior is canonized.


## Public-realm ambient life and cross-place activity

- [x] Define public-realm zone families across civic, mixed-use, residential, culture, garden, transport, river/coast and highland spaces.
- [x] Define a route-bound cross-place flow record with state, actor, access, capacity, persistence and fallback requirements.
- [x] Draft fourteen candidate cross-place flow families without inventing exact schedules, suppliers or staff.
- [x] Define ambient scene grammar, density bands, crowd composition and Android fallback principles.
- [x] Reconcile day-phase and weather/season modulation with privacy, safety, accessibility and learning boundaries.
- [ ] Validate every flow endpoint and route segment against the canonical place and route registers.
- [ ] Approve supporting population/staff coverage, calendar windows and environmental conditions.
- [ ] Profile crowd and ambient simulation tiers on representative Android devices.
- [ ] Approve first-release public-realm scene portfolio and author production-ready content.

**Specification:** [Public Realm Ambient Life and Cross-Place Activity Blueprint](EMERALD_VALLEY_PUBLIC_REALM_AMBIENT_LIFE_AND_CROSS_PLACE_ACTIVITY_BLUEPRINT.md). Candidate flows are not validated routes, schedules, staff assignments or production commitments.


## School, hospital and mall — Emerald Valley scope additions

- [x] Preserve the original 50-place baseline and add three supplemental candidate anchors: PLA-051 Community School, PLA-052 General Hospital and PLA-053 Mall.
- [x] Draft distinct place dossiers for education, healthcare and indoor regional retail, including spatial composition, operating states, activity, learning boundaries, privacy/safeguarding, access and acceptance checks.
- [x] Propose relative planning anchors and three supplemental route corridors: RTE-18, RTE-19 and RTE-20.
- [x] Add resident/service assignment obligations without inventing named staff or reallocating core residents.
- [x] Extend place activity, services and public-realm flow specifications.
- [ ] Validate all three sites against terrain, drainage, flood risk, neighbourhood scale, noise, access and sightlines.
- [ ] Validate RTE-18–20 junctions, geometry, accessibility, school safeguarding, hospital emergency access and mall loading separation.
- [ ] Research and approve school structure/calendar/safeguarding, hospital scope/clinical governance and mall tenant/operations model.
- [ ] Assign approved supporting-role coverage and schedules without overloading core residents.
- [x] Create the expanded 53-PLA/16-GEO/20-RTE first-pass integration crosswalk; superseded by the expanded 55/16/22 crosswalk, with validation still open.
- [ ] Review architecture/cultural direction, interiors, interaction depth, Android budgets and release tiers.
- [ ] Obtain product-owner approval before implementation.

**Specification:** [Canonical Place Dossiers, Volume 7](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_7.md). The three institutions are scoped additions to Emerald Valley, not a change of project or a new world.


**Expanded integration crosswalk:** [53 Place / 16 Landscape / 20 Route Integration Reconciliation](EMERALD_VALLEY_53_PLACE_16_LANDSCAPE_20_ROUTE_INTEGRATION_RECONCILIATION.md). The 53 place IDs and 20 proposed route IDs are now in one traceability document; this does not certify geometry, staffing, safety or production readiness.


## Interactive objects and scenic relaxation milestone

- [x] Create the Interactive Objects and Physical Environment Blueprint: object taxonomy, interaction tiers, collision/movement, environmental states, asset replacement, Android LOD, accessibility and acceptance tests.
- [x] Add PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook as dedicated non-learning leisure destinations.
- [x] Add proposed RTE-21 and RTE-22 scenic access corridors and update the relative coordinate atlas, canonical place register and route/access register.
- [x] Define seat/view camera anchors and optional companion invitations for Cassidy and eligible residents, with character autonomy, schedule, route and refusal safeguards.
- [x] Create the expanded 55-PLA/16-GEO/22-RTE first-pass integration crosswalk.
- [ ] Validate ridge/headland terrain, sightlines, gradients, edge safety, weather exposure, ecological impact and accessible alternatives.
- [ ] Author detailed per-place object inventories, seat transforms, collision proxies, interaction anchors and companion positions.
- [ ] Define audio zones, environmental LOD, collision budgets and representative Android performance targets.
- [ ] Validate object/interaction contracts against all 55 places and 22 routes.
- [ ] Obtain product-owner review before implementation.

**Specifications:** [Interactive Objects and Physical Environment Blueprint](EMERALD_VALLEY_INTERACTIVE_OBJECTS_AND_PHYSICAL_ENVIRONMENT_BLUEPRINT.md), [Scenic Viewpoint Dossiers, Volume 8](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_8.md), [55/16/22 Integration Crosswalk](EMERALD_VALLEY_55_PLACE_16_LANDSCAPE_22_ROUTE_INTEGRATION_RECONCILIATION.md).


## All-place physical object coverage milestone

- [x] Produce a first-pass physical object/environment coverage matrix for all 55 candidate PLA anchors.
- [x] Cover object families, interaction focus, environment/state response and access/safety boundary per place.
- [ ] Reconcile all 55 rows against their canonical place dossiers and route/access rules.
- [ ] Produce detailed object inventories, stable semantic asset keys, collision proxies and interaction/state contracts for each approved place.
- [ ] Define scenic seat, camera, companion and accessible rest anchors.
- [ ] Source and verify licensed/free assets for each object family; preserve replaceable asset slots.
- [ ] Validate environmental animation, water/weather response, collision and LOD on representative Android devices.

**Specification:** [Object and Physical Environment Coverage Matrix](EMERALD_VALLEY_OBJECT_AND_PHYSICAL_ENVIRONMENT_COVERAGE_MATRIX.md).


## Scenic viewpoint interaction anchors

- [x] Define stable semantic anchors for both PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook: primary/secondary views, solo seating, accessible rest candidates, companion positions and quiet zones.
- [x] Specify camera-control boundaries, horizon/LOD continuity, personal space, seat occupancy and public circulation rules.
- [x] Define invitation lifecycle states for Cassidy and eligible residents, including voluntary decline, unavailability, travel, interruption and departure.
- [x] Specify quiet-mode/audio behaviour, weather/route closure handling, absence-safe persistence and Android constraints.
- [ ] Survey final terrain and assign transforms, camera headings/FOV, seat footprints and collision/interaction volumes.
- [ ] Validate route round trips, edge protection, weather/night operation and accessible alternatives with qualified review.
- [ ] Produce and profile final scenic assets/audio on representative Android devices.
- [ ] Obtain product-owner approval before implementation.

**Specification:** [Scenic Seat, Camera, Companion and Viewpoint Anchor Register](EMERALD_VALLEY_SCENIC_SEAT_CAMERA_COMPANION_AND_VIEWPOINT_ANCHOR_REGISTER.md). The register defines logical anchors and behaviour; it does not certify physical placement or safety.


## Detailed physical object inventory — Batch 01

- [x] Draft semantic object IDs and object-level interaction/access/collision/state contracts for PLA-001, PLA-002, PLA-003, PLA-007, PLA-008, PLA-009 and PLA-010.
- [x] Distinguish public/customer, vendor/staff, private household, bridge/water-edge and shared-green boundaries.
- [x] Define place-specific acceptance checks and cross-place shared door/seat/sign/water/persistence rules.
- [ ] Reconcile each proposed object against full dossier, route segments and surveyed blockout.
- [ ] Assign transforms, dimensions, collision proxies, animation/audio and final asset keys.
- [ ] Source/licence assets and profile on Android.

**Specification:** [Detailed Object Inventory Batch 01 — Village Core and Brookside](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_01_VILLAGE_CORE_AND_BROOKSIDE.md). Seven place inventories are drafted; they are not implemented or physically validated.


## Detailed physical object inventory — Batch 02

- [x] Draft semantic object IDs and place-specific interaction/access/collision/state contracts for PLA-011 through PLA-019.
- [x] Distinguish stream path from water/bank, trailhead from managed trail, and lower woodland lookout from the two major scenic overlooks.
- [x] Preserve private/invited thresholds for ordinary homes and Cassidy's separate home/garden domain.
- [x] Keep learner-owned plot pockets out of resident housing and reserve them for a dedicated build-system inventory.
- [ ] Reconcile object families with route segments, final blockout, surveyed geometry and accessibility review.
- [ ] Assign transforms, dimensions, collision proxies, final assets, audio and state owners.
- [ ] Source/licence and Android-profile final assets.

**Specification:** [Detailed Object Inventory Batch 02 — Highland, Woodland and Residential Lanes](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_02_HIGHLAND_WOODLAND_AND_RESIDENTIAL_LANES.md). Nine place inventories are drafted; none are implemented or physically validated.


## Detailed physical object inventory — Batch 03

- [x] Draft semantic object IDs and place-specific object/access/collision/state contracts for PLA-023 Garden/Orchard Lanes, PLA-024 Community Orchard, PLA-025 Nursery/Greenhouse and PLA-026 Garden Sanctuary.
- [x] Separate private household planting, community-managed orchard, staff/customer horticulture service and quiet public garden.
- [x] Define plant phenology, irrigation, greenhouse climate, habitat boundary, privacy and optional leisure safeguards.
- [ ] Approve climate/species/habitat and seasonal profiles with ecological review.
- [ ] Decide orchard governance/harvest, nursery services and operations ownership.
- [ ] Survey geometry/accessibility, assign transforms/collision, source/licence assets and profile on Android.

**Specification:** [Detailed Object Inventory Batch 03 — Garden, Orchard and Sanctuary](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_03_GARDEN_ORCHARD_AND_SANCTUARY.md). Four additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 04

- [x] Draft semantic object IDs and place-specific access/interaction/collision/state contracts for PLA-028 Museum/Local Archive, PLA-029 Theatre, PLA-030 Creative Studio and PLA-031 Makers' Workshop.
- [x] Define museum provenance/canon controls, theatre event/rights lifecycle, private creative-work ownership and workshop safety boundaries.
- [x] Preserve distinction from PLA-027 Library and between audience/backstage, public/staff, private/display and supervised/restricted zones.
- [ ] Approve museum collection/consent, theatre catalogue/rights, creative-media scope and workshop safety/service scope.
- [ ] Reconcile resident specialist assignments, venue calendar, access routes, building geometry and accessibility/egress.
- [ ] Assign transforms/collision, source/licence assets, test content alternatives and profile Android performance.

**Specification:** [Detailed Object Inventory Batch 04 — Culture and Creative Quarter](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_04_CULTURE_AND_CREATIVE_QUARTER.md). Four additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 05

- [x] Draft semantic object IDs and place-specific object/access/collision/state contracts for PLA-032 Riverwalk Main Landing, PLA-033 Riverwalk Bridge and PLA-034 Riverside Outdoor Activity Lawn.
- [x] Distinguish public landing, pedestrian-only bridge and flexible active/quiet recreation lawn.
- [x] Define river-edge, barrier, flood/closure, alternate-route, habitat, optional gathering and Android water-rendering safeguards.
- [ ] Validate hydrology, floodplain, bank/bridge geometry, structural edge protection, accessible grades and alternate crossing.
- [ ] Approve planting, lighting, maintenance, event scope and any water-contact/refill service.
- [ ] Assign transforms/collision, source/licence assets and profile Android performance.

**Specification:** [Detailed Object Inventory Batch 05 — Riverside and Riverwalk](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_05_RIVERSIDE_AND_RIVERWALK.md). Three additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 06

- [x] Draft semantic object IDs and place-specific contracts for PLA-037 Bus/Road Interchange, PLA-038 Transport Service Yard, PLA-039 Harbour Public Quay, PLA-040 Passenger Terminal, PLA-041 Working Docks/Cargo Zone and PLA-042 Harbour Workshop/Stores.
- [x] Separate public passenger, controlled passenger, public waterfront and restricted staff/cargo/service zones.
- [x] Define canonical timetable/service state, ship journey lifecycle, cargo perimeter, staff-only equipment, public bypass and Android presentation safeguards.
- [ ] Approve transport routes, fleet, timetable model, ship destinations and any fare/ticket policy.
- [ ] Obtain road, boarding, maritime, gangway, tidal, egress and environmental reviews.
- [ ] Reconcile staffing/shifts, operational scopes, routes and public/cargo crossings.
- [ ] Assign final transforms/collision, source/licence assets and profile Android performance.

**Specification:** [Detailed Object Inventory Batch 06 — Transport and Harbour Operations](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_06_TRANSPORT_AND_HARBOUR_OPERATIONS.md). Six additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 07

- [x] Draft semantic object IDs and place-specific contracts for PLA-047 Quiet Shoreline, PLA-048 Coastal Nature Area, PLA-049 Headland Viewpoint and PLA-050 Coastal Rest/Shelter Point.
- [x] Preserve distinctions from the main beach (PLA-046) and Ocean Crown Overlook (PLA-055).
- [x] Define habitat/public boundaries, shoreline setbacks, viewpoint edge protection, closure states, route alternatives and truthful shelter-service claims.
- [ ] Approve coastal climate, habitat/species, shoreline processes and seasonal access model.
- [ ] Obtain qualified erosion, tide/swell, cliff/edge and shelter siting reviews.
- [ ] Survey routes/accessibility, confirm facilities and maintenance, source licensed assets and profile Android.

**Specification:** [Detailed Object Inventory Batch 07 — Coastal Landscapes and Rest Points](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_07_COASTAL_LANDSCAPES_AND_REST_POINTS.md). Four additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 08

- [x] Draft semantic object IDs and place-specific contracts for PLA-051 Community School, PLA-052 General Hospital and PLA-053 Mall.
- [x] Define school public/student/staff zones and safeguarding boundaries; hospital public/clinical/patient/ambulance separation; mall public/tenant/loading separation.
- [x] Define authoritative school/service/tenant state, privacy, consent, accessible circulation and no-purchase/no-curriculum-gate safeguards.
- [ ] Approve school age/term/safeguarding model and staff roles.
- [ ] Obtain qualified hospital service, medical-content, ambulance, clinical privacy and egress review.
- [ ] Approve mall tenant/licensing, commerce, price/stock authority and service operations.
- [ ] Survey footprints, accessibility/egress, assign transforms/collision, source licensed assets and profile Android.

**Specification:** [Detailed Object Inventory Batch 08 — School, Hospital and Mall](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_08_SCHOOL_HOSPITAL_AND_MALL.md). Three additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 09

- [x] Draft semantic object IDs and contracts for PLA-043 Estuary Public Viewpoint, PLA-044 Coastal Approach Trailhead, PLA-045 Beach Arrival/Orientation and PLA-046 Main Public Beach.
- [x] Preserve the river-to-estuary-to-sea relationship and distinguish trailhead, beach arrival and beach itself.
- [x] Define water-edge/habitat boundaries, route-state/closure authority, accessible alternatives and truthful safety/facility claims.
- [x] Exclude swimming/water-entry and unverified lifeguard, water-quality, emergency and amenity claims pending separate approval.
- [ ] Validate hydrology, tidal/shoreline ecology, erosion, access grades and coastal safety.
- [ ] Decide any water-entry policy with qualified review; confirm actual services/maintenance.
- [ ] Assign final transforms/collision, source/licence assets and profile Android performance.

**Specification:** [Detailed Object Inventory Batch 09 — Estuary and Public Beach Access](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_09_ESTUARY_AND_PUBLIC_BEACH_ACCESS.md). Four additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 10

- [x] Draft semantic object IDs and contracts for PLA-035 Station Forecourt and PLA-036 Railway Station.
- [x] Separate outdoor forecourt, public concourse, controlled platform, restricted track/operations and PLA-037 bus interchange.
- [x] Define authoritative service information, durable journey lifecycle, cancellation/interruption recovery and accessible information safeguards.
- [ ] Approve transport destinations, fleet, timetable model and any fare/ticketing policy.
- [ ] Obtain qualified track/platform/boarding/egress engineering and accessibility review.
- [ ] Reconcile station/interchange routes and supporting staff schedules.
- [ ] Assign transforms/collision, source/licence assets and profile Android performance.

**Specification:** [Detailed Object Inventory Batch 10 — Rail Station and Forecourt](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_10_RAIL_STATION_AND_FORECOURT.md). Two additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 11

- [x] Draft semantic object IDs and contracts for PLA-004 Bakery, PLA-005 General Shop, PLA-006 Community Room/Notice Point, PLA-020–022 Learner Plot Pockets A/B/C and PLA-027 Library.
- [x] Define staff/customer/civic boundaries, sourced notice lifecycle, library content provenance and private learner notes.
- [x] Define plot ownership/buildable envelopes, preview/confirm/undo/persistence and no-absence-penalty safeguards.
- [ ] Approve food/menu and shop catalogue/economy policies, including verified safety information.
- [ ] Approve notice moderation and library collection/rights/personal archive retention.
- [ ] Decide whether A/B/C are alternative, multiple, later or merged/deferred plot anchors; approve economy/build catalogue.
- [ ] Survey access/geometry, assign transforms/collision, source/licence assets and profile Android performance.

**Specification:** [Detailed Object Inventory Batch 11 — Local Services, Library and Learner Plots](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_11_LOCAL_SERVICES_LIBRARY_AND_LEARNER_PLOTS.md). Seven additional place inventories are drafted, not implemented or validated.


## Detailed physical object inventory — Batch 12

- [x] Draft semantic object IDs and place-specific contracts for PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook.
- [x] Define inward valley vs outward ocean views, camera bounds, solo/companion seats, personal space, closure and environment states.
- [x] Preserve no-learning/no-reward/no-chore/no-attendance rules and voluntary companion refusal without penalty.
- [ ] Validate terrain/edge safety, RTE-21/RTE-22, viewshed, accessible alternative and night access.
- [ ] Confirm seat/companion transforms, collision, environmental audio/lighting, asset licences and Android performance.

**Specification:** [Detailed Object Inventory Batch 12 — Scenic Overlooks](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_12_SCENIC_OVERLOOKS.md). Both inventories are drafted, not implemented or validated.


## Historical all-place detailed object inventory coverage audit — 12 batches / 55 places (superseded)

- [x] Create 12 detailed object inventory batches.
- [x] Re-fetch all 12 batch files from GitHub.
- [x] Scan for semantic object IDs using the parent-place prefix.
- [x] Confirm coverage across PLA-001 through PLA-055: **55/55 candidate place IDs present; zero missing IDs**.
- [ ] Cross-batch audit duplicate IDs, family naming, interaction tiers, access classes and state ownership.
- [ ] Reconcile each object against canonical place, route, resident, ecology and operations authorities.
- [ ] Approve object quantities, dimensions, transforms, collision and accessibility.
- [ ] Source and licence assets; profile Android and complete acceptance tests.

**Important:** 55/55 semantic ID presence is a documentation coverage check only. It is not proof of final scene completeness, engineering, safety, implementation or product-owner approval.


## Historical semantic object identifier uniqueness check — 624 IDs (superseded)

- [x] Re-fetch all 12 detailed object inventory files.
- [x] Scan identifiers matching the documented PLA###-FAMILY-## pattern.
- [x] Confirm 624 unique semantic object IDs and zero duplicate IDs in the current batch set.
- [x] Confirm 55/55 candidate place IDs represented.
- [ ] Review whether every object ID follows final family/numbering semantics and has a corresponding canonical data record.
- [ ] Validate object-state contracts and cross-system references.

**Scope:** static documentation scan only; no implementation or runtime validation.




## Emerald Valley cinema and whole-world cross-system audit

- [x] Confirm PLA-029 is the live community performance theatre, not a cinema.
- [x] Add proposed PLA-056 Emerald Valley Cinema and Personal Theatre as a separate cultural destination.
- [x] Draft the Cinema and Personal Theatre Blueprint with local-only personal playback, privacy, Android picker, rights and accessibility constraints.
- [x] Create canonical place dossier Volume 9.
- [x] Create detailed object inventory Batch 13 with 27 proposed PLA-056 semantic object IDs.
- [x] Add PLA-056 to the canonical place register and object coverage matrix.
- [x] Add provisional relative anchor (755,480) and RTE-23 proposal to the coordinate atlas and route register.
- [x] Create the Whole-World Cross-System Audit and link cinema design.
- [ ] Validate the candidate cinema siting and RTE-23 topology against the final culture-quarter layout.
- [ ] Reconcile all 56 places, 16 landscapes and 23 routes across every authoritative register.
- [ ] Complete schema-level audit of all 651 current semantic object IDs and required metadata.
- [ ] Map/validate RTE-02's lower accessible alternative; validate RTE-11 vehicle/crossing geometry and RTE-17 public boundary; survey clarified RTE-13/14/16 and RTE-18–RTE-23.
- [ ] Reconcile resident/place coverage for PLA-051–056 without inventing mandatory attendants.
- [ ] Validate cinema Android picker/URI lifecycle, codecs, subtitles, audio focus, orientation, interruption and privacy on representative devices.
- [ ] Complete safeguarding, clinical, fire/egress, accessibility, rights, ecology and Android performance reviews.
- [ ] Obtain explicit product-owner approval of the complete Emerald Valley blueprint before implementation or other worlds.

**Current audit conclusion:** broad documentation coverage is achieved, but cross-register, evidence and approval gates remain open. The cinema is a candidate addition, not implementation authorization.


The historical 55-place / 624-ID checks above are superseded by the current 13-batch, 56-place, 651-ID strict scan recorded in the Emerald Valley cinema and whole-world audit section below. The current crosswalk is 56/16/23.



- [x] Re-fetch and scan all 13 inventory files for strict semantic IDs.
- [x] Confirm 651 IDs are each represented in structured multi-column inventory rows; zero non-table/short rows detected.
- [ ] Validate full production metadata schema for every object (semantic asset key, parent place, collision, state owner, persistence, environment, LOD, accessibility, provenance/licence and acceptance tests).

This row-shape scan does not replace the required production metadata/schema validation.




## Cinema design refinement — three room identities

- [x] Define three differentiated public cinema room concepts within PLA-056: Classic Screen, Grand Screen and Premiere Lounge.
- [x] Keep private personal-video playback in a separate single-user Private Personal Theatre mode.
- [x] Add room-family object contracts and original visual identity rules; avoid branded cinema-chain imitation.
- [ ] Validate auditorium count, room dimensions, capacity, screen/projection/audio approach, acoustic separation, accessible seating and fire/egress.
- [ ] Prototype Android media playback and world-to-player transition on representative devices.
- [ ] Decide which room variants belong in the first release after performance and production-budget review.

The room names and design concepts are proposals; they do not lock final architecture, brand, capacity or release scope.




## Cross-register identifier reconciliation

- [x] Re-fetch canonical place register: 56/56 unique PLA rows.
- [x] Re-fetch current integration crosswalk: 56 PLA / 16 GEO / 23 RTE rows.
- [x] Re-fetch object coverage matrix: 56/56 unique PLA rows.
- [x] Re-fetch resident/place assignment register: 56/56 unique PLA rows after removing duplicate PLA-051–053 supplemental entries.
- [x] Re-fetch route/access register: all 23 RTE identifiers represented.
- [x] Re-scan all 13 object inventories: 651 unique semantic IDs covering all 56 parent-place IDs.
- [ ] Continue semantic validation of route endpoints, junctions, access classes and resident feasibility.
- [ ] Complete production-schema audit for all 651 object rows.
- [ ] Validate the 16 GEO anchors against terrain, hydrology, ecology and all adjoining route/place constraints.

Identifier reconciliation passes; design and physical validation remain open.




## Complete Emerald Valley learner journey integration

- [x] Create an end-to-end learner journey specification from first discovery through onboarding, first arrival, free exploration, learning, leisure, stories, personal spaces, travel, return, settings, privacy and exit.
- [x] Reconcile cinema room experiences, private local-video mode, resident autonomy, non-learning leisure, structured learning, points/upgrades and travel into one journey.
- [x] Define journey-level Gates A–H and record open decisions without inventing owner approval.
- [ ] Product-owner review the complete journey and resolve the language-choice order and audience/age policy.
- [ ] Complete the full semantic cross-system audit: route feasibility, resident schedules, object metadata, place operations, ecology, accessibility, safety and Android proof.
- [ ] Freeze a realistic first-release scope that preserves the full product vision without claiming every long-term feature ships at once.
- [ ] Obtain explicit blueprint approval before implementation or asset production.

**Status:** Journey integration document created and re-fetched successfully. It is a working baseline, not an approved or implementation-ready design.




## Production object metadata schema

- [x] Define canonical object production metadata fields and validation/promotion gates.
- [x] Document the gap between 651 semantic proposal IDs and production-ready object records.
- [ ] Approve controlled vocabularies and schema.
- [ ] Pilot the schema on representative object families from all 13 batches.
- [ ] Expand the 651 semantic proposals into complete records without changing stable IDs.
- [ ] Validate asset provenance/licences, state owners, persistence, environment, LOD, accessibility and acceptance evidence.
- [ ] Re-run automated and expert review gates before production approval.

See [Object Production Metadata Schema and Audit](EMERALD_VALLEY_OBJECT_PRODUCTION_METADATA_SCHEMA_AND_AUDIT.md).




## Dossier, resident schedule and route segment coverage scan

- [x] Scan all nine place dossier volumes: 56 unique PLA dossier headings, PLA-001–PLA-056 covered.
- [x] Compare proposed core cast and daily-routine IDs: EV-CORE-01–10 present in both.
- [x] Confirm at least one segment row for every RTE-01–23 corridor.
- [x] Expand RTE-18, RTE-21, RTE-22 and RTE-23 to two conceptual segment rows each with intermediate nodes and access intent.
- [ ] Validate RTE-19/20 segment geometry and operational access transitions.
- [ ] Validate the semantic completeness and cross-document consistency of all 56 place dossiers.
- [ ] Test the 10 proposed core resident schedules for simultaneous presence, route feasibility, service coverage, off-duty and continuity.

Coverage scans pass; semantic and physical feasibility remain open.




## Owner requirement and coordinate consistency audit

- [x] Create an owner-requirement traceability matrix mapping major user-established requirements to specifications and open evidence.
- [x] Scan all 56 coordinate rows: unique IDs, within planning bounds, no exact duplicate coordinate pairs.
- [ ] Resolve PLA-006 / PLA-053 close-proximity footprint and circulation fit (20 atlas units).
- [ ] Resolve PLA-036 / PLA-043 close-proximity footprint and circulation fit (25 atlas units).
- [x] Expand RTE-18, RTE-21, RTE-22 and RTE-23 to two conceptual segment rows each; geometry validation remains open.
- [ ] Complete cross-system geometry review before locking any footprint or route alignment.

See [Owner Requirement Traceability](EMERALD_VALLEY_OWNER_REQUIREMENT_TRACEABILITY.md).




- [x] Compare RTE-01–RTE-23 public route atlas endpoints with segment register waypoints; no endpoint mismatch detected in the coordinate strings.
- [ ] Define and validate the separate emergency/ambulance approach geometry for RTE-19-S02.
- [ ] Define and validate the separate mall loading/service approach geometry for RTE-20-S02.
- [ ] Validate all route junctions, crossings, widths, grades, surfaces, drainage, accessible alternatives and closures in a coherent terrain model.




- [x] Final strict table scan: 56 unique PLA rows in canonical/crosswalk/object coverage/resident assignment registers; 16 GEO rows; 23 RTE rows; 61 route segment rows; 651 unique object IDs across 13 batches.




- [x] Check local Markdown file links in the eight core entry documents (README, Master Blueprint, Work Register, Whole-World Audit, Complete Learner Journey, Owner Requirement Traceability, Object Production Metadata Schema/Audit and current 56/16/23 crosswalk): zero broken local links detected.
- [ ] Extend link-integrity scan to all supporting specifications and validate heading anchors.




## Latest object inventory recount — 9 December 2026

- [x] Re-fetch all 13 detailed object inventory batches and recount structured object rows.
- [x] Confirm 658 unique semantic object IDs (previous strict checkpoint: 651; seven additional rows now present).
- [x] Confirm all 56 PLA parent prefixes represented and no duplicate IDs.
- [x] Record batch counts: 62 / 72 / 52 / 55 / 37 / 68 / 44 / 56 / 47 / 32 / 77 / 29 / 27 = 658.
- [ ] Expand all 658 semantic proposals into complete production records after schema approval.
- [ ] Run full parent-place, family vocabulary, access, collision, state-owner, persistence, LOD, accessibility, provenance and acceptance-test validation.

The latest count supersedes earlier 651-ID totals. It does not change the production-readiness status.




## Route waypoint reconciliation — 9 December 2026

- [x] Compare all RTE-01–RTE-17 segment waypoint sequences with the relative atlas: all 17 match exactly.
- [x] Compare all RTE-18–RTE-23 spatial segment waypoint sequences with the relative atlas: all six match exactly.
- [x] Confirm 61 segment rows across 23 corridors, at least two per corridor.
- [x] Identify the two intentionally unanchored service/vehicle legs: RTE-19-S02 hospital ambulance access and RTE-20-S02 mall loading access.
- [ ] Site and engineer the two service/vehicle legs independently from public pedestrian routes.
- [ ] Resolve RTE-02 accessible alternative, RTE-11 vehicle/crossing boundaries and RTE-17 harbour operational boundary.
- [ ] Validate all 23 corridors against final terrain, grades, widths, crossings, accessible alternatives, weather/closure and safety requirements.

Exact coordinate agreement is not physical route validation.




## First-run journey sequence reconciliation

- [x] Reconcile first-launch order against the previously established product-owner requirement.
- [x] Correct journey: single Emerald Valley language choice → opening cinematic → Cassidy welcome → first home-world exploration/discovery → Cassidy's target-language question → first language-world journey preparation.
- [x] Place the target-language invitation after the first exploration section in the canonical learner journey.
- [ ] Validate the complete sequence with a clickable/animated Android prototype and user walkthrough before release.

Do not move the target-language question into onboarding or the opening cinematic.




## Learner-controlled resident placement reconciliation

- [x] Align the journey and assignment register with the user's requirement to choose which eligible core resident is associated with supported places.
- [x] Define general social-presence/optional-companion slots as accepting any core resident by default unless a specific authored conflict applies.
- [x] Preserve canonical home, occupation, specialist skill, identity, memories, relationships and permissions; Cassidy and protected roles remain fixed.
- [x] Draft the per-place selectable slot inventory for PLA-001–PLA-056 (see `EMERALD_VALLEY_LEARNER_SELECTABLE_RESIDENT_PLACE_SLOT_INVENTORY.md`).
- [ ] Validate every slot against schedules, routes, privacy, access boundaries and simultaneous-presence conflicts.




## Resident household and schedule feasibility findings

- [x] Confirm EV-CORE-01–10 appear in both the proposed cast and daily-routine register.
- [x] Confirm the proposal contains nine candidate households plus one reserve household.
- [x] Identify the unresolved EV-HH-02 occupant ambiguity: EV-CORE-02 or EV-CORE-03, not automatically both.
- [ ] Assign an explicit canonical home/household to every proposed core resident or document an approved shared-household arrangement; do not invent relationships.
- [ ] Validate home/work/place route feasibility and schedule overlaps.
- [ ] Define support staffing and service shift coverage without over-assigning core residents.
- [x] Create first-pass per-place learner-selectable social/companion slot inventory for all 56 places.
- [ ] Validate slot availability, travel, access, privacy and simultaneous-location conflicts.

Current routine patterns are broad day phases, not a validated minute-by-minute timetable.



## Emerald Valley — comprehensive audit and documentation stop line (9 December 2026)

- [x] Reconcile the current place/landscape/route authority baseline: 56 PLA / 16 GEO / 23 RTE.
- [x] Confirm 56 place IDs in the canonical place register and latest integration crosswalk.
- [x] Confirm the 13 object inventory batches cover all 56 place prefixes; latest recorded semantic ID count is 658.
- [x] Create first-pass learner-selectable resident place-slot inventory for PLA-001–056.
- [x] Consolidate the current design status, genuine open decisions, technical evidence gaps and next-phase gates in `EMERALD_VALLEY_FINAL_BLUEPRINT_AUDIT_AND_DESIGN_FREEZE_GATE.md`.
- [x] Identify earlier 50/17, 53/20 and 55/22 crosswalks as historical snapshots, not current authorities.
- [ ] Product-owner review of the bounded decisions in the final audit.
- [ ] Approve first-release depth and visual direction before broad asset production.
- [ ] Build and test a representative Android vertical slice before selecting/locking the production engine and scaling implementation.

**Documentation stop line:** do not add more broad Emerald Valley place, object or feature documents by default. Update the existing authoritative domain document when a specific gap is found. Preserve the 56-place long-term world. The next major design activity after owner review is the focused visual-design package, not another general blueprint expansion. No implementation or asset production is authorized yet.


## Emerald Valley — dimensioned world closure (9 December 2026)

- [x] Adopt a 2,000 m × 2,000 m metric world envelope; retain normalized atlas IDs with 2 m/unit conversion.
- [x] Specify metric placement anchors, site envelopes, building footprints, heights/floors and visual treatment for all 56 PLA places.
- [x] Specify extent, elevation band and visual treatment for all 16 GEO landscape anchors.
- [x] Specify stream, river, estuary, harbour, sea bay and beach design dimensions.
- [x] Specify approximate length, clear width, surface and grade class for all 23 route corridors.
- [x] Specify residential home modules, learner plot pocket dimensions and room programmes for principal indoor venues/home types.
- [x] Adopt the premium stylized cinematic / handcrafted storybook-warmth visual direction and material language.
- [x] Update the coordinate atlas and audit to point to the dimensioned specification.
- [ ] Create polygon terrain, building footprints, route splines and collision geometry in the chosen runtime.
- [ ] Produce approved representative 360-degree visual renders and character/building concept sheets.
- [x] Complete room programmes, target usable areas and adjacency rules for principal indoor venues and reusable home types.
- [ ] Produce detailed wall/door/window drawings, furniture coordinates and collision-ready floor plans.
- [ ] Validate collision, accessibility, memory, thermal behavior and frame rate on the actual Android device.
- [ ] Build and test a playable Emerald Valley vertical slice.

**Stop line:** Do not create more general Emerald Valley planning documents. Use the dimensioned specification as the current world-layout authority and proceed to visual blockout/production evidence. Do not call the playable world complete until the unchecked runtime and validation gates pass.


## 3D geometry, collision and construction specification — 9 December 2026

- [x] Establish a metric/world-axis and local-building coordinate contract.
- [x] Define separate render, physical-collision, navigation and interaction geometry layers.
- [x] Define collision classes for walkable surfaces, solids, low obstacles, boundaries, water, triggers, vehicles and camera obstruction.
- [x] Define terrain authoring layers, macro/district/near-field refinement targets and water/shoreline construction rules.
- [x] Define route spline, junction, door-threshold, public/private navigation and NPC navigation requirements.
- [x] Author first-pass dimensioned construction and collision plans for PLA-001 Village Green, PLA-002 Café, PLA-004 Bakery, PLA-027 Library, PLA-015 Cassidy's Home and a reusable learner-home module.
- [ ] Produce complete floor plans, elevations, opening schedules, furniture coordinates and collision proxies for every explorable Tier A/B building.
- [ ] Produce the actual terrain control-point/heightfield and water/shoreline mesh dataset.
- [ ] Produce route spline, walkable polygon and navigation datasets for all 23 routes.
- [ ] Export a connected blockout and test player/NPC collision, doors, accessibility, camera and Android performance.

**New focused authority:** [Emerald Valley — 3D Geometry, Collision, Navigation and Building Construction Specification](EMERALD_VALLEY_3D_GEOMETRY_COLLISION_AND_BUILDING_CONSTRUCTION_SPEC.md). This is a first-pass production design contract, not exported geometry or a tested build. It supplements rather than replaces the 56/16/23 dimensioned world authority.


### Additional civic buildings and outdoor-place construction plans — 9 December 2026

- [x] Add first-pass 3D floor/collision/navigation plans for PLA-029 Theatre.
- [x] Add first-pass campus, access-control and floor plans for PLA-051 Community School.
- [x] Add first-pass public/clinical/service separation and floor plans for PLA-052 General Hospital.
- [x] Add first-pass atrium, tenant, food-court and loading/service geometry for PLA-053 Mall.
- [x] Add first-pass foyer, auditorium, personal theatre and projection-zone plans for PLA-056 Cinema.
- [x] Add a place-specific outdoor seating/rest/viewpoint geometry standard for village greens, orchard/garden, riverwalk, harbour, estuary, beach, shoreline, coastal shelter and both scenic overlooks.
- [ ] Complete detailed drawings and collision/nav datasets for the remaining canonical places and all explorable interiors.
- [ ] Validate the entire public seating network, route clearances, edge protection and accessible approaches in the 3D blockout.

These additions supplement the six initial plans; they do not mean all 56 places are fully detailed or built.


### Additional place-specific 3D construction plans — 9 December 2026

- [x] Add modular outdoor market court and stall construction/collision plan for PLA-003.
- [x] Add retail floor, stock/service separation and optional residence plan for PLA-005 General Shop.
- [x] Add flexible hall, foyer, kitchenette, storage and access-state plan for PLA-006 Community Room.
- [x] Add reusable residential construction family and cluster-specific rules for PLA-010, 012, 017, 018 and 023.
- [x] Add learner plot buildable-polygon, placement validation and shared-access rules for PLA-020–022.
- [x] Add greenhouse, potting room, service-yard and visitor/staff navigation plan for PLA-025.
- [x] Add public-gallery/restricted-archive plan for PLA-028 Museum.
- [x] Add separated creative, music and quiet-room plan for PLA-030 Studio.
- [x] Add safe demonstration, staff-only powered-tool and loading plan for PLA-031 Workshop.
- [x] Add deck, landing, rail and water collision plans for PLA-008 and PLA-033 bridges.
- [x] Add forecourt, concourse, platform and rail-boundary plan for PLA-035–036.
- [x] Add bus berth, passenger-island and staff-yard separation for PLA-037–038.
- [x] Add passenger terminal, controlled gangway, cargo apron and harbour workshop plans for PLA-040–042.
- [ ] Complete remaining place-specific landscape/edge/route drawings for PLA-007, 009, 011, 016, 019, 024, 026, 032, 034, 039, 043–050 and 054–055.
- [ ] Produce elevations, opening schedules, furniture coordinates, utility routing, terrain joins and collision/navigation exports.
- [ ] Validate all plans in a connected blockout on the target Android device.

The new plans are first-pass authored spatial layouts, not surveyed/code-compliant drawings or built/tested geometry. See [3D Geometry, Collision, Navigation and Building Construction Specification](EMERALD_VALLEY_3D_GEOMETRY_COLLISION_AND_BUILDING_CONSTRUCTION_SPEC.md).


### Remaining outdoor environment construction plans — 9 December 2026

- [x] Add local site-drawing convention for outdoor places, continuous terrain, path splines, collision and navigation layers.
- [x] Add detailed courtyard/green construction plans for PLA-007, PLA-009 and PLA-019.
- [x] Add stream corridor and private garden approach plans for PLA-011 and PLA-016.
- [x] Add orchard and garden sanctuary terrain, planting, paths and interaction plans for PLA-024 and PLA-026.
- [x] Add river landing and activity meadow geometry for PLA-032 and PLA-034.
- [x] Add public harbour quay and estuary viewpoint geometry for PLA-039 and PLA-043.
- [x] Add coastal trailhead, beach arrival, main beach, quiet shoreline and coastal habitat reserve plans for PLA-044–048.
- [x] Add headland viewpoint and coastal shelter plans for PLA-049–050.
- [x] Add distinct inland valley and ocean panorama overlook plans for PLA-054–055.
- [ ] Convert all place drawings into engine-specific terrain, mesh, collision and navigation data after selecting and validating the Android-capable runtime pipeline.
- [ ] Connect all 56 place scenes and 23 route splines into a streamed playable blockout.
- [ ] Validate weather/tide/season collision stability, accessibility, camera framing, NPC permissions and Android performance.

All newly checked items are authored design instructions only. No place is marked mesh-built or runtime-tested by this documentation update.


### Canonical route-spline construction contract — 9 December 2026

- [x] Define required versioned route records for all 23 canonical RTE corridors.
- [x] Define spline, width-profile, grade, crossfall, surface, collision and navigation construction rules.
- [x] Add route-by-route production instructions for RTE-01 through RTE-23, retaining canonical lengths and widths.
- [x] Define junction snapping, bridge/stream crossing, vehicle/pedestrian separation and route-closure rules.
- [ ] Author exact world-space spline control points from the canonical route atlas.
- [ ] Generate and inspect final route surfaces, collision meshes and navigation polygons.
- [ ] Test route traversal, accessibility, NPC permissions, weather states and Android performance in the selected runtime.

The route specification is authored; the actual spline geometry and runtime data are still pending.


### Sculta pilot preparation

- `tools/3d-pipeline/sculta/PLA-002-cafe-shell-smoke-test.sculta` contains a first dimensioned shell/opening/awning/sign geometry test.
- `tools/3d-pipeline/sculta/README.md` contains pinned Termux setup and execution instructions, expected outputs and the phone-side Mesh Editor inspection checklist.
- **State:** source and instructions committed; not run on the user's phone. No generated GLB or Android compatibility claim exists yet.
