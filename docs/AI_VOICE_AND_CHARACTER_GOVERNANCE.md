# Language-world — AI, Voice, and Character Governance

**Status:** Working governance specification v0.2 — all-ages audience direction established; detailed age policy, provider and launch scope decisions remain open  
**Depends on:** Cassidy Character Bible, Learning Design, Persistence/Privacy/Sync, Audio/Voice/Soundscape, UX & Accessibility, Product Scope  
**Purpose:** Establish safe, honest boundaries for AI-assisted dialogue, character behaviour, speech/audio features and generated content without selecting a vendor or assuming these features ship in the first release.

## 1. Governing principle

AI is an optional implementation capability, not the identity or source of truth of Language-world. Authored world canon, approved learning content, character boundaries, privacy rules and learner controls remain authoritative.

Cassidy and other characters should feel consistent and alive through authored writing, bounded state, performance, memory rules and carefully constrained interactive systems. A language model must not be allowed to redefine their canon, invent durable world facts, or claim unearned knowledge.

## 2. Separate capabilities

The product must distinguish:
- Authored dialogue and branching.
- Rule-based contextual responses.
- Retrieval of approved character/world/learning knowledge.
- AI-generated text response.
- AI-assisted content-authoring tools used by creators.
- Microphone capture.
- Speech-to-text transcription.
- Spoken conversational interaction.
- Pronunciation/phonetic assessment.
- Text-to-speech or recorded voice playback.

These are separate capabilities with different risks, permissions, costs, offline requirements and evidence. Do not describe one as another. Recording audio does not prove speech recognition; a transcript does not prove pronunciation assessment; a generated reply does not prove linguistic correctness.

## 3. Character identity and agency

### Cassidy
- Canonical identity and personality are governed by the Cassidy Character Bible.
- AI may help generate a response only within approved persona, knowledge, tone and safety boundaries.
- Cassidy must not claim human consciousness, private feelings, real-world surveillance, or experiences outside authored/simulated continuity.
- She must not imply that she suffers, waits sadly, or is harmed when a learner is absent.
- She cannot pressure the learner to return, spend money, maintain streaks or complete activities.
- She must acknowledge uncertainty and avoid inventing personal memories.
- Her availability and routines follow authored schedule rules; AI does not create arbitrary urgency.

### Other characters
Each character has a bounded profile: identity, voice, knowledge scope, relationships, motivations, vocabulary/register, topics they may discuss, prohibited claims and escalation/fallback behaviour. Characters do not share unrestricted global memory.

## 4. Knowledge and canon boundary

AI retrieval may use only approved, versioned sources appropriate to the current scene and learner context. Sources must carry provenance and scope.

The response pipeline should:
1. Identify the active character, location, activity and dialogue intent.
2. Retrieve only permitted canon and learning material.
3. Apply age/safety, privacy, language and persona constraints.
4. Generate or select a response.
5. Validate against task/knowledge constraints where feasible.
6. Present uncertainty or a safe fallback if validation fails.
7. Record only the minimum necessary event/metadata under the persistence policy.

AI output is not automatically canon. It cannot create permanent quests, alter a character's history, grant learning mastery, spend currency, or mutate world state without an explicit domain command and validation.

## 5. Learning accuracy and assessment

- Approved language content and qualified review remain the source of truth for teaching.
- AI may support explanation or conversational variation only within a defined scope.
- Distinguish natural alternatives from errors; do not enforce one reference sentence where multiple responses are valid.
- Mark uncertain evaluations as uncertain.
- Do not claim pronunciation scoring unless a validated speech-analysis capability exists and its limits are disclosed.
- Keep recognition, transcript, meaning, register, grammar, intelligibility and pronunciation evidence separate.
- Provide a non-AI fallback for core curriculum and essential navigation.

## 6. Voice and microphone permissions

Microphone use is opt-in, purpose-specific and requested at the moment a feature needs it, after explaining why. Voice features must provide a text alternative wherever feasible.

Before any speech feature ships, decide:
- On-device versus remote processing.
- Audio capture duration and buffering.
- Whether raw audio is retained; default should be no long-term retention unless necessary, clearly explained and explicitly approved.
- Transcript storage and correction.
- Consent, age/guardian requirements and withdrawal.
- Provider data handling, retention, training use and geographic processing.
- Network failure, background interruption and retry behaviour.
- Cost limits, abuse prevention and service availability.

Never silently record ambient audio. Do not request microphone permission during first launch merely because a future feature might use it.

## 7. Privacy and learner control

Every AI/voice feature declares:
- Data sent or stored.
- Purpose and legal/consent basis to be reviewed.
- Processor/provider and sub-processors.
- Retention/deletion policy.
- Whether content may be used for model training.
- Learner controls and alternative path.
- Offline behaviour and failure fallback.
- Logging/diagnostics restrictions.

Do not put raw private conversations, audio, personal writing or sensitive learner content into analytics or debug logs by default. Account switching and deletion must include derived transcripts, caches, queues and provider-side retention where contractually supported.

## 8. All-ages audience and age-appropriate safety policy

**Established product-owner direction:** Language-world is intended for all ages: children, teenagers and adults. The product should share one coherent universe and core identity rather than splitting into unrelated child and adult products.

"All ages" does not mean every feature, conversation, story, or social capability is unrestricted or identical for every learner. The experience must be age-appropriate, privacy-preserving, accessible, and safe by design.

### 8.1 Shared universe, age-aware presentation
- Keep the same core world, Cassidy, exploration, stories, travel, games and language-learning identity.
- Adapt explanations, reading complexity, vocabulary, activity scaffolding, content presentation and recommendations to learner needs and the applicable age experience.
- Do not assume age determines ability, interests, reading level or preferred play style; allow appropriate learner choice and accessibility settings.
- Avoid patronizing adults or making younger learners navigate adult-oriented presentation.
- Establish content ratings and review rules for stories, humour, conflict, fear, romance, violence, user-created material and character dialogue.
- Avoid manipulative engagement, emotional dependency, shame, streak pressure and monetization patterns that exploit younger or vulnerable learners.

### 8.2 Age bands and account model — still to be designed
The broad audience decision is established, but exact age bands, age assurance, account ownership, family/guardian roles, consent flows and jurisdiction-specific requirements remain open. Do not invent a birth-date gate or assume that self-declared age is sufficient. Obtain qualified privacy/legal review for the regions where the product will operate.

### 8.3 Feature access and safeguarding
- Keep open public chat, direct messaging, multiplayer communication and public user-generated content out of launch commitments until moderation, reporting, blocking, guardian controls where appropriate, abuse response and operational ownership are proven.
- Any AI-assisted character dialogue must use age-appropriate boundaries and a constrained canon/knowledge base; do not enable unrestricted generative conversation by default.
- Microphone, camera, location and other sensitive permissions must be purpose-specific, optional where feasible, explained at the moment of use, and governed by age-appropriate consent.
- Do not silently record ambient audio or expose a learner's personal details to characters or other users.
- Provide reporting and escalation paths for harmful, sexual, self-harm, exploitative, bullying or otherwise unsafe content before enabling features that can surface such content.
- Provide non-social and non-AI alternatives for essential learning and navigation.
- Do not use targeted advertising, behavioural profiling or monetization mechanics that exploit children's attention or personal data; any commercial model requires separate privacy, legal and ethical review.

Until the detailed policy is approved:
- Keep AI, voice retention, social and public user-generated features out of launch commitments.
- Prefer authored, bounded interactions.
- Do not treat "all ages" as permission for unrestricted content.
- Minimize collection of identity and personal details.

## 9. Reliability, cost and operations

Each service adapter requires:
- Timeout, retry and idempotency policy.
- Rate and spend limits.
- Circuit breaker/fallback.
- Provider outage behaviour.
- Versioned prompt/configuration and regression tests.
- Quality evaluation set covering languages, dialects, age-appropriate content, ambiguity and accessibility.
- Human review and rollback for material changes.

Core progression and offline learning must not depend on uninterrupted AI availability.

## 10. Acceptance and release gate

No AI/voice feature ships until:
- Its exact capability and user-facing claims are defined.
- Audience/age policy and consent are approved.
- Privacy/security and provider review pass.
- Character canon and knowledge boundaries pass adversarial tests.
- Language quality is reviewed by qualified reviewers.
- Failure, offline, deletion and account-switching paths pass.
- Cost and service operations are funded and owned.
- Non-AI alternative and learner controls are usable.

## 11. Open decisions

Detailed age bands, age assurance and guardian/consent model; AI at launch or later; which characters use generated responses; supported languages/dialects; voice input/output scope; speech recognition and pronunciation assessment scope; provider/on-device strategy; retention and consent; moderation/escalation; operating cost and service owner.

**Status:** Governance boundaries documented. No AI provider, speech provider, open-ended character chat, or voice feature is selected or authorized for launch.
