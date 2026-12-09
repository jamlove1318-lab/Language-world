# Language-world — Master Blueprint

**Document status:** Working draft v0.3 — expanded after further reference review; research and design in progress; not approved for implementation  
**Project:** Language-world  
**Reference archive:** `jamlove1318-lab/GoPAL-AI` (read-only)  
**Destination:** `jamlove1318-lab/Language-world`  
**Purpose:** Define the complete product we intend to create before implementation begins.

---

## 0. How to use this blueprint

This is the central product and system-design document for Language-world. It is not a claim that every design decision has been made. It consolidates the established vision, recovered ideas, explicit constraints, and the questions that must be resolved before development.

Detailed specifications will live in supporting documents and be linked from here. This document owns the overall coherence: every supporting specification must agree with the product principles and with the other systems.

### Evidence labels

- **Established:** Explicitly stated by the product owner or already accepted in the project.
- **Recovered concept:** A useful idea found in the GoPAL-AI reference archive; it must be independently redesigned.
- **Proposed:** A design direction worth evaluating, not yet a final commitment.
- **Open decision:** Requires research, comparison, testing, or product-owner approval.
- **Unverified:** Suggested by source material but not proven to work end-to-end.

### Non-negotiable project boundary

GoPAL-AI is a read-only reference archive. It may be inspected for ideas, specifications, character canon, creative material, implementation lessons, and evidence of limitations. It must never be modified as part of this project. Language-world is independently designed and implemented. Do not copy the old application wholesale, port its code, or reuse its rejected 3D pipeline, tools, exporters, scripts, models, rigs, animations, or pipeline-specific contracts.

No application implementation begins until the Master Blueprint and its required supporting specifications have been reviewed and explicitly approved.

---

# Part I — Product identity

## 1. Product definition

**Established:** Language-world is a living, explorable universe in which language learning is woven into meaningful participation in different places and experiences.

It is not a conventional course, dashboard, chatbot, collection of lesson cards, or 3D environment used merely as decoration. The world itself is the primary experience. People should be able to explore, discover, play, create, listen, speak, investigate, meet characters, follow stories, and learn through what they do.

The product must remain worthwhile even when the learner is not completing a lesson, speaking to Cassidy, or interacting with a resident. It should feel like a place with its own identity, atmosphere, activities, history, and continuity.

### 1.1 Intended emotional experience

The product should encourage:
- Curiosity: there is always something worth noticing or discovering.
- Belonging: familiar places and characters create a sense of return.
- Agency: learners choose what to explore and how to participate.
- Wonder: the universe contains surprises, secrets, stories, and unexpected events.
- Progress through capability: learners notice that they can understand and express more.
- Continuity: places, objects, stories, and relationships can remember meaningful events.
- Calm enjoyment: the experience does not punish absence or manufacture urgency.

Avoid guilt-driven streaks, manipulative emotional dependency, artificial scarcity, relentless reward loops, and progression systems that replace meaningful experiences.

## 2. Product principles

1. **World first, interface second.** Menus support the experience; they are not the experience.
2. **Learning through meaningful activity.** Language is used to understand, decide, communicate, create, and participate.
3. **A universe larger than any one character.** Cassidy is central, but the world has independent stories, places, systems, and inhabitants.
4. **Distinct worlds, not reskins.** Each language world needs its own coherent identity.
5. **Continuity with boundaries.** Remember useful events and preferences transparently, with user control and privacy.
6. **Player agency.** Offer invitations and possibilities without coercion.
7. **Authored meaning plus systemic life.** Handcrafted stories and cinematic moments coexist with believable world behaviour.
8. **Temporary assets, durable architecture.** Placeholder art is acceptable; disposable technical foundations are not.
9. **Accessibility from the design stage.** Motion, audio, text, input, and cognitive accessibility are first-class requirements.
10. **Evidence before commitment.** Engine, backend, and performance decisions require representative tests.

## 3. Audience, use context, and product boundaries

**Open decisions:** Define primary learner groups, age policy, supported proficiency ranges, accessibility needs, expected session lengths, online/offline expectations, supported platforms beyond the initial Android target, and whether the product is single-player, connected, or selectively social.

These decisions affect safety, privacy, content, architecture, moderation, account design, and production scope. They must be resolved before implementation.

---

# Part II — The universe

## 4. Universe structure and canon

**Established:** Emerald Valley is the home world, not the entire universe. Different languages correspond to distinct worlds with their own geographies and identities. The Spanish world, for example, is not simply a Spanish-themed district inside Emerald Valley.

The universe specification must define:
- The overall cosmology and world-to-world relationship.
- How travel between worlds works and what makes it possible.
- The history, geography, major locations, and defining mysteries of each world.
- Shared universe rules versus world-specific rules.
- Cultural representation principles and research standards.
- How new worlds can be added without flattening their differences.
- Canon ownership, naming, continuity, and change control.

**Proposed:** Maintain a canonical world registry and an individual World Bible for every world. The registry defines identity and cross-world metadata; each World Bible defines the authored place in depth.

## 5. Emerald Valley — the home world

Emerald Valley is the learner's first home and the introduction to the wider universe. It should feel like a real, memorable place rather than a tutorial hub.

Recovered location concepts include Mount Emerald, forest and treeline regions, streams, paths, a café, market, library, station, sanctuary, garden, and hidden routes or spaces. These are starting references, not a final map or a restriction on new ideas.

Its specification must cover:
- A readable geographical layout and navigational landmarks.
- Districts, routes, interiors, secret places, and points of interest.
- Daily life, resident routines, wildlife, and local events.
- Activities available without requiring Cassidy or a resident.
- Local stories, mysteries, games, learning opportunities, and discoveries.
- The transport station and the first journey to another world.
- Day/night, weather, seasonal, and audio identity.
- A guided first-visit route that teaches through experience rather than a long menu tutorial.

## 6. Other language worlds

Every world requires a complete identity brief before production. At minimum:
- Language and cultural scope, with clear distinction between language and nationality.
- Geography, climate, ecology, architecture, materials, settlements, and landmarks.
- History, local stories, mysteries, festivals, everyday rhythms, and social life.
- Resident communities, character roles, wildlife, and creatures.
- Food, music, soundscape, transport, objects, and environmental details.
- Language-learning contexts grounded in the world.
- Unique activities and experiences that could not be copied unchanged into another world.
- Travel links and arrival experience.
- Cultural consultation, accuracy review, and sensitivity process.

No world should be approved as a mere palette, asset, or vocabulary reskin.

---

# Part III — People and life

## 7. Cassidy — the central human character

**Established:** Cassidy is a human female character. She is not a fox, animal, mascot, or anthropomorphic creature. Her existing canonical design and character details in the reference archive are creative reference material; the new implementation must be independent.

Cassidy is the emotional heart and a distinctive companion within a much larger universe. She has her own interests, routines, stories, discoveries, friendships, commitments, and moments when she is not present with the learner.

The new design must define:
- Canonical identity, appearance, voice, history, values, humour, boundaries, and characterization.
- Motivations, needs, interests, goals, plans, and commitments.
- Perception of the environment and relevant learner context.
- Physical embodiment: movement, navigation, gaze, gestures, expressions, posture, and interaction.
- Dialogue, language adaptation, voice, and conversational limits.
- Memory: what can be remembered, why, for how long, with what provenance and user controls.
- Relationship development through meaningful shared experiences, not a simple affection score.
- Independent life simulation, including appropriate absence, quiet time, and offline boundaries.
- Narrative continuity and how authored scenes connect to her ongoing life.

Her autonomy must never imply surveillance, emotional pressure, or punishment for a learner's absence.

## 8. Residents, communities, and creatures

Residents are not interchangeable quest-givers or decorative NPCs. The design should establish believable communities with roles, routines, interests, relationships, local knowledge, and changing circumstances.

Creature and wildlife design must be world-specific. Define species, habitats, ecological roles, needs, rhythms, behaviours, communication, signs of presence, and how learners may observe or interact with them. Not every creature should be collectible, hostile, or a generic enemy.

The specification must distinguish:
- Authored named characters from systemic background population.
- Resident schedules from moment-to-moment animation.
- Friendly, neutral, helpful, guardian, dangerous, and other behaviours where appropriate.
- Creature ecology from combat or collection mechanics.
- Persistent narrative characters from temporary scene actors.

---

# Part IV — What people can experience

## 9. Experience catalogue

Language-world must support a broad catalogue of independent and connected experiences. The recovered GoPAL-AI catalogue includes concepts across discovery, search, puzzles, building, reflex and arcade games, social communication, listening, stories, adventures, and creative construction. These are idea sources, not a commitment to ship every concept.

The new catalogue should evaluate:
- Exploration and environmental discovery.
- Stories at micro, local, character, seasonal, and world-arc scales.
- Mysteries, clues, rumours, evidence, investigations, and satisfying resolutions.
- Mini-games, puzzles, strategy, reflex, building, and cooperative activities if approved.
- Cultural experiences, everyday activities, celebrations, and festivals.
- Creative tools such as postcards, phrase cards, memory boards, comics, collections, museums, and personal journals.
- Photography or capture-like experiences where supported and privacy-safe.
- Collection, inventory, crafting, personal spaces, and object histories if they add meaningful play.
- Activities that are available independently of Cassidy and residents.

Every experience must specify its purpose, core loop, entry points, player choices, language role, accessibility, state changes, persistence, replayability, failure/recovery behaviour, and content production cost.

## 10. Learning design

Learning should be contextual and purposeful rather than hidden behind a world-themed worksheet. Learners should encounter language because it helps them understand a situation, communicate, make a choice, solve a problem, or create something.

The learning specification must separately define:
- Listening comprehension.
- Reading comprehension.
- Vocabulary and phrase acquisition.
- Grammar and patterns in context.
- Speaking and conversational interaction.
- Writing and composition.
- Pronunciation and phonological awareness.
- Recall, review, spaced practice, and long-term retention.
- Adaptive assistance, hints, scaffolding, and difficulty.
- Assessment, confidence, uncertainty, and evidence of capability.

Do not claim a capability that the implementation cannot measure. Distinguish audio playback, shadowing, microphone capture, transcription, speech recognition, and measured pronunciation feedback. Define how attempts, responses, hints, confidence, skill dimensions, and recall evidence are recorded independently.

Learning should complement exploration and stories, not turn every activity into a test.

## 11. Stories, quests, mysteries, and continuity

Define a coherent narrative model for authored scenes and systemic stories. Include:
- Story scales, arcs, chapters, scenes, and optional side stories.
- Quest objectives, dependencies, choices, consequences, and completion rules.
- Clue/evidence provenance and investigation state.
- Rumours, partial information, misleading clues, and fair resolution.
- Character-specific stories and world-wide events.
- Re-entry after interruption and the ability to understand what happened.
- Replay, branching, and canon consequences.
- A durable story journal or equivalent where it helps rather than overwhelms.

The story system must not depend on volatile in-memory state or random IDs that make continuity unreliable.

## 12. Creative work and personal archive

Learners may create or keep meaningful artefacts: postcards, phrase collections, journals, memory boards, comics, discoveries, and other formats chosen after product design.

Define ownership, edit/reopen, delete, export, media lifecycle, storage limits, account scope, sync, privacy, backup, and accessibility. Personal records must be scoped to the correct learner/account. Time-locked experiences must have explicit rules for device clock changes, offline use, and early unlock policy.

---

# Part V — The living world

## 13. World simulation

Specify the simulation clock, local time zones, day/night, weather, seasons, festivals, resident schedules, ecology, world events, and ambient changes.

For every simulated system define:
- Authoritative time source and offline behaviour.
- Whether it is deterministic, seeded, scheduled, or server-authoritative.
- What is simulated continuously versus derived when the learner returns.
- Pause, background, sleep, and resume rules.
- Device-clock manipulation handling.
- Bounded offline simulation and performance budgets.
- Accessibility and user settings, including reduced stimulation where appropriate.

Avoid simulating every entity every frame. Use bounded, purposeful simulation with clear state ownership.

## 14. Objects, spaces, inventory, and interaction

Define a common interaction model for doors, furniture, tools, signs, plants, collectibles, clues, vehicles, and other objects. Specify object identity, state, ownership, provenance, persistence, interaction affordances, and reset rules.

Buildings and interiors should be designed as navigable spaces with meaningful functions, not just visual shells. Personal spaces and collections need privacy and durable ownership rules.

---

# Part VI — Travel and cinematic direction

## 15. Cinematic Experience System

Cinematics are a core presentation capability, not one-off animations buried in individual screens.

The system must support:
- Authored timelines and beats.
- Camera choreography and transitions.
- Actor blocking, movement, gestures, gaze, expressions, and animation.
- Dialogue, subtitles, voice, music, ambience, and sound effects.
- Environment, weather, lighting, and world-state cues.
- Preloading, streaming, checkpoints, and asset readiness.
- Skip, replay, pause, interruption, resume, and recovery.
- Reduced-motion and accessible alternatives.
- Localization and timing changes.
- Consistent handoff into playable control.

Cinematic presentation must not own the persistent game or world state. It presents a transition or event whose durable state is managed by the appropriate domain system.

## 16. First-open introduction

The first app experience should introduce Cassidy and the universe through a thoughtfully staged sequence. Cassidy introduces herself, guides the learner through Emerald Valley, establishes it as the home world, reveals what can be experienced there, and explains how journeys to other worlds work.

This should feel like an invitation into a place, not a conventional feature tour. The complete script, staging, camera, dialogue, audio, pacing, interaction points, skip/replay policy, and return path remain to be authored.

## 17. Travel Director and world-to-world journeys

World travel is a durable multi-stage experience:
1. Decide to travel and select/earn access according to the designed world rules.
2. Reach the correct station, terminal, port, or departure location.
3. Prepare and board the chosen transport.
4. Stage departure and transition into the journey.
5. Present the journey itself, with optional meaningful interactions.
6. Cross the world boundary and prepare the destination.
7. Arrive, disembark, and reveal the new world.
8. Hand control to the destination world in a consistent state.

The first example to design is a train journey from Emerald Valley to the Spanish world, including station, boarding, departure, travel, arrival, and destination reveal. Planes and other transport may serve longer journeys; cars, buses, boats, and other local transport should have appropriate world-specific roles and experiences.

Travel state must survive interruption, app closure, and relaunch. A cinematic cannot be the only record that a journey happened.

## 18. Character and resident reveals

Important character introductions should use anticipation, environmental hints, sound, staging, point of view, and a meaningful reveal before direct interaction. Not every encounter needs a long cinematic; the system must support short, medium, and major presentation scales.

---

# Part VII — Interface, technology, and production

## 19. User experience and accessibility

Design the complete user journey: first launch, onboarding, world entry, navigation, discovery, activity entry/exit, travel, settings, help, account, privacy, and returning after absence.

Specify interaction patterns for touch, controller/keyboard if relevant, text size, captions, transcripts, audio controls, colour and contrast, motion sensitivity, cognitive load, localization, and low-connectivity use. The interface must support the world without constantly pulling the learner out of it.

## 20. Technical architecture

**Established constraints:** No Expo. No reuse of the legacy GoPAL 3D pipeline. No engine has been selected.

The architecture must be designed around clear ownership and boundaries for:
- World and scene lifecycle.
- Characters and embodied runtime.
- World simulation and ecology.
- Narrative, quests, clues, and event continuity.
- Learning and capability evidence.
- Memory, relationships, and personal archive.
- Interaction, objects, inventory, and spaces.
- Cinematics and travel.
- Audio, accessibility, localization, and UI.
- Save data, accounts, synchronization, offline operation, privacy, and security.
- Asset registry, streaming, loading, and performance.

Persistent records require explicit learner/account scope. Cross-system effects need durable event handling, stable identifiers, idempotency, retry and recovery rules, and clear transaction boundaries. Avoid hidden cross-store mutation and fragmented sources of truth.

### 20.1 Engine decision

Godot, Unity, Unreal, and any relevant alternatives remain candidates until representative Android prototypes are measured. The comparison must cover character animation, cinematics, world streaming, tooling, asset workflows, developer productivity, licensing, package size, device compatibility, performance, and long-term maintenance.

No selection based only on reputation, screenshots, or a simple demo.

### 20.2 Android proof

The eventual representative prototype should include an outdoor environment and an interior, a new human placeholder character, animation and expression, interactive objects with persisted changes, a short story choice, a small game, layered audio, quiet mode, interruption recovery, and replacement of placeholder assets without changing gameplay.

Measure average, p95, and worst frame time; dropped frames; CPU/GPU; thermal behaviour over 20–30 minutes; memory; package and update size; startup and transition times; battery impact; audio interruption; crashes/driver issues; and save recovery on the agreed target devices.

## 21. Asset and creative production system

Temporary assets are allowed and expected during early validation. High-quality final art is not a prerequisite for proving architecture. The asset system must make later replacement predictable and safe.

Define:
- Stable semantic asset IDs independent of filenames and engine object paths.
- Asset manifests, versions, checksums, provenance, and licensing.
- Character rig/skeleton compatibility and animation/action semantics.
- Scale, units, orientation, pivots, collision, interaction targets, and material rules.
- LOD and performance tiers, variants, fallback assets, and loading behaviour.
- Validation and designer handoff requirements.
- Replacement tests on Android before content is scaled up.

Gameplay and story systems reference semantic identities and events, not artist export folders, filenames, renderer nodes, or prefab paths.

The new workflow must be independent. Do not reuse the GoPAL 3D renderer/runtime, models, meshes, rigs, animations, Blender scripts, asset factories, validators, converters, exporters, or pipeline-specific manifests and registries.

## 22. Audio, voice, and presentation

Define a coherent audio system for dialogue, narration, music, ambience, environmental effects, UI, and cinematic cues. Include mixing priorities, spatial audio decisions, dynamic transitions, subtitles/transcripts, volume controls, quiet mode, device interruption, localization, voice production, and licensing.

The final audio backend is an engine-dependent decision and must be tested on Android.

## 23. Data, privacy, safety, and reliability

Specify account identity, local-first behaviour, sync, conflict resolution, backup, deletion, export, retention, consent, analytics, telemetry, and recovery. Define what is stored, why it is stored, who can access it, and how the learner can inspect or control it.

Memory and personalization must be transparent, scoped, useful, and proportionate. Establish age and safety requirements before selecting social features, voice features, or user-generated content policies.

---

# Part VIII — Production and approval

## 24. Content production and world-authoring standards

Define repeatable pipelines for writing, world design, character design, cultural review, modelling, rigging, animation, audio, localization, testing, and release. Every content package must have clear owners, acceptance criteria, dependencies, and compatibility requirements.

Worlds and experiences should be authorable without requiring changes to core runtime code for every new location or story. The correct balance between data-driven content and bespoke authored behaviour must be tested.

## 25. Development roadmap and release gates

The implementation roadmap will be produced only after the product and technical specifications are coherent. It will identify dependencies, vertical slices, milestones, risk, team roles, test strategy, and measurable exit criteria.

Expected gates:
1. Product vision and universe approved.
2. World, character, experience, and learning specifications approved.
3. Cinematic, travel, asset, and production specifications approved.
4. Architecture, privacy, persistence, and engine decision supported by evidence.
5. Representative Android prototype passes agreed acceptance criteria.
6. First complete experience is validated end-to-end.
7. Content expansion and release readiness are approved.

A phase is not complete because code exists; it is complete when its acceptance criteria pass.

## 26. Blueprint governance

Maintain:
- A decision log with rationale and alternatives.
- An open-question and risk register.
- A traceability map from product goals to systems, requirements, and tests.
- A glossary and canonical naming registry.
- A source-evidence register separating reference findings from new design decisions.
- Version history and explicit approval status.

Changes that affect canon, user experience, architecture, privacy, or scope must be recorded and checked against dependent chapters.

---

# Current established decisions

- Language-world is a new, independent product.
- GoPAL-AI remains read-only reference material.
- No Expo.
- No reuse of the legacy GoPAL 3D pipeline or its artifacts/tooling.
- Emerald Valley is the home world, not the whole universe.
- Other language worlds must have genuinely distinct identities.
- Cassidy is a human female character and the emotional heart, not the entire product.
- The product includes experiences beyond residents and conversation: exploration, stories, mysteries, games, creativity, culture, and learning.
- First-open introduction and cinematic world travel are important experiences.
- Temporary assets are acceptable if final assets can replace them through stable contracts.
- Engine selection remains open and must be evidence-led.
- No application implementation before blueprint approval.

# Work still required before this blueprint can be approved

1. Reconcile the existing Master Blueprint and supporting specifications; see BLUEPRINT_RECONCILIATION.md.
2. Complete the engine-neutral Technical Architecture, UX/accessibility/navigation, AI/voice governance, product scope, and production/quality specifications.
3. Resolve or explicitly defer audience/age policy, first-release scope, language/world scope, account/offline promise, engine/backend/service choices, progression/monetization, and operational model.
4. Complete and approve the Emerald Valley and first destination world bibles; approve Cassidy canon and performance boundaries.
5. Author a small, coherent first-release experience portfolio with complete user journeys and acceptance criteria.
6. Cross-check domain ownership, persistence, events, time, content, accessibility, privacy, security, performance, and failure recovery across all documents.
7. Present the complete blueprint package for product-owner review and explicit approval.

GoPAL-AI idea recovery is now sufficiently broad for product-idea transfer. Further source checks should answer specific unresolved questions; no legacy assets or production pipeline need to be inspected.

**Current approval state: NOT APPROVED FOR IMPLEMENTATION.** This is the foundation draft. Its purpose is to make the next design work structured and traceable, not to pretend the universe is already fully specified.

---

# Part IX — Newly recovered design requirements

## 27. Objects, buildings, interiors, and the physical world

The reference review identifies a useful distinction between an object archetype and a placed object instance. Language-world must make this distinction explicit.

### 27.1 Object identity and lifecycle

Every authored object should be defined through:
- A stable semantic identity and object family.
- An archetype describing capabilities and constraints.
- A world instance with placement, transform, and contextual overrides.
- Optional visual, audio, collision, navigation, and interaction bindings.
- State, ownership, provenance, and lifecycle rules.
- Version compatibility and migration behaviour.

A visual asset is not the object identity. A door remains the same semantic door even if its model, material, animation, or engine implementation changes.

### 27.2 Buildings and interiors

Buildings must be treated as functional places. Their design needs to cover entrances, exits, interior topology, room-to-room navigation, occlusion, lighting, acoustic identity, interaction anchors, accessibility, loading/streaming, and save/re-entry behaviour.

The design should distinguish:
- A building's exterior identity and world placement.
- Its interior layout and room identities.
- Portals and transitions between exterior and interior spaces.
- Persistent state of doors, furniture, objects, and activities.
- Instanced or private spaces versus shared world spaces, if both are required.

### 27.3 Inventory, collections, and crafting

These are optional product systems, not automatic requirements. Each must have a clear experience purpose. Where included, define unique item identity, stackability, quantity, ownership, provenance, discovery context, durability, transfer rules, recipe requirements, consumption, output, rollback, and persistence.

Avoid adding inventory friction to experiences that are better served by direct interaction or a personal archive.

## 28. Canonical world simulation and event continuity

### 28.1 Separate kinds of time

The design must not treat all clocks as interchangeable. Specify:
- Real-world UTC time for durable timestamps and cross-device ordering.
- Learner-local time for local routines and presentation, with explicit timezone-change policy.
- Authored world time for fictional calendars, festivals, and story chronology.
- Simulation time for bounded world advancement.
- Cinematic/presentation time for authored pacing and playback.

The authoritative clock for each domain must be named. Device wall-clock changes must not corrupt durable ordering or unlock rules.

### 28.2 Simulation tiers

Use bounded simulation rather than continuously simulating every entity:
- **Active scene:** detailed interaction, movement, animation, and local events.
- **Nearby region:** simplified movement, schedules, and local state changes.
- **Distant world:** coarse schedules, event outcomes, and authored state transitions.
- **Offline/hibernating:** bounded, deterministic or reproducible advancement only where required.

Every tier needs a defined update budget, transition rule, persistence policy, and resume behaviour.

### 28.3 Durable world events

Events that affect persistent state require stable identity, source/causal references, timestamps, schema version, idempotency, deduplication, and replay/recovery rules. In-memory event delivery may support immediate presentation, but cannot be the sole record of a consequential event.

An orchestration director may select and coordinate opportunities; authoritative ownership remains with the domain that owns the quest, festival, learning evidence, inventory, relationship, or world object.

## 29. Audio, animation, and cinematic production requirements

### 29.1 Audio

The product requires semantic audio categories, location/world acoustic profiles, adaptive mixing, priority and ducking, concurrency limits, cooldowns, spatial attenuation, transitions, quiet mode, user controls, and an engine-specific playback adapter. Exact mix values are tuning data, not product canon.

Every audio asset requires provenance, licensing, technical metadata, optimization, device validation, and human listening approval.

### 29.2 Animation and character performance

Character behaviour should issue semantic performance intent—such as locomotion, posture, gaze, expression, gesture, listening, speaking, and interaction. Art assets and animation clips implement those intents through replaceable bindings.

Define rig/skeleton compatibility, retargeting, blend rules, layered performance, locomotion integration, fallback actions, and performance tiers. Gameplay must not depend on clip filenames or a specific authoring tool.

### 29.3 Cinematic system requirements

The Cinematic Experience System must be reusable across first introductions, resident reveals, stories, discoveries, festivals, and travel. A cinematic specification includes timeline beats, camera direction, actor blocking, semantic animation, dialogue, localization, voice, subtitles, music, ambience, lighting, asset preloading, checkpoints, skip/replay, interruption, recovery, and handoff to interactive control.

Cinematic playback is presentation. Persistent world, story, and travel state belongs to their respective domains.

## 30. Persistence, identity, privacy, and reliable side effects

### 30.1 Learner-scoped data

Every personal record, cache, offline queue, creation, learning result, relationship record, and world-state record must be scoped to a stable learner/account identity. Anonymous mode and later account linking require an explicit migration policy.

### 30.2 Local-first and synchronization policy

Specify which domains can operate offline, which actions require a server, how writes are queued, how conflicts are resolved, how retries are performed, and how duplicate operations are prevented. Account switching must never expose one learner's local records to another.

### 30.3 Cross-domain consistency

When one experience affects several domains—for example, a festival creating a memory, a personal artefact, a learning outcome, and a world-state change—define the durable operation and recovery behaviour. Partial failure must be visible and recoverable, not silently treated as full success.

### 30.4 Trust and privacy

Define data minimization, purpose, consent, retention, export, deletion, backup, security boundaries, and auditability. Row-level security is one layer, not proof of end-to-end security. Local storage, offline fallback, sync, logs, analytics, and deletion paths require the same scrutiny.

---

# Part X — Supporting specification set

The Master Blueprint remains the central index. These supporting documents will carry the detail needed for implementation and production. They should be created and reviewed in dependency order, not all at once.

| Supporting specification | Primary blueprint chapters | Required outcome |
|---|---|---|
| `WORLD_UNIVERSE_BIBLE.md` | 4–6 | Canon, world registry, Emerald Valley, distinct world bibles and travel geography |
| `CASSIDY_CHARACTER_BIBLE.md` | 7 | Canonical identity, personality, boundaries, voice, life, memory and relationship |
| `EXPERIENCE_CATALOGUE.md` | 9–12 | Complete experience inventory, loops, dependencies, accessibility and content costs |
| `LEARNING_DESIGN.md` | 10 | Capability model, skill evidence, practice, feedback, assessment and honest speech claims |
| `WORLD_SIMULATION_SPEC.md` | 13–14, 28 | Clock, weather, ecology, schedules, events, offline tiers and durable continuity |
| `WORLD_OBJECTS_AND_SPACES.md` | 14, 27 | Object contracts, buildings, interiors, navigation, interaction, inventory and lifecycle |
| [`CINEMATIC_EXPERIENCE_BLUEPRINT.md`](CINEMATIC_EXPERIENCE_BLUEPRINT.md) | 15–18, 29 | Timeline, camera, actors, staging, audio, accessibility, preloading and recovery |
| `TRAVEL_EXPERIENCE_SPEC.md` | 17 | Transport modes, routes, staging, journey state, arrival and handoff |
| [`ASSET_AND_CINEMATIC_PIPELINE.md`](ASSET_AND_CINEMATIC_PIPELINE.md) | 21, 29 | Semantic asset IDs, manifests, replacement, rigs, animation, provenance and designer handoff |
| [`AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md`](AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md) | 22, 29 | Audio identity, mixing, spatial behaviour, playback boundary and accessibility |
| `PERSISTENCE_PRIVACY_AND_SYNC.md` | 23, 30 | Identity, storage, offline, sync, security, privacy, export, deletion and recovery |
| [`TECHNICAL_ARCHITECTURE.md`](TECHNICAL_ARCHITECTURE.md) | 20 | Domain boundaries, engine evaluation, runtime, data and integration contracts |
| [`UX_AND_ACCESSIBILITY_SPEC.md`](UX_AND_ACCESSIBILITY_SPEC.md) | 19 | End-to-end journeys, navigation, activity lifecycle, accessibility, localization and recovery UX |
| `PRODUCTION_AND_QUALITY_PLAN.md` | 24–26 | Roles, pipelines, acceptance criteria, test strategy, milestones and release gates |

Supporting specifications must link back to the relevant blueprint chapters, use the evidence labels defined in Section 0, and record open decisions. They must not silently turn a proposal into an accepted product decision.

---

# Part XI — Current research status

## 31. Reference review coverage

The GoPAL-AI product-idea recovery is consolidated in [GOPAL_IDEA_RECOVERY_AUDIT.md](GOPAL_IDEA_RECOVERY_AUDIT.md). The repository tree inventory was complete for the inspected main-branch snapshot; selected source review is broad but not line-by-line or runtime verification. The user's transfer rule is ideas only: no GoPAL-AI code, assets, media, or production pipeline are to be transferred or inspected for reuse.

Additional selected-file review has expanded the product systems audit through:
- World object archetypes, instances, buildings, interiors, object state, inventory, and crafting.
- Environment/time models, simulation snapshots, events, festivals, and offline behaviour.
- Semantic audio, location profiles, animation intent, resident performance sequences, and a first-meeting cinematic.
- Supabase schema/RLS declarations, local storage, memory fallback, account scoping, and multi-domain side effects.
- Personal creations, Memory Museum, Journey Book, time capsules, unlock policy, and archive ownership.
- Discovery progression, canonical place IDs, transport infrastructure, and the distinction between map routes and durable travel journeys.

The findings and source limitations are recorded in `PRODUCT_SYSTEMS_AUDIT.md`. The audit is still ongoing: selected source inspection does not prove full integration, correctness, security, or end-to-end behaviour.

## 32. Immediate blueprint work order

1. Complete the document reconciliation and technical architecture.
2. Specify end-to-end user journeys, navigation, accessibility, and re-entry.
3. Define audience, age policy, first-release scope, AI/voice governance, and progression/monetization boundaries.
4. Complete actual world canon and approve Cassidy's character canon.
5. Define production, quality, security, privacy, operations, and release gates.
6. Run a full contradiction/dependency/acceptance-criteria pass across the document set.
7. Present the complete package for product-owner review and explicit approval.

Further GoPAL-AI research is now question-led rather than an open-ended audit. The user has explicitly limited transfer to ideas only; old assets and pipeline are out of scope.

**Implementation remains blocked until the Master Blueprint and its required supporting specifications are approved.**
 
## 33. Additional personal-history and travel design implications

The additional archive review makes four requirements explicit:

1. **Personal archive as an owned product capability.** Postcards, phrase cards, comics, memory boards, cultural artefacts, discoveries, and reflective records need a shared ownership/lifecycle policy. The archive must support appropriate edit, reopen, delete, export, and media handling rather than being a read-only aggregation of demo records.
2. **Time capsules require trustworthy unlock rules.** Define trusted time, timezone changes, offline operation, clock manipulation, privacy, and deletion. Demo/developer unlock affordances must never silently become production rules.
3. **Discovery requires canonical identity.** World, region, place, landmark, and hidden-location IDs must be centrally defined and migrated deliberately. Learner discovery progress is separate from authored discovery content.
4. **Travel is not map geometry.** Infrastructure and route data describe where transport can move; a travel experience additionally needs itinerary/session state, staging, boarding, departure, journey, arrival, reveal, handoff, and interruption recovery.

Detailed source observations and limitations are recorded in Sections 40–42 of `PRODUCT_SYSTEMS_AUDIT.md`. These findings remain evidence from selected reference files, not proof of complete legacy behaviour.

## 34. Cassidy canon and character bible

The independent [Cassidy Character Bible](CASSIDY_CHARACTER_BIBLE.md) is the working character specification for Language-world. It preserves the established human character identity while separating immutable visual canon, permitted world adaptation, personality, agency, memory, dialogue, physical performance, cinematics, and asset production.

The actual canonical artwork remains authoritative over conflicting written outfit descriptions. The age presentation, voice identity, backstory, world outfit variants, and detailed autonomy/memory rules remain open until reviewed. The new project must independently produce its character model, rig, animation, and runtime; no legacy Cassidy production artifact or pipeline is reusable.

The Cassidy Character Bible is a supporting draft and does not become final canon until reviewed and approved by the product owner.

## 35. Universe and world bible

The independent [World & Universe Bible](WORLD_UNIVERSE_BIBLE.md) defines the universe hierarchy, Emerald Valley as the home world, requirements for distinct language worlds, world identity standards, canonical registry requirements, and travel connections. It records recovered Emerald Valley landmarks and Japanese/French location seeds while clearly identifying the Spanish-world gap and other open decisions.

No language world is approved as complete merely because it has a list of places or a visual theme. Each launch world requires a researched world bible covering geography, culture, society, ecology, stories, language experiences, sensory identity, transport, and production requirements.


## 36. Experience catalogue and quality standard

The independent [Experience Catalogue](EXPERIENCE_CATALOGUE.md) defines the universe-wide experience taxonomy: exploration, mysteries, stories, games, language-in-the-world, culture, creativity, optional social play, world-life, travel, events, and personal archive. It recovers the 60 mini-game ideas from the GoPAL-AI research archive while explicitly distinguishing design seeds from playable, validated content.

The catalogue establishes learning-integration categories, Cassidy's non-compulsory role, experience authoring requirements, recommendation and variety principles, persistence boundaries, accessibility and safety requirements, quality gates, and a candidate first-release portfolio. It is a working specification, not an approved content commitment. No implementation is authorized until the complete blueprint is reviewed and approved.

## 37. Learning design and evidence model

The independent [Learning Design](LEARNING_DESIGN.md) specification defines contextual learning across the universe, a multidimensional capability/evidence model, adaptive support, feedback and evaluation limits, listening/speaking/reading/writing requirements, vocabulary and grammar practice, cultural/pragmatic competence, progress, learner control, privacy, persistence, and accessibility.

It explicitly separates microphone capture, shadowing, transcription, semantic response evaluation, and measured pronunciation. The product must not claim to assess a capability without appropriate evidence. Learning remains integrated into the world rather than forcing every experience into a lesson. This is a working specification; language scope, assessment validation, and implementation remain open.

## 38. Living-world simulation

The independent [World Simulation Specification](WORLD_SIMULATION_SPEC.md) defines canonical time, day/night, authored climate and weather, seasons/calendars, resident schedules and autonomy, creature ecology, plant/garden lifecycles, festivals and world events, environmental storytelling, offline catch-up, performance tiers, and durable event/recovery requirements.

The specification explicitly leaves the canonical time model, world timezone/calendar policy, offline catch-up limits, and first-release ecology open for product decisions. It rejects treating device wall time, random ambient effects, or presentation state as the source of persistent world truth. This is a working specification; no implementation is authorized.

## 39. World objects, spaces, and interaction contracts

The independent [World Objects and Spaces](WORLD_OBJECTS_AND_SPACES.md) specification defines the spatial hierarchy from universe/world through regions, places, spaces, objects, and interactions. It establishes building/interior contracts, object identity and lifecycle, contextual interactions, navigation, inventory/collections, personal spaces, semantic world events, placeholder-to-final asset replacement, accessibility, and performance requirements.

It distinguishes world-authored facts, learner-owned state, shared state, and temporary session state. It also records legacy global-state and in-memory inventory risks that must not be inherited. This is a working specification; launch scope and technical contracts remain open.

## 40. Travel Director and inter-world journey lifecycle

The independent [Travel Experience Specification](TRAVEL_EXPERIENCE_SPEC.md) defines travel as a persistent, authored experience: route graphs, transport selection, boarding/departure/journey/transfer/arrival stages, optional in-transit activities, Cassidy's role, cinematic staging, destination handoff, accessibility, interruption recovery, and privacy.

It develops the first Emerald Valley-to-Spanish-world train journey as the reference experience while distinguishing existing local vehicle loops from a complete inter-world journey. The cinematic director owns presentation; the travel domain owns durable journey state and arrival. The first route remains to be authored and approved.

## 41. Audio, voice, and world sound identity

The independent [Audio, Voice, and Soundscape Specification](AUDIO_VOICE_AND_SOUNDSCAPE_SPEC.md) defines authored sound bibles per world, semantic cue contracts, runtime mix ownership, adaptive ambience, original music, character voice, language-learning audio integrity, captions, accessibility, interruption handling, content delivery, and production review.

The specification distinguishes playback, shadowing, microphone capture, speech recognition, pronunciation assessment, and conversation. It explicitly rejects claiming pronunciation assessment from playback or recording alone, and excludes the legacy Expo Audio playback adapter. Runtime technology, voice services, and launch language scope remain open.

## 42. Narrative, story, mystery, and continuity systems

The independent [Narrative, Stories, Mysteries, and Continuity Specification](NARRATIVE_AND_STORY_CONTINUITY_SPEC.md) defines story scales, canon and knowledge ownership, story authoring, fair mysteries and clue provenance, meaningful choices and consequences, resident autonomy, Cassidy's independent narrative role, ethical quest use, journals and re-entry, durable narrative events, learning integration, and cultural/quality review.

It distinguishes world canon, learner knowledge, learner choices, character knowledge, and presentation. The specification explicitly rejects local UI state as authoritative story progress, pre-completed seed quests, and inactivity-driven story urgency. The first story portfolio and long-running universe mystery remain to be authored and approved.

## 43. Persistence, privacy, identity, and synchronization

The independent [Persistence, Privacy, and Synchronization Specification](PERSISTENCE_PRIVACY_AND_SYNC.md) defines learner identity and local-anonymous scope, account migration, offline capability classes, durable local operations, synchronization and conflict semantics, cross-domain outbox recovery, clock trust, schema/content migration, memory provenance and access, privacy, security, personal-creation media lifecycle, export, deletion, backup, and recovery.

The specification records concrete GoPAL-AI reference limitations: shared unscoped local keys, a hard-coded local demo identity, user ID loss in local memory fallbacks, seeded personal demo data, non-transactional read/write mutations, weak timestamp-derived IDs, and incomplete memory provenance. It explicitly requires isolated learner scope and honest local-versus-synced status. Backend, identity model, offline promise, voice/AI processors, and retention policy remain open. This is a working specification; no implementation is authorized.

## 44. Creative experiences and the personal archive

The independent [Creative Experiences and Personal Archive Specification](CREATIVE_EXPERIENCES_AND_PERSONAL_ARCHIVE.md) defines the learner's creative ecosystem: Journey Book and journal, postcards, phrasebook, comics/storyboards, memory boards, cultural discoveries and museum exhibits, time capsules, and selected conversation archives.

It establishes editable structured source as authoritative, with rendering and media as versioned derivatives; learner ownership and privacy; explicit sharing; AI-assistance provenance; cultural/rights review; accessibility; durable object identity and lifecycle; and export/deletion integration. It proposes a staged first-release sequence without approving scope. The GoPAL-AI research found useful seeds but also sample-only transcripts, demo unlock bypass, timestamp IDs, limited text-only creation records, and no demonstrated full edit/media/export lifecycle. No legacy implementation is reused.


## 45. GoPAL-AI idea recovery and transfer audit

The new [GoPAL-AI Idea Recovery and Transfer Audit](GOPAL_IDEA_RECOVERY_AUDIT.md) consolidates the transferable product ideas, experience patterns, design lessons, and failure lessons recovered from GoPAL-AI. Its boundary is explicit: ideas only. No source code, media, 3D models, images, animation, audio, assets, production pipeline, scripts, or implementation contracts are to be transferred.

The audit covers the place-worth-returning-to philosophy; distinct living worlds; contextual learning; a 60-seed mini-game catalogue; Cassidy and resident autonomy; narrative scales and mysteries; world simulation and ecology; objects and personal spaces; travel; audio; personal journey and creative experiences; experience direction; healthy return; and future optional social possibilities. It distinguishes documented ideas from implemented foundations and unverified claims, and records weaknesses that Language-world must not repeat.

Language-world should adopt the underlying human value, not the old feature implementation. The transfer matrix identifies ideas to adopt, redesign, expand, defer, or reject. The audit now also consolidates the early product-specification concepts (first-open and return rituals, persistent home, ambient learning, review stories, explanation modes, real-life preparation, event scale, progression dimensions, accessibility, and progressive fidelity) and records the player-facing surface/reachability lesson. This document is a research consolidation, not approval of launch scope or implementation. Product-owner review remains required.


## 46. Master Blueprint reconciliation and remaining product decisions

The [Master Blueprint Reconciliation](BLUEPRINT_RECONCILIATION.md) compares the recovered GoPAL-AI ideas with the current Language-world specification set, identifies what is already captured, and records missing product-level definitions and cross-document inconsistencies.

The central finding is that the project has broad system coverage but still needs decision closure and a coherent end-to-end product definition. Critical remaining work includes audience/age policy, first-release promise and scope, navigation and session journeys, Experience Director boundaries, actual world canon, Cassidy canon approval, AI/voice governance, and a unified technical architecture. Progression/monetization and operational/live-content policy also require explicit decisions or deferral.

The reconciliation also identifies stale work-order language, supporting-document filename mismatches, ambiguity about GoPAL-AI asset inspection, and duplicate architecture-decision numbering. The supporting-document table and work order have been corrected to reflect the current document set and the user's ideas-only boundary.

This reconciliation does not approve features, select an engine/backend, or authorize implementation. The product owner must review the open decisions and approve the complete blueprint explicitly.


## 47. Engine-neutral Technical Architecture

The working [Technical Architecture](TECHNICAL_ARCHITECTURE.md) consolidates domain ownership, logical layers, state classes, commands/events, durable cross-domain operations, runtime lifecycle, time domains, offline/sync boundaries, content packs, semantic asset resolution, cinematic/travel integration, AI/voice boundaries, privacy/security, operations, and testing.

It intentionally does not select an engine, backend, database, AI provider, or speech service. It translates the product requirements into architecture constraints while preserving the existing decisions: no Expo, no GoPAL-AI implementation or assets, renderer-independent domain truth, and Android evidence before engine selection.

This is a working architecture draft. It must be reconciled with UX/accessibility, product scope, AI/voice governance, and production/quality specifications before the blueprint can be approved.


## 48. UX, Navigation, and Accessibility Specification

The working [UX, Navigation, and Accessibility Specification](UX_AND_ACCESSIBILITY_SPEC.md) defines the world-first experience promise, information architecture principles, candidate destination taxonomy, core learner journeys, activity lifecycle, minimal HUD, touch/spatial interaction, accessibility across vision/hearing/motion/motor/cognitive/sensory needs, localization, notification boundaries, and loading/error/recovery UX.

It explicitly does not copy the GoPAL-AI tab layout or lock the final navigation model. Audience, age policy, input support, accessibility conformance target, and first-release journeys remain open. The specification must be reviewed alongside the Technical Architecture and Product Scope before approval.


## 49. Product scope, home-world identity, and progression

The working [Product Scope and Release Definition](PRODUCT_SCOPE_AND_RELEASE_DEFINITION.md) makes an explicit distinction between Emerald Valley as the learner's home and the wider universe as the place for language learning. Emerald Valley supports everyday life, conversations with Cassidy and residents, exploration, local stories, games, optional learning, and a familiar place to return to; it is not a course or the learner's singular learning goal.

The specification establishes a broad choice of learning formats across the universe: conversations, focused practice, listening, reading, writing, quizzes, puzzles, mini-games, stories, investigations, cultural activities, and location-based scenarios. Different locations can provide different contexts without every building becoming a classroom.

It also records the product owner's requirement that buildings and scenarios be upgradeable. Learners earn points through meaningful learning and participation and can invest them in visible building, interior, facility, location, and scenario improvements. Scenario upgrades may add richer staging, new variants, dialogue branches, roles, challenges, clues, and replay options. Building progress, scenario availability, learning evidence, story state, and point transactions remain distinct durable records.

The document proposes a first-release framework and quality gates while leaving exact audience, languages, launch portfolio, point economy, upgrade trees, costs, and release scope open. It is a working proposal, not implementation approval.


## 50. Structured learning path, buildable home plots, mobile map, and Cassidy's house

The product owner has clarified four connected requirements:

1. **Fixed, varied learning progression:** the core curriculum follows a deliberate sequence that alternates new-character meetings, stories, audio lessons, quizzes, puzzles, games, and renewed resident interactions. The cadence repeats with new content and skills, rather than repeating one lesson format. This structured path coexists with optional open-world home life and exploration.
2. **Learner-owned spaces:** Emerald Valley includes intentional empty plots where learners can acquire and place houses, buildings, decorations, furniture, gardens, and other items. Shared/public building upgrades, learner-owned property, and Cassidy's own home are separate ownership concepts.
3. **Spatial mobile navigation:** the Emerald Valley map pans in both horizontal and vertical directions. Individual locations use a horizontal, landscape-oriented mobile composition and may scroll horizontally. Device orientation/rotation policy remains open for usability and device testing.
4. **Cassidy's own home:** Cassidy has a distinct residence with personal rooms such as a bedroom, library/study, and kitchen. It supports her independent life and environmental storytelling; it is not a learner purchase or relationship reward.

Animation is a product-wide presentation requirement across characters, environments, travel, building upgrades, objects, stories, games, puzzles, learning feedback, and transitions. Motion must remain purposeful, replaceable, performant, interruptible, and accessible, with reduced-motion alternatives and non-motion cues.

Supporting drafts updated: Product Scope and Release Definition, Experience Catalogue, World Objects and Spaces, UX and Accessibility, Cassidy Character Bible, and World & Universe Bible. Exact learning cadence, plot count, item catalogue/economy, Cassidy room access, map scale, and device-orientation policy remain open. No implementation is authorized.


## 51. Living conversations and resident social life

Emerald Valley residents must have independent social lives and conversations with one another, not merely fixed dialogue or one-time lesson interactions. The new Living Conversation System defines context-aware AI dialogue grounded in resident identity, location, schedule, world events, knowledge boundaries, learner language needs and approved memory. Learners can observe, join, ask, request language support, choose deliberate practice or leave. Conversation remains optional and does not replace or reorder the fixed curriculum. Background social simulation is bounded and economical; AI generation is used when useful, not continuously for every off-screen resident. AI cannot directly mutate authoritative world, learning, economy or memory state. Safety, privacy, cultural review, offline fallback, accessibility, cost controls and acceptance tests are specified in [Living Conversations and Resident Social Life](LIVING_CONVERSATIONS_AND_RESIDENT_SOCIAL_LIFE.md). This is blueprint work only; implementation remains gated on approval.


## 52. Emerald Valley spatial layout proposal

The working spatial plan organizes Emerald Valley around a central Village Green and Community Square, with residential lanes and learner-owned plots, Cassidy's separate home enclave, public/social destinations, a learning and culture quarter, river and nature corridors, a railway/road transport quarter, a harbour and ship docks, and reserved expansion edges. It defines two-axis mobile map navigation separately from horizontal/landscape-oriented individual location scenes, route connections, public upgrades versus private property, recurring social spaces, animation coverage and a candidate release slice. The integrated working geography, normalized district anchors and route corridors are now established in the Complete World Integration Masterplan and Relative Coordinate Atlas. Detailed terrain geometry, plot counts, named content and release scope remain subject to review. See [Emerald Valley — Spatial World Layout Plan](EMERALD_VALLEY_WORLD_LAYOUT.md).


## 53. Emerald Valley is a complete village

Emerald Valley must be represented as a whole, coherent village—not a handful of featured buildings or a small destination hub. The café, library, market, station and harbour are landmarks within a broader settlement. The map includes multiple connected residential streets and resident homes, learner-owned plots, civic/community spaces, commerce and workplaces, culture and recreation, everyday street fabric, nature woven through neighbourhoods, village edges and countryside, and integrated transport connections. Ordinary routes and small spaces between major destinations are part of the experience. Residents live and work throughout the village and follow plausible routines; living conversations can occur across appropriate locations, not only at the café. The whole village should be geographically coherent at baseline even when interaction depth is prioritized in selected locations. Performance is handled through streaming, LOD and bounded simulation, not by shrinking the village to a few screens. See [Emerald Valley — Spatial World Layout Plan](EMERALD_VALLEY_WORLD_LAYOUT.md), section 15.


## 54. Emerald Valley residents and community structure

The complete village is inhabited by an authored community rather than a collection of isolated NPCs. The new Residents and Community Bible defines layered population tiers, neighbourhoods and households, resident identity contracts, social graph and knowledge boundaries, work/services, daily and weekly routines, resident-to-resident social life, autonomy, community events, learning opportunities, AI grounding and tiered simulation. Population size, neighbourhood count and cast remain open until housing capacity, service needs, content authoring and Android performance are evaluated. See [Emerald Valley — Residents, Neighbourhoods and Community Bible](EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md).


## 55. Candidate neighbourhood framework and community coverage

The Emerald Valley plan now proposes provisional identities for Old Village/Centre Lanes, Brookside, Garden and Orchard Lanes, Highland Edge, and the Station/Harbour Quarter. These are working concepts, not locked names or a final neighbourhood count. They are intended to test the whole-village geography, household distribution, services, routes, sound/activity transitions and resident social network. The resident roster should be authored only after terrain, water, street hierarchy and service placement are mapped. Review population coverage by neighbourhood and role rather than inventing a headcount. See sections 17–18 of [Emerald Valley — Spatial World Layout Plan](EMERALD_VALLEY_WORLD_LAYOUT.md) and [Emerald Valley — Residents, Neighbourhoods and Community Bible](EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md).

## 56. Emerald Valley visual identity: rich village, human scale

The product-owner direction is a rich village atmosphere: visually distinctive and carefully crafted, but not ordinary-looking and not a luxury bungalow colony. Architectural richness comes from human-scale variety, coherent materials, rooflines, balconies, porches, shop-homes, courtyards, gardens, layered lanes, public-space detail and lived-in activity. Avoid rows of identical villas, oversized private compounds, generic suburban grids and sparse destination clusters.

People must look like recognizable individuals with authored faces, hair, silhouettes, proportions, clothing, accessories, posture, gait, expressions, gestures and daily actions. Clothing reflects personality, occupation, climate and cultural context. Recolouring generic models is not sufficient. Animation should communicate purposeful life across residents, buildings, objects, nature, transport and activities without constant motion.

The complete specification is [Emerald Valley — Village Visual Identity and Art Direction](EMERALD_VALLEY_VILLAGE_VISUAL_IDENTITY.md). It defines architectural families, street hierarchy, materials, homes, resident individuality, wardrobe, expression, animation, interiors, camera distances, replaceable asset families, Android performance and review gates. Final visual references and production remain open; this is not approval to create assets or begin implementation.

## 57. Emerald Valley street, access and transport network

The whole village must function as a connected walkable network, not a set of disconnected destinations. Define a hierarchy of main streets, neighbourhood streets, pedestrian lanes/passages, nature trails and discreet service access. The central square is an orientation node, not a mandatory chokepoint. Multiple routes should connect neighbourhoods where geography allows. Water crossings, terrain, station/harbour approaches, resident home/work routes, pedestrian priority, accessible alternatives, landmarks and wayfinding must be designed together.

Routes are part of the experience: everyday resident movement, small discoveries, sound transitions and public life make the spaces between destinations meaningful. Vehicles and deliveries complement rather than dominate the village. Exact geometry and coordinates remain open pending terrain and network review. See [Emerald Valley — Street, Access and Transport Network Plan](EMERALD_VALLEY_STREET_AND_TRANSPORT_NETWORK.md).


## 58. Emerald Valley building and place catalogue

Emerald Valley's completeness depends on the whole settlement: homes and street fabric, daily commerce, crafts/workplaces, civic/community places, culture/recreation, nature/open-air spaces, transport/logistics and carefully justified hidden or historic places. Each authored place needs a purpose, neighbourhood relationship, access tier, residents and routines, experience opportunities, privacy/accessibility boundaries, atmosphere and replaceable asset contracts. Use a deliberate mix of full interiors, focused interiors, exterior-active places and lived-in background façades; do not promise that every building is enterable or reduce the village to a handful of landmarks.

Keep shared/public upgrades, learner-owned property and Cassidy's private home as distinct systems. Essential learning and services cannot depend on property ownership. Repeated visits should vary through grounded schedules, residents, weather, events and story context without endless dialogue loops or fabricated canon. See [Emerald Valley — Building and Place Catalogue](EMERALD_VALLEY_BUILDING_AND_PLACE_CATALOGUE.md). The catalogue remains provisional and does not authorize implementation or asset production.


## 59. Emerald Valley resident-to-place coverage and everyday life

Emerald Valley's residents must inhabit the whole village through coherent homes, households, workplaces, service roles, public and social places, routines and plausible routes. Recurring social life must be distributed across neighbourhoods rather than concentrated in the café or central square. Use population fidelity tiers and bounded near/nearby/distant/off-screen simulation; do not require continuous simulation of every resident.

Resident-place relationships must distinguish home, work, regular, social, service, route, story-linked, temporary and restricted access. Household and social links carry explicit knowledge/privacy boundaries. AI dialogue cannot invent canon, relationships, private facts or durable memories. Daily and weekly activity should vary naturally while respecting autonomy, absence without penalty and accessible routes.

See [Emerald Valley — Resident-to-Place Coverage and Everyday Life Plan](EMERALD_VALLEY_RESIDENT_TO_PLACE_COVERAGE_PLAN.md). This is a framework, not an approved named cast, population count or final schedule.


## 60. Language-first purpose with freedom to inhabit the world

Language-world is fundamentally a language-learning universe. Its worlds, residents, places, services, stories, games, creative activities and travel should give learners meaningful reasons to encounter and use language. The learner must nevertheless be free to explore, play, socialize, create, build, travel, observe or relax without every action becoming a compulsory lesson or assessment.

Maintain two complementary layers: an intentionally sequenced, visible and resumable core curriculum; and a genuinely open world of optional focused practice, embedded language use, ambient exposure and non-learning leisure. The curriculum gives direction but does not own every moment. Optional activity never silently reorders or replaces core progression. Only experiences with explicit learning objectives and valid evidence may claim assessed mastery.

Every service/place must have a believable world purpose even when no lesson is active. A completed lesson does not exhaust a place or resident. Residents are not compulsory tutors, and ordinary conversation is not automatically a quiz. Essential learning access is never gated by points, property ownership, optional attendance or village-management chores. Learners may decline, pause, leave and return without penalty.

See [Emerald Valley — Services, Occupations and Daily Activity Matrix](EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md), alongside the Learning Design, Experience Catalogue and Product Scope specifications.


## 61. Integrated language learning across the universe

Language-world is fundamentally a language-learning universe. Its structured core curriculum and the learner's freedom to inhabit the world are complementary promises. Learners need a visible, coherent and resumable learning journey, while remaining free to explore, socialize, play, create, travel, observe or relax without every action becoming compulsory study.

Every experience must distinguish core learning, optional focused practice, embedded language use, ambient exposure and non-learning leisure. Only explicit learning objectives with valid evidence may claim assessed mastery. The same approved learning objectives may be presented through stories, residents, services, games, culture, creative activities and travel while preserving stable content/evidence records. Each language world needs its own identity and coherent learning journey; Emerald Valley is the home world and bridge, not the entire course.

The integrated architecture also defines balanced skill coverage, transfer to unfamiliar contexts, adjustable support/immersion, content authenticity, AI/evidence boundaries, privacy, learner agency and success measures that prioritize actual learning and meaningful autonomy over engagement metrics.

See [Language Learning Across the Universe — Integrated Learning World Plan](LANGUAGE_LEARNING_ACROSS_THE_UNIVERSE.md), together with Learning Design, Experience Catalogue and World Universe Bible.


## 62. Emerald Valley natural world and ecology

Emerald Valley's complete village is embedded in a coherent landscape rather than placed on empty terrain. Its landform, watershed, stream and water edges, habitats, plants, wildlife, weather, seasons and environmental sound shape neighbourhood identity, routes, resident activity, discoveries and the transitions between built and natural spaces. Nature is an intrinsic part of everyday life and can also support optional exploration, creativity, stories and contextual language experiences. Quiet observation and leisure remain valid without prompts or assessment. The [Emerald Valley — Natural World, Landscape and Ecology Bible](EMERALD_VALLEY_NATURAL_WORLD_AND_ECOLOGY.md) defines the landscape hierarchy, watershed, habitat network, plant and wildlife contracts, climate dependencies, environmental storytelling, ecological review and mobile simulation tiers. The current working baseline is a temperate coastal valley with four readable seasonal phases, northern highlands, freshwater river, lower estuary and sheltered sea bay. Exact climate values, species, terrain geometry and production remain subject to ecological review.


## 63. Emerald Valley complete geographic and neighbourhood masterplan

The Emerald Valley geographic masterplan reconciles the working spatial layout, street/path network, natural-world requirements, resident coverage and building/place catalogue into one connected spatial proposal. It defines provisional valley-wide landform logic, neighbourhood roles and adjacency, street/path relationships, resident/service placement, settlement density, nature integration and the mobile overview. It also highlights a critical dependency: the ship harbour requires a credible navigable water connection; a narrow stream alone is insufficient. The integrated working baseline now adopts a freshwater stream/river widening into a navigable lower estuary/harbour and opening to a sheltered sea bay. Normalized district anchors and route corridors are recorded in the Relative Coordinate Atlas; detailed terrain, elevation, building footprints and neighbourhood-edge refinements remain open. See [Emerald Valley — Complete Geographic and Neighbourhood Masterplan](EMERALD_VALLEY_COMPLETE_GEOGRAPHIC_MASTERPLAN.md). No final map or implementation is approved.

## 64. Emerald Valley complete residential and housing masterplan

The [Emerald Valley — Complete Residential and Housing Masterplan](EMERALD_VALLEY_RESIDENTIAL_AND_HOUSING_MASTERPLAN.md) defines how the whole village's residential fabric relates to its provisional neighbourhoods, street network, households, resident routines, gardens, shared courts, privacy boundaries and public services. It sets out a varied human-scale housing typology and rich village visual language without defaulting to bungalow suburbs, luxury estates or generic repeated façades. It separately governs Cassidy's personal home and learner-owned plots, including access, placement, persistence and progression safeguards. Architecture, climate, household assignments, plot counts, coordinates and final access tiers remain open. This is a proposal only; it does not authorize implementation or production.

## 65. Emerald Valley neighbourhood composition and everyday life

The [Emerald Valley — Neighbourhood Composition and Everyday Life Plan](EMERALD_VALLEY_NEIGHBOURHOOD_COMPOSITION_AND_LIFE_PLAN.md) composes the five candidate neighbourhoods as one connected village. It connects residential fabric, places and services, residents, daily activity, routes, natural systems, learning opportunities and local atmosphere, while preserving distinct neighbourhood identities and gradual transitions. It distinguishes geographic completeness from interaction depth and keeps all exact geography, climate, architecture, counts, household assignments and coordinates open pending review. This is a planning proposal only; it does not authorize production or implementation.

## 66. Emerald Valley complete place and landmark masterplan

The [Emerald Valley — Complete Place and Landmark Masterplan](EMERALD_VALLEY_COMPLETE_PLACE_AND_LANDMARK_MASTERPLAN.md) translates the place-family catalogue into a coherent candidate portfolio across the five neighbourhoods. It defines roles and relationships for village-wide anchors, neighbourhood services, public spaces, nature destinations, transport/logistics places and special discoveries; it also covers resident use, access tiers, repeat visits, learning opportunities, upgrade boundaries, atmosphere and production depth. Candidate places, exact counts, names, coordinates, interiors and release inclusion remain provisional. This is planning only and does not authorize production or implementation.

## 67. Emerald Valley place activity and interaction blueprint

The [Emerald Valley — Place Activity and Interaction Blueprint](EMERALD_VALLEY_PLACE_ACTIVITY_AND_INTERACTION_BLUEPRINT.md) translates candidate places into operational and social activity systems. It describes learner interactions, resident/work activity, language opportunities, leisure, service states, repeat visits, access boundaries, AI authority, persistence, accessibility and QA across the square, café, market, bakery, library, workshop, repair service, garden/orchard, community spaces, culture venues, station, harbour, streets and nature places. Named residents, schedules, final place inclusion and release scope remain open. Planning only; no implementation or production is authorized.

## 68. Emerald Valley resident roster and household masterplan

The [Emerald Valley — Resident Roster and Household Masterplan](EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md) connects the village's housing, neighbourhoods, services and place activity into a coherent community roster. It defines core/supporting/visitor/ambient population tiers, role coverage, household records, neighbourhood distribution, resident identity dossiers, social graph and knowledge permissions, occupation and schedule feasibility, Cassidy's separate character/home boundary, AI canon authority and production tiers. It deliberately does not invent final names, biographies, population counts, family assignments or schedules.

## 69. Emerald Valley character design and learner personalization

The [Emerald Valley — Character Design and Personality Bible](EMERALD_VALLEY_CHARACTER_DESIGN_AND_PERSONALITY_BIBLE.md) defines a multi-dimensional identity framework for core residents: visual recognition, personality, interests, voice, language, gestures, animation, independent life and cast differentiation. It adds two learner freedoms: core residents may receive learner-chosen display names that can be changed or reset later, and explicitly eligible core-resident place slots may be assigned by the learner. Stable resident IDs and canonical identities remain unchanged; fixed characters, story-critical roles, Cassidy and mandatory curriculum continuity remain protected. Exact names, cast size, eligible slots and assignment rules remain open for review. Planning only; no production or implementation is authorized.

## 70. Emerald Valley coastal extension: sea and beach beyond the village

Emerald Valley's explorable setting is not confined to the built village. The surrounding landscape should include a distinct sea-and-beach destination outside the settlement, reached through a believable connected route and a gradual transition from village/countryside to coast. The coast is part of Emerald Valley, not a separate language world. Its shoreline form, coastal ecology, climate, settlement relationship, exact route and map placement remain open and must be reconciled with the harbour's navigable-water requirements. The sea/beach should support exploration, leisure, nature observation, stories and optional contextual language use without turning every visit into a lesson or gating core learning. See the Natural World, Geographic Masterplan, Place Catalogue and Street/Transport Network specifications. No final map or implementation is approved.

## 71. Emerald Valley coastal region and beach masterplan

The [Emerald Valley — Coastal Region and Beach Masterplan](EMERALD_VALLEY_COASTAL_REGION_AND_BEACH_MASTERPLAN.md) develops the product-owner requirement for a sea-and-beach destination beyond the built village. It treats the coast as part of Emerald Valley's surrounding geography and defines the experience promise, candidate coastal zones, relationship between freshwater, navigable harbour water and sea, route/access requirements, ecology, safety, resident life, optional learning/leisure, visual/audio direction and Android performance. The working baseline adopts a sheltered sea bay with a public beach beyond the built village, separate from the working harbour. The integrated coordinate atlas defines relative placement and routes; exact shoreline geometry, species and first-release depth remain subject to review. Planning only; no implementation or production is approved.

## 72. Emerald Valley complete world integration baseline

The [Emerald Valley — Complete World Integration and Spatial Masterplan](EMERALD_VALLEY_COMPLETE_WORLD_INTEGRATION_AND_SPATIAL_MASTERPLAN.md) is the integrated world-level baseline for Emerald Valley. It consolidates the existing domain specifications into a coherent coastal-valley geography, establishes a normalized 0–1000 planning coordinate convention and district anchors, reconciles freshwater-to-estuary-to-sea logic, separates harbour operations from the public beach, defines whole-village place coverage and resident/place assignment architecture, and integrates home development, learning, time/weather, navigation, cinematic arrival, audio, accessibility and Android performance. Dedicated domain documents remain authoritative for detailed rules. The integrated baseline is a blueprint, not authorization for implementation or production.

## 73. Emerald Valley relative coordinate atlas

The [Emerald Valley — Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md) translates the integrated world baseline into normalized 0–1000 planning anchors for the landscape, neighbourhoods, places and routes. It defines the north-west origin, east/south axis direction, macro landform, place-cluster anchors, route corridors, waterway logic, relative elevation bands, sightlines, accessibility and coordinate change control. These are stable planning references, not engine units or surveyed building footprints.


## 74. Emerald Valley school, hospital and mall additions

Three additional candidate institutions have been added to Emerald Valley without changing the project's priority or starting another world: PLA-051 Community School, PLA-052 General Hospital and PLA-053 Mall. Their dedicated [Canonical Place Dossiers, Volume 7](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_7.md) define their identity, spatial composition, operating states, people/role obligations, activities, learning boundaries, privacy/safeguarding, access and acceptance checks.

The [Canonical Place Register](EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md), [Relative Coordinate Atlas and Route Network](EMERALD_VALLEY_RELATIVE_COORDINATE_ATLAS_AND_ROUTE_NETWORK.md), [Resident/Place/Household Assignment Register](EMERALD_VALLEY_RESIDENT_PLACE_AND_HOUSEHOLD_ASSIGNMENT_REGISTER.md), [Route Segment and Access-Class Register](EMERALD_VALLEY_ROUTE_SEGMENT_AND_ACCESS_CLASS_REGISTER.md) and integration/activity specifications include matching supplemental entries. At that milestone, the working catalogue was 53 candidate PLA anchors, 16 GEO macro-landscape anchors and 20 proposed RTE corridors. This count is superseded by the scenic additions recorded in section 76: 55/16/22.

These are additive scope decisions. The original 50-place baseline, five neighbourhoods, coastal geography, Cassidy's separate home, learner plots, core cast proposals, learning architecture and outstanding Emerald Valley completion gates remain intact. The new institutions do not gate essential learning and are not implementation-approved.


## 75. Historical 53-place integration crosswalk (superseded)

The 53/16/20 crosswalk was the first expansion for the school, hospital and mall. It remains available as a historical milestone; the current authoritative integration baseline is the 55/16/22 crosswalk in section 76 and the linked reconciliation document.

The [53 Place / 16 Landscape / 20 Route Integration Reconciliation](EMERALD_VALLEY_53_PLACE_16_LANDSCAPE_20_ROUTE_INTEGRATION_RECONCILIATION.md) consolidates the original 50-place baseline with the Community School (PLA-051), General Hospital (PLA-052) and Mall (PLA-053), and adds RTE-18–RTE-20. It provides the expanded first-pass place/landscape/route traceability needed to continue the Emerald Valley completion audit. It is not engineering, safeguarding, clinical, accessibility or production approval.


## 76. Emerald Valley interactive objects, physical environment and scenic relaxation

The [Interactive Objects and Physical Environment Blueprint](EMERALD_VALLEY_INTERACTIVE_OBJECTS_AND_PHYSICAL_ENVIRONMENT_BLUEPRINT.md) now defines the physical object taxonomy, interaction tiers, collision and movement contracts, architecture/furniture/portable objects, lighting, vegetation, water/weather, transport props, asset replacement rules, environmental state and Android LOD principles.

Two dedicated scenic leisure destinations extend the working catalogue: **PLA-054 Highridge Valley Overlook** (inward-facing valley panorama) and **PLA-055 Ocean Crown Overlook** (outward-facing ocean panorama). The [Canonical Place Dossiers, Volume 8](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_8.md) and [55 Place / 16 Landscape / 22 Route Integration Reconciliation](EMERALD_VALLEY_55_PLACE_16_LANDSCAPE_22_ROUTE_INTEGRATION_RECONCILIATION.md) define their first-pass place/route integration.

The working planning catalogue at that historical checkpoint was **55 candidate PLA anchors, 16 GEO macro-landscape anchors and 22 proposed RTE corridors**. This count is superseded by section 93: 56/16/23. The original 50 places, school, hospital, mall, beach and harbour remain intact. The beach, working harbour, existing PLA-049 headland trail viewpoint and new Ocean Crown overlook are distinct.

The two new viewpoints are intentionally non-learning destinations: no lessons, quizzes, language prompts, rewards, chores, collections, attendance or progression gates. Learners can sit, enjoy the view and leave. They may invite Cassidy or any eligible resident; acceptance is voluntary, schedule-aware, route-aware and absence-safe. These are design proposals, not implementation approval.


## 77. All-place physical object coverage

The [Object and Physical Environment Coverage Matrix](EMERALD_VALLEY_OBJECT_AND_PHYSICAL_ENVIRONMENT_COVERAGE_MATRIX.md) now applies the shared interaction/object rules to all **55 candidate PLA anchors at that historical checkpoint**. Each row identifies candidate object families, interaction focus, environmental state response and access/safety boundaries. It is a first-pass coverage matrix; detailed object inventories, exact transforms, collision proxies, asset provenance, animation/audio, LOD and QA remain to be authored and validated.


## 78. Scenic viewpoint anchors and companion interaction

The [Scenic Seat, Camera, Companion and Viewpoint Anchor Register](EMERALD_VALLEY_SCENIC_SEAT_CAMERA_COMPANION_AND_VIEWPOINT_ANCHOR_REGISTER.md) now defines stable logical anchors for PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook. Each has primary/secondary view anchors, solo seating, accessible-rest candidates, optional companion positions and quiet zones. The register also defines bounded camera behaviour, seat occupancy/personal-space rules, route and weather closure handling, sound/quiet mode, absence-safe state and Android LOD constraints.

Companion invitations use an explicit voluntary lifecycle: available, invited, accepted, travelling, present, declined, unavailable, departing or interrupted. Cassidy and residents retain autonomy; declines carry no penalty, repeated prompts, guilt or relationship loss. Companions travel through valid routes and do not teleport. Solitude remains the complete default experience.

These are logical design anchors, not final transforms. Terrain survey, route grades, edge protection, accessibility review, final camera/seat geometry, audio/assets, weather/night policy, Android profiling and owner approval remain open. The two viewpoints remain non-learning leisure spaces.


## 79. Detailed object inventory — village core and Brookside

The [Detailed Object Inventory Batch 01 — Village Core and Brookside](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_01_VILLAGE_CORE_AND_BROOKSIDE.md) expands seven places (PLA-001, PLA-002, PLA-003, PLA-007, PLA-008, PLA-009 and PLA-010) from broad object-family coverage into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch explicitly distinguishes public/customer and staff zones, shared courtyard and private home thresholds, bridge and non-walkable stream edges, and public green circulation. It also defines shared contracts for doors, seating, signs, water, events, persistence and privacy. The coverage matrix links to this detailed batch.

This is authored design data, not proof of final object count, asset availability, physical placement, collision correctness, accessibility or Android performance. Exact transforms, dimensions, route clearance, asset provenance, state integration and product-owner approval remain open.


## 80. Detailed object inventory — Highland, Woodland and Residential Lanes

The [Detailed Object Inventory Batch 02 — Highland, Woodland and Residential Lanes](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_02_HIGHLAND_WOODLAND_AND_RESIDENTIAL_LANES.md) expands PLA-011 through PLA-019 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state contracts and acceptance checks.

The batch covers Brookside Stream Path, Highland Edge homes and trailhead, Lower Woodland Lookout, Cassidy's home enclave and garden approach, West Residential Lane Clusters A/B and Shared Residential Green. It distinguishes water/bank from walkable path, managed trail access from public trailhead, and the lower woodland lookout from the two major scenic overlooks. Cassidy's entries deliberately stop at exterior and permission thresholds; no private rooms or possessions are invented. Learner-owned plot pockets are reserved for a separate build-system inventory.

This is design data, not proof of surveyed placement, final geometry, asset sourcing, collision correctness, accessibility or Android performance. Route/terrain reconciliation, final transforms, asset licences, state integration and owner approval remain open.


## 81. Detailed object inventory — Garden, Orchard and Sanctuary

The [Detailed Object Inventory Batch 03 — Garden, Orchard and Sanctuary](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_03_GARDEN_ORCHARD_AND_SANCTUARY.md) expands PLA-023 through PLA-026 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state contracts and acceptance checks.

The four place identities remain distinct: residential garden/orchard lanes; a community-managed orchard; a working nursery/greenhouse service; and a quiet public garden sanctuary. The inventory covers plant and seasonal states, irrigation/climate systems, staff/customer boundaries, habitat protection, seating, paths, privacy and optional leisure.

No species, horticultural advice, harvest permissions, exact climate parameters, final terrain geometry or accessibility certification is invented. These remain dependent on ecology/governance review, surveyed blockout, asset licensing, Android profiling and owner approval. This is a design proposal, not implemented environment content.


## 82. Detailed object inventory — Culture and Creative Quarter

The [Detailed Object Inventory Batch 04 — Culture and Creative Quarter](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_04_CULTURE_AND_CREATIVE_QUARTER.md) expands PLA-028 through PLA-031 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch covers the Museum/Local Archive, Theatre, Art/Music/Creative Studio and Makers' Workshop. It defines exhibit provenance and privacy, performance lifecycle and creative rights, private-by-default learner work, and supervised versus restricted workshop interactions. It preserves the Library's distinct role and avoids treating attendance, art quality or passive observation as language mastery.

**Readiness:** these are design proposals, not implemented venues or objects. Founding collections, consent, event catalogue, script/music/voice rights, creative media scope, workshop service and safety scope, resident assignments, building geometry, accessible egress, licensed assets and Android performance remain open.


## 83. Detailed object inventory — Riverside and Riverwalk

The [Detailed Object Inventory Batch 05 — Riverside and Riverwalk](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_05_RIVERSIDE_AND_RIVERWALK.md) expands PLA-032, PLA-033 and PLA-034 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch keeps the Riverwalk Main Landing as a public rest/arrival place, the Riverwalk Bridge as pedestrian-only route infrastructure, and the Riverside Activity Lawn as flexible active/quiet recreation. It defines water-edge and barrier contracts, closure signage and accessible alternate-route expectations, optional gathering, habitat-sensitive lighting and Android water presentation. No boat boarding, swimming, potable-water point or water-contact activity is assumed.

**Readiness:** these are design proposals, not surveyed or engineered assets. Hydrology/floodplain, structural safety, route grades, accessible bypasses, planting, lighting, maintenance, final transforms, collision, asset licences, Android profiling and owner approval remain open.


## 84. Detailed object inventory — Transport and Harbour Operations

The [Detailed Object Inventory Batch 06 — Transport and Harbour Operations](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_06_TRANSPORT_AND_HARBOUR_OPERATIONS.md) expands PLA-037 through PLA-042 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch covers the Bus/Road Interchange, restricted Transport Service Yard, Harbour Public Quay, controlled Passenger Terminal/Ship Boarding, restricted Working Docks/Cargo Zone and Harbour Workshop/Stores. It explicitly separates passenger movement from cargo and staff operations, defines a canonical service/timetable state, and avoids invented destinations, fares, vessel details, cargo manifests or service claims.

**Readiness:** these are design proposals, not staffed or implemented transport services. Vehicle/fleet and schedule decisions, ship destinations, operational scopes, road/maritime/boarding safety, tidal/egress/environmental review, route geometry, resident shifts, assets/licences, collision and Android profiling remain open.


## 85. Detailed object inventory — Coastal Landscapes and Rest Points

The [Detailed Object Inventory Batch 07 — Coastal Landscapes and Rest Points](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_07_COASTAL_LANDSCAPES_AND_REST_POINTS.md) expands PLA-047 through PLA-050 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch preserves four distinct identities: a quiet shoreline, a conservation-led coastal nature area, a safe route-linked headland viewpoint and a practical coastal rest/shelter point. It defines habitat/public boundaries, safe shoreline setbacks, viewpoint edge controls, closure and alternate-route behaviour, and truthful facility information. It does not assume swimming, wildlife interaction, potable water, toilets, first aid or emergency services.

**Readiness:** these are design proposals, not surveyed or ecologically validated assets. Habitat/species, erosion/tide/swell, cliff safety, route grades, accessible alternatives, shelter siting, facility/maintenance scope, transforms, collision, licences, Android profiling and owner approval remain open.


## 86. Detailed object inventory — School, Hospital and Mall

The [Detailed Object Inventory Batch 08 — School, Hospital and Mall](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_08_SCHOOL_HOSPITAL_AND_MALL.md) expands PLA-051 through PLA-053 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The school inventory protects student/staff areas and public/private information; the hospital inventory separates public wayfinding from patient, clinical, records and ambulance operations; the mall inventory separates public circulation and tenants from loading, stockrooms, security and staff zones. Each place retains a distinct identity and does not replace the existing library, market, general shop or core curriculum.

**Readiness:** these are design proposals, not operational facilities. School safeguarding/age/term model, hospital service scope and expert review, mall tenant/licensing/commerce model, staff rosters, site survey, accessibility/egress, transforms, collision, asset licences, Android profiling and owner approval remain open.


## 87. Detailed object inventory — Estuary and Public Beach Access

The [Detailed Object Inventory Batch 09 — Estuary and Public Beach Access](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_09_ESTUARY_AND_PUBLIC_BEACH_ACCESS.md) expands PLA-043 through PLA-046 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch separates the Estuary Public Viewpoint, Coastal Approach Trailhead, Beach Arrival/Orientation Point and Main Public Beach. It defines continuous route and water-system relationships, public/habitat/service boundaries, route closures and accessible alternatives. Swimming and water entry are excluded from the baseline design; lifeguards, water quality, emergency services, tide forecasts and other facilities are not claimed without an approved source and operating model.

**Readiness:** these are design proposals, not surveyed or safety-approved coastal assets. Hydrology/tidal ecology, shore type, erosion, route grades, accessibility, water-entry policy, service availability, transforms, collision, asset licences, Android profiling and owner approval remain open.


## 88. Detailed object inventory — Rail Station and Forecourt

The [Detailed Object Inventory Batch 10 — Rail Station and Forecourt](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_10_RAIL_STATION_AND_FORECOURT.md) expands PLA-035 and PLA-036 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch preserves the outdoor Station Forecourt, public Railway Station concourse, controlled passenger platform, restricted track/operations zones and separate bus interchange. It defines a durable journey lifecycle with review, confirmation, cancellation and interruption recovery, while keeping timetables, destinations, fares and rail engineering under one authoritative model.

**Readiness:** these are design proposals, not operational railway assets. Timetable/destination/fare decisions, rail and boarding engineering, accessible circulation/egress, staff roster, route reconciliation, transforms, collision, asset licences, Android profiling and owner approval remain open.


## 89. Detailed object inventory — Local Services, Library and Learner Plots

The [Detailed Object Inventory Batch 11 — Local Services, Library and Learner Plots](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_11_LOCAL_SERVICES_LIBRARY_AND_LEARNER_PLOTS.md) expands PLA-004, PLA-005, PLA-006, PLA-020, PLA-021, PLA-022 and PLA-027 into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, state ownership and acceptance checks.

The batch distinguishes bakery craft/takeaway, everyday convenience retail and civic community coordination; defines library collection provenance, optional reading/listening and private learner notes; and specifies owner-controlled plot boundaries, buildable envelopes, preview/confirmation, undo and persistence. It explicitly does not promise that learners own all three plot pockets or that property is needed for curriculum, relationships or services.

**Readiness:** these are design proposals, not implemented places or economy features. Menu/stock/price policies, notice moderation, library collection/rights/retention, plot portfolio/allocation/economy, building catalogue, geometry, accessibility, transforms, collision, licensed assets, Android profiling and owner approval remain open.


## 90. Detailed object inventory — Scenic Overlooks

The [Detailed Object Inventory Batch 12 — Scenic Overlooks](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_12_SCENIC_OVERLOOKS.md) expands PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook into proposed semantic object IDs, interaction tiers, access boundaries, collision expectations, camera/seating/companion anchors and environment-state contracts.

Both are explicitly leisure-only. PLA-054 frames the valley inward; PLA-055 frames the ocean outward. The batch preserves solo solitude as the default, voluntary schedule-aware companion invitations, no-penalty refusal, valid travel routes and no teleportation. It does not introduce learning, rewards, chores or attendance requirements.

**Readiness:** these are design proposals, not surveyed or certified scenic assets. Terrain/edge safety, RTE-21/RTE-22, viewshed, accessible alternatives, seating transforms, companion offsets, weather/audio, lighting, asset licences, Android profiling and owner approval remain open.


## 91. Historical all-place detailed object inventory coverage — 55/55 (superseded)

At this historical checkpoint, twelve detailed object inventory batch files covered the then-current candidate register. A later 13-batch scan, recorded in section 93 and the object coverage matrix, extends coverage to PLA-001 through PLA-056.

This is a verified documentation coverage milestone: each candidate place has at least one proposed object ID in the detailed inventory set. It does **not** mean every final object instance, transform, dimension, collision proxy, interaction, animation, asset, accessibility behavior or acceptance test is complete. The inventories remain proposals.

**Next validation gate:** cross-batch consistency for duplicate IDs, object families, interaction tiers, access classes, state ownership, route/place integration and privacy/safety rules. Then validate geometry/transforms, accessibility, asset provenance/licences, Android performance and owner decisions. Do not mark Emerald Valley implementation-ready from this coverage count alone.


## 92. Semantic object identifier uniqueness — 624 IDs

At this historical checkpoint, 624 unique IDs were reported across 12 batches. The current strict 13-batch scan records 651 unique semantic IDs and 56/56 parent-place coverage in section 93.

These checks establish current document-level identifier coverage and uniqueness only. They do not prove each object is necessary, correctly placed, technically implementable, accessible, safe, licensed or tested. A later schema-level audit must validate family naming, required metadata, state ownership and cross-register references.




## 93. Cinema and private personal theatre — Emerald Valley

A separate cinema candidate, PLA-056 Emerald Valley Cinema and Personal Theatre, extends the working place portfolio to 56. PLA-029 remains the community performance theatre and must not be relabelled as a cinema. The candidate cinema supports optional authored, rights-cleared screenings and private local playback of a learner-selected video from their own Android device.

Personal media is private session content: no upload, cloud copy, public display, sharing, remote broadcast, AI analysis, resident memory, analytics of content/metadata or learning assessment by default. The core flow should use Android's system media picker/least-privilege URI access rather than broad gallery scanning. Shared screenings are deferred to a separately reviewed future proposal.

The cinema is optional leisure, never a ticket/purchase/points/property/attendance/lesson gate. See [Cinema and Personal Theatre Blueprint](EMERALD_VALLEY_CINEMA_AND_PERSONAL_THEATRE_BLUEPRINT.md), [Canonical Place Dossiers Volume 9](EMERALD_VALLEY_CANONICAL_PLACE_DOSSIERS_VOLUME_9.md), [Batch 13 Object Inventory](EMERALD_VALLEY_DETAILED_OBJECT_INVENTORY_BATCH_13_CINEMA_AND_PERSONAL_THEATRE.md), and [Whole-World Cross-System Audit](EMERALD_VALLEY_WHOLE_WORLD_CROSS_SYSTEM_AUDIT.md).

**Working planning counts after addition:** 56 candidate PLA anchors, 16 GEO macro-landscape anchors and 23 proposed RTE corridors. The updated [56/16/23 Integration Reconciliation](EMERALD_VALLEY_56_PLACE_16_LANDSCAPE_23_ROUTE_INTEGRATION_RECONCILIATION.md) is the current crosswalk; the 55/16/22 file is historical. A strict scan of all 13 inventory batches found 651 unique semantic IDs, zero duplicates and 56/56 parent-place coverage. This does not mean metadata, geometry, routes, assets, accessibility, safety, Android playback or product approval are complete. This whole-world audit is recorded in [Whole-World Cross-System Audit](EMERALD_VALLEY_WHOLE_WORLD_CROSS_SYSTEM_AUDIT.md).




## 94. Three cinema room experiences — PLA-056

The cinema design is expanded to three distinct public auditorium concepts within one venue: **Classic Screen** (warm community cinema), **Grand Screen** (original large-format panoramic auditorium) and **Premiere Lounge** (boutique recliner/lounge experience). **Private Personal Theatre** is a separate private single-user mode for local videos, not a public auditorium.

This is deliberately one cinema destination rather than three separate buildings. The designs are original and must not copy IMAX/INOX branding, trade dress or certification claims. All room dimensions, count, capacity, screen/projection/audio specifications, access, egress and production scope remain open. See the Cinema and Personal Theatre Blueprint, Volume 9 dossier and Batch 13 object inventory.




## 95. Cross-register audit checkpoint — 9 December 2026

Current authoritative register scan: 56/56 unique place rows in the canonical register, integration crosswalk, object coverage matrix and resident assignment register; 16/16 GEO rows; 23/23 route rows; 651 unique semantic object IDs across 13 inventory batches, covering all 56 parent places. A duplicate resident assignment entry for PLA-051–053 was found and removed. This is an identifier/coverage pass only; route, resident, environmental, metadata, accessibility, safety, assets, Android and owner-approval gates remain open. See [Whole-World Cross-System Audit](EMERALD_VALLEY_WHOLE_WORLD_CROSS_SYSTEM_AUDIT.md).




## 96. Complete Emerald Valley learner journey integration

The end-to-end learner experience is now consolidated in [Emerald Valley — Complete Learner Experience Journey](EMERALD_VALLEY_COMPLETE_LEARNER_EXPERIENCE_JOURNEY.md). It connects first discovery, onboarding, language identity, Cassidy's first arrival, free exploration, structured learning, everyday language, residents, places/interiors, leisure, cinema, stories, personal plots and creative work, travel, seasonal life, progression, return/recovery, settings/privacy, support and exit.

This integration is a coherence specification, not an implementation approval. It explicitly preserves open decisions, including audience/age policy, language-choice order, first target language and proficiency, account/offline promise, final cast and schedules, physical route validation, economy, cinema capacity/technology/rights, Android budgets and first-release scope. The journey document's Gates A–H define the evidence and approval required before implementation.




## 97. Production object metadata gate

The 651 unique semantic object proposals are not yet complete production records. Their compact planning tables do not consistently encode all canonical production fields. The [Object Production Metadata Schema and Audit](EMERALD_VALLEY_OBJECT_PRODUCTION_METADATA_SCHEMA_AND_AUDIT.md) now defines the record contract, validation rules and promotion gates. This is a required audit/authoring task before object production approval; no IDs are to be discarded or guessed into completion.




## 98. Place dossier and resident schedule coverage checkpoint

A heading-level scan across all nine canonical place dossier volumes found 56 unique PLA dossier headings covering PLA-001–PLA-056. A separate ID scan found EV-CORE-01–10 in both the proposed cast and daily-routine register. Every RTE-01–23 corridor has at least one segment row, but RTE-18, RTE-21, RTE-22 and RTE-23 remain single-row conceptual route proposals. Coverage is not proof of semantic consistency, schedule feasibility, accessible route geometry or safety. See the Whole-World Cross-System Audit and Work Register.




## 99. First-run language-choice order

The first-run experience uses one onboarding language choice for Emerald Valley's authored language identity; the current desired starting direction is French with a broad Francophone scope. After onboarding, an opening cinematic introduces Emerald Valley, Cassidy welcomes the learner, and the learner first explores/discovers the home world. Only after that first discovery phase does Cassidy ask which language the learner wants to learn. Do not merge these into one selector or add a long language questionnaire to onboarding. The target-language catalogue, proficiency placement and interface/support-language default remain separate design decisions. See the Complete Learner Experience Journey.




## 100. Owner-requirement traceability

[Emerald Valley Owner Requirement Traceability](EMERALD_VALLEY_OWNER_REQUIREMENT_TRACEABILITY.md) maps the major product-owner requirements to current design evidence and open validation. The coordinate spot-check found no duplicate/out-of-range place anchors, but two close pairs require footprint/circulation review: PLA-006/PLA-053 (20 atlas units) and PLA-036/PLA-043 (25 atlas units). This does not validate physical geometry.




## 101. Final register scan checkpoint

Latest strict scans confirm 56 unique place rows in the canonical, integration, object-coverage and resident-assignment registers; 16 GEO rows; 23 RTE rows; 61 route segment rows across 23 corridors; and 651 unique semantic object IDs across 13 inventory batches, covering all 56 parent-place prefixes. These remain documentation-level checks, not evidence of physical, accessibility, safety, production or runtime readiness.




## 101. Latest object inventory count — 9 December 2026

A fresh structured table-row scan of all 13 object inventory batches finds **658 unique semantic object IDs**, up from the earlier 651-ID checkpoint. Batch counts are 62, 72, 52, 55, 37, 68, 44, 56, 47, 32, 77, 29 and 27. All 56 parent-place prefixes are represented; no duplicate IDs were found. This supersedes earlier 651 totals as the current count. All 658 remain semantic proposals, not production-ready records. See the Object Production Metadata Schema and Audit and Whole-World Cross-System Audit.




## 102. Route waypoint reconciliation checkpoint

A coordinate-sequence comparison found that all 17 base routes (RTE-01–17) and all six supplemental spatial routes (RTE-18–23) reproduce the waypoint sequences in the Relative Coordinate Atlas exactly. The route register contains 61 segment rows across 23 corridors, at least two per corridor. RTE-19-S02 (ambulance/service) and RTE-20-S02 (mall loading/service) intentionally lack numeric alignments pending separate site/engineering design. This confirms document consistency only, not buildable geometry, accessibility or safety.
