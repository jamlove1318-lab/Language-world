# Language-world — Development Roadmap

**Status:** Blueprint/design roadmap — no application implementation authorized  
**Principle:** Complete and approve the design foundation, validate the technical direction on physical Android devices, then implement in measured vertical slices. Do not skip gates to produce a large scaffold.

## Phase 0 — Repository and product foundation

- [x] Establish Language-world as an independent project.
- [x] Record no-Expo constraint and GoPAL-AI ideas-only/reference-only boundary.
- [x] Establish Emerald Valley as home world and distinct language worlds.
- [x] Establish Cassidy as a canonical human female character.
- [x] Establish hybrid 2D/2.5D/3D visual direction.
- [x] Create Master Blueprint and supporting-specification structure.
- [ ] Complete contribution rules, decision log conventions, validation policy and documentation navigation.
- [ ] Establish repository CI and documentation checks.

**Exit gate:** product boundary, vision and non-negotiable principles are coherent.

## Phase 1 — Product and universe blueprint completion

- [x] Consolidate recovered product ideas and transfer boundaries.
- [x] Define broad experience catalogue and learning principles.
- [x] Define Emerald Valley as home rather than the learning goal.
- [x] Define fixed-but-varied core learning path requirement.
- [x] Define home building upgrades, empty plots and scenario progression as design requirements.
- [x] Create Emerald Valley Experience Blueprint.
- [x] Create Cassidy Home and Character Experience specification.
- [x] Create Learning Journey Sequence specification.
- [ ] Approve audience, age policy, supported proficiency range and accessibility target.
- [ ] Approve first-release promise and deliberately bounded content portfolio.
- [ ] Approve Emerald Valley geography, locations, cast, room access and first destination world.
- [ ] Approve progression/economy boundaries or explicitly defer them.
- [ ] Approve AI/voice and character-memory governance.

**Exit gate:** product owner approves the universe, audience, first-release experience and safety boundaries.

## Phase 2 — Technical and visual design completion

- [x] Record Unity 6 Personal + URP as current prototype and working architecture direction.
- [x] Define hybrid 2D/2.5D/3D rendering tiers and one-project architecture.
- [x] Define replaceable semantic asset contracts and designer handoff principles.
- [x] Define Android Performance/Balanced/High quality-profile strategy.
- [x] Create Android Hybrid Rendering Prototype plan.
- [x] Update Architecture Decisions, Engine Evaluation, Technical Architecture and Master Blueprint to use consistent provisional-selection language.
- [ ] Agree minimum-supported, representative and reference Android device(s).
- [ ] Define measurable performance, thermal, battery, memory, loading and package budgets.
- [ ] Complete architecture reconciliation across UX, persistence, product scope, AI/voice and production.
- [ ] Approve backend/account/offline decisions or explicitly defer non-launch services.
- [ ] Approve device-orientation and touch/camera interaction policy.

**Exit gate:** technical design is approved and the Android prototype has an agreed device matrix and acceptance budget.

## Phase 3 — Unity 6 + URP Android proof

This is a future implementation/prototype phase, not authorized by the current documentation work.

- [ ] Create a clean Unity 6 project with pinned editor and package versions.
- [ ] Build distant 2D parallax scene.
- [ ] Build semi-distant 2.5D scene with selected 3D elements.
- [ ] Build nearby explorable 3D exterior and interior.
- [ ] Add a fresh human placeholder character and semantic animation intents.
- [ ] Add touch navigation, interaction, camera bounds and accessibility alternatives.
- [ ] Demonstrate one cinematic and one transport transition.
- [ ] Demonstrate placeholder-to-replacement asset workflow using new semantic IDs.
- [ ] Demonstrate save, force-close, relaunch and state recovery.
- [ ] Measure all required device, quality and thermal metrics on physical Android devices.
- [ ] Publish reproducible results and update Engine Evaluation/ADR.

**Exit gate:** prototype passes approved device budgets and production engine lock is explicitly approved. If it fails, revise the visual budget or reopen engine selection.

## Phase 4 — Technical foundation and production pipeline

- [ ] Establish clean project/repository structure, CI, build automation and test conventions.
- [ ] Implement domain/runtime boundaries and persistence contracts.
- [ ] Implement location loading, asset registry, semantic resolver and content versioning.
- [ ] Implement camera/input, interaction, accessibility and audio adapters.
- [ ] Implement save/recovery, lifecycle, offline behaviour and error handling.
- [ ] Establish asset import/validation, licence/provenance and replacement workflow.
- [ ] Establish performance profiling and device regression suite.

**Exit gate:** the technical foundation supports repeatable content production and recovery without coupling domain state to Unity scene objects.

## Phase 5 — First complete experience and Cassidy

- [ ] Produce approved Cassidy character asset from the independent designer workflow.
- [ ] Implement Cassidy movement, attention, expressions, semantic actions and interaction.
- [ ] Build her house and approved initial room set.
- [ ] Implement first-open introduction and Emerald Valley orientation.
- [ ] Implement bounded daily life, dialogue and memory boundaries.
- [ ] Complete one end-to-end first-visit/return journey with persistence and accessibility.

**Exit gate:** Cassidy is recognizably canonical, embodied and coherent; first-time and return experiences work end-to-end.

## Phase 6 — Emerald Valley first playable slice

- [ ] Build the approved map and first district with a coherent spatial layout.
- [ ] Add a small resident cast and independent everyday activities.
- [ ] Add one public building with interior and meaningful interaction.
- [ ] Add empty plots and a minimal tested build/upgrade flow if included in first release.
- [ ] Add bounded time/weather/ambient life and meaningful local discoveries.
- [ ] Add first core learning cycle and optional non-curriculum activity.
- [ ] Add save/re-entry, quality tiers and physical-device validation.

**Exit gate:** learner can return to a coherent home world, explore, interact, learn and resume without pressure or data loss.

## Phase 7 — First destination language world and travel

- [ ] Approve the first destination language, regional variety and world bible.
- [ ] Author distinct geography, architecture, climate, ecology, inhabitants and cultural context.
- [ ] Build the first complete train journey from Emerald Valley station to the destination.
- [ ] Implement destination arrival, world-state handoff and interruption recovery.
- [ ] Deliver a complete first destination learning cycle and activity portfolio.
- [ ] Validate that the world is not a reskin of Emerald Valley.

**Exit gate:** one distinct language world is connected by a complete durable journey and provides a satisfying learning/exploration loop.

## Phase 8 — First-release completion and expansion

- [ ] Complete the approved first-release experience portfolio.
- [ ] Add content operations, localization, privacy, support and release processes.
- [ ] Complete accessibility, device, security, performance and regression testing.
- [ ] Prepare store/release assets and user support.
- [ ] Expand worlds, transport, stories, games and creative experiences only after first-release quality is stable.

**Exit gate:** release readiness is approved against the product promise and quality plan.

## Continuous quality gates

Every feature must have:
- A documented product purpose, owner and domain state model.
- Acceptance criteria and automated/human tests.
- Explicit entry, exit, pause, interruption and recovery behaviour.
- Accessibility, localization, privacy and safety review.
- Physical Android performance budgets and lower-end fallbacks.
- Asset provenance/licence, semantic identity and replacement metadata.
- A clear distinction between planned, implemented, tested and approved.
