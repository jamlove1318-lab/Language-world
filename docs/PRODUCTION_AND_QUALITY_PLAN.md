# Language-world — Production and Quality Plan

**Status:** Working plan v0.1 — team capacity, device baseline and release scope require approval  
**Depends on:** Master Blueprint, Visual & Rendering Architecture, Asset Handoff Standard, Technical Architecture, UX & Accessibility, domain specifications  
**Purpose:** Define how the product is designed, authored, built, tested and reviewed without prematurely authorizing implementation.

## 1. Production principles

- Blueprint and content approval precede implementation.
- Prototype before scaling; measure on physical Android devices.
- Build from a fresh pipeline; no GoPAL-AI implementation or asset pipeline reuse.
- Use lightweight, clearly labelled placeholders until designer assets are ready.
- Every placeholder has a stable semantic ID and replacement contract.
- Domain truth is independent of Unity scenes, prefabs, clips and filenames.
- Every feature has an owner, acceptance criteria, tests, accessibility review and recovery behaviour.
- A feature is not complete because a scene opens or code compiles; it must pass its stated tests.

## 2. Workstreams and ownership

Roles may be combined in a small team, but responsibilities must remain explicit.

| Workstream | Responsibilities | Required approvals |
|---|---|---|
| Product owner | Vision, scope, canon, priorities, acceptance and final approval | Product decisions |
| Product/experience design | Journeys, loops, world interaction, accessibility, progression | UX/product review |
| Technical architecture | Domain boundaries, Unity integration, persistence, build/release, performance | Architecture review |
| World/environment art | World bible, geography, environment kits, lighting, 2D/2.5D/3D tiers | Art direction |
| Character art/animation | Cassidy/resident models, rigs, expression, semantic actions | Character canon and rig review |
| Narrative/content | Stories, dialogue, clues, activities, localization source | Narrative and language review |
| Language pedagogy | Objectives, curriculum, feedback, assessment evidence | Qualified language/pedagogy review |
| Audio | Voice, dialogue, ambience, music, accessibility and rights | Audio review |
| QA/device validation | Functional, content, accessibility, performance, recovery | Release gate |
| Operations/privacy | Data handling, security, service operations, deletion, incident response | Privacy/security review |

No role or person is assumed to be hired. The product owner may approve external specialist review where needed.

## 3. Production pipeline

### 3.1 Concept and design
1. Define the experience purpose and learner benefit.
2. Identify world, character, learning, story and technical dependencies.
3. Approve a short design brief and acceptance criteria.
4. Record evidence, assumptions, open questions and content owner.
5. Confirm first-release scope before production volume is committed.

### 3.2 Greybox/proxy
1. Build layout and interaction with primitive geometry, simple illustrations and placeholder audio.
2. Validate scale, camera, navigation, touch, accessibility and pacing.
3. Use semantic IDs and manifests from the start.
4. Test state save/re-entry and missing-asset fallback.
5. Profile on physical Android devices before increasing fidelity.

### 3.3 Vertical slice
Create one complete experience from entry to exit: scene, character performance, interaction, audio, learning/story state, persistence, interruption, and return. A slice must be representative of the intended quality and complexity—not a disconnected graphics demo.

### 3.4 Production art and content
1. Freeze the semantic contract, not the visual asset forever.
2. Provide designer handoff package with reference, dimensions, pivots, rig/action requirements, material slots, LOD/platform budgets, naming and validation rules.
3. Receive source files and runtime exports with provenance/licence metadata.
4. Run automated validation and visual review.
5. Integrate behind stable semantic IDs.
6. Run replacement, performance, visual regression and device tests.
7. Preserve source files and versioned build outputs under agreed repository/LFS policy.

### 3.5 Release
Content is versioned and validated as a package. Each release requires compatibility checks, migration/rollback plan, privacy/security review, device matrix, localization and accessibility sign-off, and recovery test.

## 4. Asset quality and provenance

Every asset must record:
- Semantic ID, asset type, version and owner.
- Source file and runtime export.
- Creator/source and usage licence/permission.
- Scale, units, orientation, pivot, bounds and collision.
- Texture/material/shader requirements.
- Rig/skeleton and semantic animation compatibility.
- LODs, platform variants and memory/size budget.
- Dependencies, checksum and fallback.
- Review status and known limitations.

Do not commit paid or third-party assets without verifying the licence and intended distribution rights. Keep generated/proxy assets clearly labelled and never imply that they are final designer work.

## 5. Quality model

### Functional
- Correct entry, interaction, exit, pause, resume, and re-entry.
- Stable identifiers and durable state.
- No duplicate or partial consequential side effects.
- Offline and failure paths behave as specified.

### Visual
- Consistent art direction, silhouette, scale, composition, material and lighting.
- Correct 2D/2.5D/3D tier for the experience.
- No missing assets, obvious pop-in, camera clipping or unreadable interaction targets.
- Lower quality profiles preserve important content.

### Learning/content
- Language accuracy and valid alternatives reviewed.
- Objectives and assessment claims align.
- Narrative/cultural facts are sourced and reviewed.
- Localization and script coverage pass.

### Accessibility
- Touch target, text, contrast, captions/transcripts, audio controls, reduced motion and alternative input reviewed.
- Essential information is not conveyed by colour, sound, or motion alone.
- Device orientation and camera gestures tested with intended learners.

### Performance/reliability
- Frame pacing, CPU/GPU, memory, heat, battery, loading, package size, crash and save recovery meet agreed budgets.
- Test physical minimum and reference Android devices.
- Repeated travel/location transitions do not leak memory or degrade frame pacing.

### Privacy/security
- Learner scoping, permission, consent, retention, export, deletion, account switching and logs tested.
- Voice/audio and AI data flows have explicit purpose and controls.
- No raw private content in diagnostics/analytics by default.

## 6. Test layers

- Unit tests for domain rules, sequence logic, economy and state transitions.
- Contract tests for commands, events, content schemas and asset manifests.
- Integration tests for learning/story/world/travel/persistence workflows.
- Play-mode tests for scenes, interactions, camera and asset loading.
- Content validation for IDs, references, localization, licences and missing dependencies.
- Accessibility checks and human review.
- Physical-device performance and thermal tests.
- Recovery tests: kill process, background app, lose network, switch account, update content, and relaunch.
- Regression suite for representative locations and cinematic sequences.

## 7. Definition of done

A feature is done only when:
- Its design and domain owner are documented.
- Acceptance criteria pass.
- Tests cover success, failure, interruption and recovery.
- Accessibility and localization implications are reviewed.
- Performance is measured on the target device tier.
- Assets have provenance, licence, semantic IDs and fallback.
- User-visible claims match actual capability.
- Documentation and decision records are updated.
- Product owner accepts the result where approval is required.

## 8. Release gates

1. **Blueprint approval:** product, audience, scope, safety, universe and core loops approved.
2. **Architecture approval:** engine/runtime, persistence, security, content and asset contracts reviewed.
3. **Android proof:** representative hybrid rendering/interaction slice meets device budgets.
4. **First complete experience:** one end-to-end experience with character, world, learning/story, audio, save/recovery and accessible controls.
5. **Content readiness:** first-release world and curriculum portfolio reviewed.
6. **Beta readiness:** device matrix, privacy/security, localization, accessibility, support and telemetry controls approved.
7. **Release readiness:** critical defects closed, migration/rollback, store assets, support and incident response ready.

## 9. Operational and service readiness

Before connected features ship, define:
- Service ownership, uptime expectations and incident severity.
- AI/voice provider failures, fallback, rate/cost limits and safety boundaries.
- Content publishing, rollback and compatibility.
- Crash diagnostics and privacy-safe retention.
- Account support, export/deletion, security incident and data-breach procedures.
- Festival/live-content scheduling that does not punish different time zones or absences.
- Third-party licence and vendor review.

## 10. Open decisions

Audience/age policy, first-release scope, target device baseline, team capacity, content budget, backend/account model, offline promise, AI/voice scope, economy/monetization, privacy retention, support model, accessibility conformance target and release expectation all require product-owner or specialist review.

**Status:** Production and quality workflow documented. It is not a staffing commitment, delivery estimate, or authorization to begin implementation.
