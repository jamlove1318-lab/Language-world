# Language-world Blueprint Work Register

**Status:** Active design phase — no implementation authorized  
**Last updated:** 26 November 2026  
**Purpose:** Track blueprint research, decisions, documents, dependencies, and approval gates so the project does not drift into premature development.

## Project boundary

- GoPAL-AI is a read-only reference archive.
- All new product design, specifications, assets, architecture, and implementation belong in Language-world.
- No Expo.
- No reuse of the legacy GoPAL 3D pipeline or its models, rigs, animations, scripts, tools, exporters, validators, or pipeline-specific contracts.
- Unity 6 Personal + URP is the current prototype and working architecture direction; production lock remains conditional on physical Android proof.
- Temporary assets are acceptable; the asset architecture must support reliable replacement.
- No application implementation until the Master Blueprint and required supporting specifications are reviewed and explicitly approved.

## Current authoritative documents

| Document | Role | Current state |
|---|---|---|
| [Master Blueprint](MASTER_BLUEPRINT.md) | Central product vision and system index | Working draft v0.3+; idea recovery, reconciliation and technical architecture linked; approval pending |
| [Product Systems Audit](PRODUCT_SYSTEMS_AUDIT.md) | Evidence and limitations from selected reference files | Sections 1–57; ongoing |
| [Archive Gap Audit](GOPAL_ARCHIVE_TO_LANGUAGE_WORLD_GAP_AUDIT.md) | Recovered product concepts and new-product gaps | Working research document |
| [Cassidy Character Bible](CASSIDY_CHARACTER_BIBLE.md) | Independent Language-world character canon and production direction | Working draft v0.1; review required |
| [World & Universe Bible](WORLD_UNIVERSE_BIBLE.md) | Universe hierarchy, Emerald Valley, distinct world standards and registry | Working draft v0.1; world canon incomplete |
| [Experience Catalogue](EXPERIENCE_CATALOGUE.md) | Experience taxonomy, 60 research seeds, learning integration, authoring and quality gates | Working draft v0.1; portfolio and scope require review |
| [Learning Design](LEARNING_DESIGN.md) | Capability/evidence model, adaptive support, evaluation, speech honesty, privacy and accessibility | Working draft v0.1; language scope and validation remain open |
| [World Simulation Specification](WORLD_SIMULATION_SPEC.md) | Canonical time, climate/weather, residents, ecology, plants, events, offline and performance | Working draft v0.1; clock model and world profiles remain open |
| [World Objects and Spaces](WORLD_OBJECTS_AND_SPACES.md) | Spatial hierarchy, buildings/interiors, objects, interactions, navigation, inventory and personal spaces | Working draft v0.1; launch scope and technical contracts remain open |
| [Travel Experience Specification](TRAVEL_EXPERIENCE_SPEC.md) | Route graph, transport, journey state, cinematic staging, arrival and recovery | Working draft v0.1; first route remains to be authored |
| [Audio, Voice, and Soundscape](AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md) | World sound identity, cue/mix contracts, character voice, learning audio, captions and accessibility | Working draft v0.1; engine, voice scope and production plan remain open |
| [Narrative and Story Continuity](NARRATIVE_AND_STORY_CONTINUITY_SPEC.md) | Story canon, mysteries, clues, choices, resident autonomy, quests, journal and re-entry | Working draft v0.1; initial story portfolio and canon remain open |
| [Persistence, Privacy, and Synchronization](PERSISTENCE_PRIVACY_AND_SYNC.md) | Learner identity, local-first data, sync, conflicts, memory, privacy, security, export, deletion, recovery | Working draft v0.1; identity, backend, offline promise, and policies remain open |
| [Creative Experiences and Personal Archive](CREATIVE_EXPERIENCES_AND_PERSONAL_ARCHIVE.md) | Journal, phrasebook, postcards, comics, boards, museum, capsules, conversation archive, editable source and media lifecycle | Working draft v0.1; launch scope, sharing, and creative workflow decisions remain open |
| [Technical Architecture](TECHNICAL_ARCHITECTURE.md) | Domain ownership, runtime, data/event contracts, offline, content, security and testing | Working draft v0.2; Unity integration direction added; review pending |
| [Visual and Rendering Architecture](VISUAL_AND_RENDERING_ARCHITECTURE.md) | Hybrid 2D/2.5D/3D tiers, Unity URP presentation, Android quality, assets and performance | Working draft v0.1; physical-device proof pending |
| [Android Hybrid Rendering Prototype](ANDROID_HYBRID_RENDERING_PROTOTYPE.md) | Representative Android proof plan for Unity 6 + URP | Proposed; device matrix and budgets not yet approved |
| [Emerald Valley Experience Blueprint](EMERALD_VALLEY_EXPERIENCE_BLUEPRINT.md) | Home-world geography framework, map, places, plots, activities and return experience | Working draft v0.1; geography and launch scope require review |
| [Cassidy Home and Character Experience](CASSIDY_HOME_AND_CHARACTER_EXPERIENCE.md) | First encounter, Cassidy's house, daily life, performance and boundaries | Working draft v0.1; character/room canon review pending |
| [Learning Journey Sequence](LEARNING_JOURNEY_SEQUENCE.md) | Fixed-but-varied core curriculum cycle and authoring contract | Working draft v0.1; language and lesson portfolio open |
| [Production and Quality Plan](PRODUCTION_AND_QUALITY_PLAN.md) | Roles, pipelines, QA, acceptance, device testing and release gates | Working draft v0.1; team, device and scope decisions open |
| [UX and Accessibility](UX_AND_ACCESSIBILITY_SPEC.md) | User journeys, navigation, activity lifecycle, accessibility, localization and recovery UX | Working draft v0.1; journey maps and review pending |
| [Product Scope and Release Definition](PRODUCT_SCOPE_AND_RELEASE_DEFINITION.md) | Product promise, Emerald Valley as home, learning choice, points, building/scenario upgrades, first-release framework and exclusions | Working draft v0.1; audience, economy, launch portfolio and approval remain open |
| [Source Audit](SOURCE_AUDIT.md) | Reference repository inventory and audit scope | Ongoing |
| [Foundation](FOUNDATION.md) | Initial product principles | Established foundation |
| [Architecture Decisions](ARCHITECTURE_DECISIONS.md) | Accepted constraints and unresolved choices | Maintained |
| [Engine Evaluation](ENGINE_EVALUATION.md) | Unity 6 + URP prototype direction and Android proof gate | Provisional selection recorded; production lock pending device proof |
| [Cinematic Experience Blueprint](CINEMATIC_EXPERIENCE_BLUEPRINT.md) | First-open, travel, character reveals, sequence lifecycle and cinematic quality gates | Working draft strengthened; runtime and content authoring still require review |
| [Asset Handoff Standard](ASSET_HANDOFF_STANDARD.md) | Designer delivery, semantic IDs, animation and replacement rules | Working draft strengthened with validation and authoritative boundaries |
| [Asset and Cinematic Pipeline](ASSET_AND_CINEMATIC_PIPELINE.md) | Replaceable asset contracts and engine-neutral cinematic pipeline | Working draft strengthened with ownership, versioning and independent-pipeline rules |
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
14. [x] `TECHNICAL_ARCHITECTURE.md` — working draft created; domain boundaries, runtime, data, event, privacy, content, test contracts and Unity integration direction defined; review pending.
15. [x] `UX_AND_ACCESSIBILITY_SPEC.md` — working draft created; user journeys, navigation principles, activity lifecycle, accessibility, localization and recovery UX defined; final journey mapping and review pending.
16. [ ] `PRODUCTION_AND_QUALITY_PLAN.md` — production roles, content workflows, acceptance criteria, testing and release gates.

## Open decisions register

These are intentionally unresolved; do not invent answers.

- [x] Primary audience direction: all ages (children, teenagers and adults) in one shared universe.
- [ ] Detailed age bands, age assurance, guardian/consent model, age-appropriate content policy, and supported proficiency levels.
- [ ] First target Android device(s) and minimum supported device class.
- [ ] Online/offline product promise and account model.
- [ ] Single-player versus optional connected/social experiences.
- [x] First target language: French.
- [x] Emerald Valley language: learner-selected home/support language, separate from the target language.
- [ ] French regional variety, world geography/cultural scope, supported home-language list and launch scope.
- [ ] First release experience scope and content volume.
- [x] Record Unity 6 Personal + URP as the current prototype/working direction.
- [ ] Production engine lock after representative physical-device testing.
- [ ] Backend, sync, voice, speech recognition, and privacy architecture.
- [ ] Cultural review model and language-quality assurance process.
- [ ] Accessibility requirements and test methodology.
- [ ] Production capacity, team roles, content budget, and release expectations.

## Approval gates

### Gate A — Product definition
- [x] Product vision and broad audience direction (all ages).
- [ ] Detailed age policy, accessibility target and learner-group requirements.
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


## Unity and visual-production expansion checkpoint

- [x] Record the product owner's current direction: Unity 6 Personal + URP.
- [x] Clarify that the engine decision is provisional for prototype/working architecture; production lock requires physical Android proof.
- [x] Replace stale engine-neutral/no-engine-selected wording in Master Blueprint, Architecture Decisions, Engine Evaluation and Technical Architecture.
- [x] Create Visual and Rendering Architecture for 2D, 2.5D and 3D tiers, one Unity project, location profiles, quality tiers, asset replacement and profiling.
- [x] Create Android Hybrid Rendering Prototype plan with 2D, 2.5D, 3D exterior/interior, cinematic, travel, replacement and recovery tests.
- [x] Create Emerald Valley Experience Blueprint covering geography framework, two-axis map, landscape location scenes, Cassidy's home, activities, plots and upgrades.
- [x] Create Cassidy Home and Character Experience covering first encounter, residence, daily life, agency, performance and boundaries.
- [x] Create Learning Journey Sequence covering the fixed-but-varied curriculum rhythm.
- [x] Create Production and Quality Plan.
- [x] Align Roadmap with blueprint approval, Android proof, and implementation gates.
- [ ] Product-owner review of new specifications and unresolved decisions.
- [ ] Agree physical Android device matrix and numerical performance budgets.
- [ ] Approve first-release scope, audience/age policy, language world, learning content and economy.
- [ ] Approve production engine lock after the prototype passes.

**Implementation status:** No Unity project, application code, assets, or prototype was created by this documentation update. Work was performed on a dedicated Git branch for review.


## AI governance and first-release scope checkpoint

- [x] Create AI, Voice, and Character Governance specification with capability distinctions, canon/knowledge boundaries, voice consent, privacy, safety, reliability and release gates.
- [x] Create First-Release Experience Portfolio with candidate end-to-end journey, minimum coherent content, recommended exclusions, session quality and scope-freeze decisions.
- [ ] Decide audience/age policy before open-ended AI, voice retention or social features.
- [ ] Decide whether AI/voice features are included at launch or deferred.
- [x] Record French as the first target language and learner-selected Emerald Valley language as a separate setting.
- [ ] Approve French regional variety, destination-world scope, curriculum volume, supported home-language list and content portfolio.
- [ ] Approve or defer progression economy, building catalogue and monetization.


## All-ages audience decision checkpoint

- [x] Product owner established the intended audience as all ages: children, teenagers and adults.
- [x] Record one shared universe and consistent core product identity rather than separate child/adult products.
- [x] Establish age-appropriate presentation, content, privacy and feature-safeguard principles in AI/Voice Governance and Master Blueprint.
- [ ] Define detailed age bands, age assurance, account ownership and guardian/consent flows with qualified review.
- [ ] Define age-aware content ratings, moderation, reporting and operational response before social or open-ended AI features.
- [ ] Review UX, accessibility, privacy, learning design and first-release scope against the all-ages direction.
- [ ] Reconcile regional legal/privacy requirements for intended launch markets.

**Decision status:** Broad audience direction is established. Detailed age policy and feature permissions remain open. This decision does not authorize AI, voice, social features or implementation.

- [x] Set initial onboarding to one language choice only: the learner-selected Emerald Valley language.
- [x] Place target-language choice later in Cassidy's cinematic first-open welcome as an in-world question.
- [x] Establish real plus fictional locations as a standard for every language world; French World scope includes the wider Francophone world, not France alone.
- [ ] Research and approve the French World's selected real regions, language varieties, cultural contributors and fictional geography.
- [ ] Author and approve the detailed cinematic first-open sequence and Cassidy's exact dialogue.

## Home-world and language-world spatial progression checkpoint

- [x] Create `HOME_AND_LANGUAGE_WORLD_SPATIAL_PROGRESSION_BLUEPRINT.md` covering the Emerald Valley layout, learner-owned plots, building placement, ownership boundaries, home-life loops, language-world geography, learning anchors, curriculum progression, review and first-release slice.
- [x] Expand `EMERALD_VALLEY_EXPERIENCE_BLUEPRINT.md` with plot categories, placement hierarchy, ownership, first-release balance and non-punitive home progression.
- [x] Expand `LEARNING_JOURNEY_SEQUENCE.md` with spatial learning anchors, chapter/region progression, evidence-led support and first-release world-learning slice.
- [x] Link the new spatial progression specification from the Master Blueprint.
- [ ] Review and approve the proposed Emerald Valley district layout and geography.
- [ ] Decide learner starter home, plot categories/counts, placement and relocation rules.
- [ ] Approve building catalogue, home-point economy, upgrade paths and monetization boundary.
- [ ] Research and approve the first French World micro-region, real locations, fictional geography, language variety and cultural reviewers.
- [ ] Author a complete sample French chapter mapped across specific locations and activity anchors.
- [ ] Decide first-release content volume and home/world connection rewards.
- [ ] Keep implementation blocked pending full blueprint approval and Android prototype gate.

## Physical exploration clarification

## Emerald Valley master geography draft
- [x] Create `EMERALD_VALLEY_MASTER_GEOGRAPHY.md` with a coherent valley landform proposal, drainage concept, district placement, route adjacencies, landmarks, geography-led learning profiles, production tiers, map-authoring order and acceptance tests.
- [x] Link the geography draft from the README and Master Blueprint.
- [ ] Review and approve or revise the proposed valley landform, river direction, district relationships and route network.
- [ ] Create an overhead blockout with relative geometry, then validate traversal, camera sightlines, accessibility and physical Android performance.
- [x] Create a provisional world-space coordinate convention and first coordinate register for district anchors, landmarks, buildings, candidate plots, river control points, bridges and paths.
- [x] Create `EMERALD_VALLEY_COORDINATE_AND_ORIENTATION_PLAN.md` with the coordinate proposal and dual-orientation experience contract.
- [x] Link the coordinate/orientation plan from the Master Blueprint and README.
- [ ] Review and revise proposed coordinates against the terrain and overhead blockout; resolve any conflicts before greyboxing.
- [ ] Define building footprints, entrances, door clearances, interior transforms, collision envelopes and final learner plot boundaries.
- [ ] Build and test the terrain, river, path and building-footprint greybox in-engine before approving final dimensions and placements.
- [ ] Prototype landscape-to-portrait-to-landscape handoff, Android orientation-lock behaviour and world/camera-state restoration on physical devices.



- [x] Record physical, walkable, enterable buildings and solid collision as a foundational product requirement in the Master Blueprint.
- [x] Specify complete building exteriors/interiors, solid walls and doors, collision categories, door transitions, camera profiles and Android route acceptance in the visual architecture.
- [x] Expand Emerald Valley and technical architecture specifications for physical exploration and interior continuity.
- [ ] Prototype third-person movement, camera orbit, collision, door entry, indoor navigation and exterior/interior streaming on representative Android devices.
- [ ] Define detailed camera/control settings, accessible movement alternatives, collision authoring guidelines and measurable performance budgets.


## Dual-orientation and coordinate planning

- [x] Record landscape as the primary orientation for physical world exploration and portrait as the primary orientation for focused structured learning.
- [x] Define in-world learning as a supported landscape presentation where context matters; require activity-level orientation metadata.
- [x] Define state-preserving orientation transitions and Android lifecycle/orientation-lock validation requirements.
- [x] Draft the Emerald Valley world-space coordinate convention and provisional spatial anchor register.
- [ ] Validate the coordinate proposal against terrain topology, route slopes, sightlines, building footprints and accessible circulation.
- [ ] Test the coordinate layout and orientation handoff in a representative Android greybox.


## Terrain and river topology checkpoint

- [x] Draft `EMERALD_VALLEY_TERRAIN_AND_RIVER_TOPOLOGY.md` with relative elevation bands, valley cross-section, northern stream catchment, provisional river centreline, bridge reaches, district terrain envelopes, visual-tier boundaries, traversal/accessibility tests and greybox sequence.
- [x] Link the terrain/river topology draft from the Master Blueprint.
- [ ] Review and revise elevation bands, stream sources, river spline, outlet and bridge reaches against the overhead blockout and coordinate plan.
- [ ] Create a terrain-only greybox and test downhill flow, floodplain separation, two-way traversal, accessible routes, camera collision and physical Android performance.
- [ ] Reconcile terrain results with district/building footprints and publish revised coordinate anchors only after review.
- [ ] Keep production terrain and implementation blocked pending product-owner approval and the Android proof gate.


## Emerald Valley visual direction checkpoint

- [x] Draft `EMERALD_VALLEY_VISUAL_DIRECTION.md` to define first-impression goals, visual identity, composition, landmark hierarchy, environmental storytelling, architecture, lighting, camera, reveal sequence and Android validation.
- [ ] Review and approve art direction, architecture language, palette, vegetation, lighting and camera identity with the product owner and graphics designer.
- [ ] Reconcile the visual composition with reviewed terrain topology and coordinate placements.
- [ ] Produce an actual Unity greybox screenshot and validate the visual target on representative Android hardware.
- [ ] Keep generated images as mood references only; do not treat them as production assets or exact coordinate maps.


### Emerald Valley spatial placement register
- [x] Add `docs/EMERALD_VALLEY_SPATIAL_PLACEMENT_REGISTER.md` with provisional building footprints, entrance/threshold rules, access tiers, collision expectations, placement review sequence and a physical acceptance route.
- [x] Add `data/worlds/emerald-valley/placements.v1.json` as structured greybox placement data with stable semantic IDs, transforms, footprint estimates, entrance/approach coordinates, path connections and replaceable asset-manifest placeholders.
- [ ] Validate all proposed footprints, entrance approaches, terrain pads, path clearances, camera sightlines and interior layouts in a Unity greybox.
- [ ] Review the first full-interior test set (bakery, library, Cassidy's house, learner home and station) on supported physical Android devices.
- [ ] Decide whether the garden pavilion and forest lookout shelter remain after terrain and sightline review.

**Status note:** The placement records are proposals only. No Unity scene, code, asset or playable prototype has been created. The PR remains a draft and no changes have been merged to `main`.


### Emerald Valley path network and traversal
- [x] Add `docs/EMERALD_VALLEY_PATH_NETWORK_AND_TRAVERSAL.md` with route families, route geometry rules, crossing requirements and navigation/accessibility acceptance.
- [x] Add `data/worlds/emerald-valley/routes.v1.json` with stable route/node/crossing IDs and provisional centre-line data.
- [x] Explicitly record the waterside return as unresolved; it is not a closed loop until terrain greybox proves the connection.
- [ ] Validate bidirectional navigation, route widths, gradients, accessible alternatives, bridge approaches, camera clearance and travel times in Unity.


### Emerald Valley Unity greybox construction
- [x] Add `docs/EMERALD_VALLEY_UNITY_GREYBOX_CONSTRUCTION_SPEC.md` with staged terrain, hydrology, route, building, interior, player/camera, orientation and Android proof gates.
- [x] Add `data/worlds/emerald-valley/greybox-build.v1.json` as a structured stage/dependency/exit-gate manifest.
- [x] Define a deliberately small first playable proof slice and explicit deferred scope.
- [ ] Review the construction specification and approve the pre-implementation gate.
- [ ] Select the first Android test device(s), accessibility control alternatives and first complete interior.
- [ ] Only after approval, create the clean Unity 6 + URP project and implement Stage 0 onward.


### Emerald Valley visual direction
- [x] Product owner accepted the overall visual look and emotional direction of the generated concept as the initial baseline.
- [x] Record controlled expansion: polish the first village slice, then expand districts, interiors, atmosphere and world detail gradually.
- [x] Preserve the distinction between approved overall direction and unapproved image-specific details (e.g. waterfalls, balloons, windmills, exact architecture and geography).
- [ ] Reconcile the accepted visual direction with a coordinate-accurate Unity greybox and artist handoff.
- [ ] Validate the visual target on representative Android devices.


### Emerald Valley spatial reconciliation
- [x] Cross-check the coordinate plan, terrain topology, building placements and route graph.
- [x] Record the later coordinate plan as the provisional river/bridge baseline and explicitly supersede conflicting older terrain anchors.
- [x] Record entrance-to-path spur requirements for accessible buildings.
- [x] Preserve woodland and waterside loop gaps as unresolved rather than implying completed routes.
- [ ] Validate terrain, banks, bridge decks, path slopes and building clearances in a physical greybox.
- [ ] Walk the primary route and every building entrance in both directions on Android.


### Emerald Valley overhead spatial map
- [x] Generate a north-up coordinate-based SVG map from the current placement and route registers.
- [x] Show district envelopes, building footprints/pivots, entrance markers, river spline, crossings, routes and coordinate grid.
- [x] Document map interpretation, provisional status and greybox validation requirements.
- [ ] Review district/building/route clearances and make coordinated source-data corrections where needed.
- [ ] Regenerate the map after every approved coordinate-register revision.
- [ ] Validate the layout in a physical Unity greybox on Android.


- [x] Run a preliminary pairwise plan-view overlap check on all ten registered building footprints; no rectangle overlaps detected.
- [ ] Validate building-to-path clearances, door swings, seating, platform/train envelope and terrain/floodplain fit in the greybox.


## Emerald Valley art-first redesign checkpoint

- [x] Create EMERALD_VALLEY_ART_FIRST_WORLD_DESIGN.md to establish the breathtaking first-impression target, signature panorama, landform-before-district workflow, organic village composition, visual-distance tiers, environmental life, cinematic reveal and physical/accessibility requirements.
- [x] Reframe the coordinate plan, placement register, route graph and overhead SVG as subordinate engineering aids rather than the visual design target.
- [x] Preserve the accepted premium stylized storybook direction while explicitly allowing current provisional coordinates, district envelopes, building pivots, river spline and route geometry to change when the composition requires it.
- [ ] Develop a new annotated landscape composition proposal showing foreground, village/river middle distance, background ridges, natural landmarks, station visibility and cinematic arrival viewpoint.
- [ ] Rework terrain and hydrology from landform first; only then revise district positions, building placements, bridges and path connections.
- [ ] Regenerate the overhead SVG from approved revised source data and rerun footprint, entrance, route, accessibility and crossing checks.
- [ ] Review the redesigned composition with the product owner and graphics designer; validate a representative visual slice on Android before production commitment.

**Direction change:** The overhead map is a coordination artifact, not a beauty benchmark. Previous no-overlap and spatial checks apply only to the old provisional geometry. No Unity project, application code, production asset or prototype is authorized.


## 360-degree landscape continuity checkpoint

- [x] Record continuous 360-degree free-roam exploration as a foundational Emerald Valley requirement.
- [x] Clarify that landscape is the default for world exploration; portrait is reserved for focused structured learning.
- [x] Specify independent camera orbit and character movement, all-direction navigation, complete building forms, connected return routes and multi-heading composition review.
- [ ] Include full-turn, all-direction, building-circumnavigation, route-return, riverbank and indoor/outdoor continuity tests in the revised landscape composition and Android prototype plan.
- [ ] Review every major vista and landmark from multiple headings/elevations; do not approve a location from its hero angle alone.

The opening panorama is an introduction, not a limit on the playable world. The 360-degree requirement applies to future explorable language-world locations as well.
