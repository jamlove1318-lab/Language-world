# Language World

A living, explorable universe where people learn languages by inhabiting distinct worlds, meeting people, discovering places, and sharing meaningful experiences.

## Audience

Language World is intended for all ages—children, teenagers and adults—within one shared universe. The core experience stays consistent, while content, presentation, privacy and feature safeguards must be age-appropriate. Detailed age bands, guardian/consent flows and regional policy remain under design.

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

- **No Expo.** Current working direction: Unity 6 Personal + URP, with production lock conditional on a representative physical Android prototype.
- Use one Unity project for hybrid 2D, 2.5D and 3D presentation. Validate rendering, animation, interaction, transitions, loading, memory, battery/thermal behaviour, build size and low-end fallbacks on real devices.
- Use 2D, 2.5D, and 3D where each is appropriate.
- Start with replaceable low-poly/placeholders; establish asset manifests, dimensions, origins, collision, animation, and scene contracts before polishing content.
- Keep simulation/domain logic independent from rendering.
- Design for local-first persistence, versioned data, and explicit synchronization.

## Reference repository boundary

GoPAL-AI is a **read-only idea reference**. Transfer product ideas, experience patterns, and lessons only. Do not transfer its code, images, models, audio, media, other assets, or production pipeline. Do not modify GoPAL-AI. Reimagine and improve selected ideas here; do not copy its implementation.

## Project status

The project remains in blueprint/design. Unity 6 Personal + URP is the current prototype and working architecture direction; the production engine lock requires measured Android proof. No application implementation is authorized until the blueprint is reviewed and explicitly approved.

See [Foundation](docs/FOUNDATION.md), [Architecture Decisions](docs/ARCHITECTURE_DECISIONS.md), [Source Audit](docs/SOURCE_AUDIT.md), and [Roadmap](docs/ROADMAP.md).

## Audit documents

- [Source repository audit](docs/SOURCE_AUDIT.md)
- [GoPAL-AI Idea Recovery and Transfer Audit](docs/GOPAL_IDEA_RECOVERY_AUDIT.md) — recovered product ideas, experience patterns, evidence limits, failure lessons, and explicit no-assets transfer decisions.
- [Blueprint Reconciliation](docs/BLUEPRINT_RECONCILIATION.md) — missing product decisions, document inconsistencies, and the remaining approval path.
- [Technical Architecture](docs/TECHNICAL_ARCHITECTURE.md) — domain/runtime boundaries and Unity 6 integration direction.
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

## Project documentation

- [Master Blueprint](docs/MASTER_BLUEPRINT.md) — central product specification (working draft; not approved for implementation).
- [Blueprint Work Register](docs/BLUEPRINT_WORK_REGISTER.md) — tracks research, supporting specifications, open decisions, and approval gates.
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


## Visual production and next design specifications

- [Visual and Rendering Architecture](docs/VISUAL_AND_RENDERING_ARCHITECTURE.md) — Unity 6 + URP, hybrid 2D/2.5D/3D tiers, camera, lighting, Android quality profiles, asset replacement and performance.
- [Android Hybrid Rendering Prototype](docs/ANDROID_HYBRID_RENDERING_PROTOTYPE.md) — physical-device proof plan before production engine lock.
- [Emerald Valley Experience Blueprint](docs/EMERALD_VALLEY_EXPERIENCE_BLUEPRINT.md) — home-world geography framework, map, locations, Cassidy's neighbourhood, empty plots, activities and upgrades.
- [Cassidy Home and Character Experience](docs/CASSIDY_HOME_AND_CHARACTER_EXPERIENCE.md) — first encounter, Cassidy's house, daily life, embodiment and boundaries.
- [Learning Journey Sequence](docs/LEARNING_JOURNEY_SEQUENCE.md) — fixed-but-varied core curriculum sequence and authoring contract.
- [Production and Quality Plan](docs/PRODUCTION_AND_QUALITY_PLAN.md) — production workstreams, asset workflow, QA, acceptance criteria and release gates.


- [AI, Voice, and Character Governance](docs/AI_VOICE_AND_CHARACTER_GOVERNANCE.md) — AI capability boundaries, character canon, voice consent, privacy and safety.
- [First-Release Experience Portfolio](docs/FIRST_RELEASE_EXPERIENCE_PORTFOLIO.md) — candidate end-to-end first release, content boundaries and scope decisions.

## Language selection model

**Established product-owner decisions:** French is the first language-learning world to develop. Emerald Valley must use the language the learner chooses as their preferred home/support language; it must not impose one universal default. These are separate settings: the chosen Emerald Valley language supports home-world conversations, explanations, guidance and interface content, while the destination world's target language is what the learner is studying. A learner may therefore choose Hindi or English for Emerald Valley while learning French, for example. The chosen home/support language must be changeable, and the app must clearly explain when a requested language is not yet supported rather than silently substituting another. The French world's specific regional variety, geography and cultural scope remain open for research and approval.

## First-open flow and language-world geography

## Emerald Valley geography

The first dedicated [Emerald Valley Master Geography](docs/EMERALD_VALLEY_MASTER_GEOGRAPHY.md) draft proposes the valley landform, river system, district placement, route relationships, landmarks, and a location-based learning profile. It is a working proposal for review, not an approved final map or coordinate plan.


Initial onboarding asks for only one language choice: the learner's preferred language for Emerald Valley. The app then moves into Cassidy's cinematic welcome and home-world introduction. After that experience, Cassidy asks which language the learner wants to learn; French is the first target world. This target choice is made in-world, not in the initial onboarding form.

All language worlds combine carefully researched real places with original fictional locations. The French World represents the wider Francophone world rather than France alone, and future worlds follow the same global, culturally careful approach.

The follow-on [Emerald Valley Overhead Blockout](docs/EMERALD_VALLEY_OVERHEAD_BLOCKOUT.md) turns that proposal into a relative overhead arrangement, river/terrain concept, route hierarchy, district adjacencies, landmark tests and greybox validation sequence. It remains a review draft, not an approved map.


## World navigation, orientation and coordinates

The [Emerald Valley Coordinate Layout and Dual-Orientation Experience](docs/EMERALD_VALLEY_COORDINATE_AND_ORIENTATION_PLAN.md) proposes landscape for 360-degree physical world exploration and portrait for focused learning, with deliberate transitions that preserve the learner's world location and state. It also introduces a provisional metric coordinate system and placement anchors for districts, buildings, candidate home plots, river, bridges and paths. All coordinates remain draft greybox values pending terrain, traversal, accessibility and Android testing.
