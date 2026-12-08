# Living Conversations and Resident Social Life

**Status:** Blueprint specification for review; not implementation approval  
**Scope:** Emerald Valley and every future language world  
**Product principle:** Residents have lives and relationships of their own. The learner may enter those lives through natural, context-aware conversation without every encounter becoming a lesson.

## 1. Product intent

Emerald Valley must not feel like a collection of places that deliver one fixed interaction and then become exhausted. A café should remain socially alive on repeat visits. Residents may talk with one another, discuss local events, share opinions, ask questions, tell stories, disagree respectfully, make plans, and respond to what has happened in the world. The learner can observe, join, leave, or ask for language support.

This is a **Living Conversation System**, not an unrestricted chatbot and not a script library with cosmetic variations. AI may generate flexible dialogue, but the world bible, character canon, event state, language design, safety rules and durable facts constrain what can be said.

The same principles apply to cafés, markets, libraries, stations, harbours, homes, gardens, workshops, public squares and other appropriate places in every language world.

## 2. What makes a conversation feel alive

A conversation should be shaped by several grounded inputs:

- **Who is present:** resident identity, current location, relationships, availability, role and personal boundaries.
- **When it happens:** local world time, day, season, schedule, current activity and relevant recent events.
- **Why they are talking:** personal interests, shared plans, local news, a problem to solve, a story thread, a celebration or an ordinary social moment.
- **What they know:** authored world facts, their own experiences, information they were legitimately told, and memories with known provenance.
- **How they speak:** personality, voice, register, cultural context, language level, communication style and relationship context.
- **What the learner needs:** chosen target language, demonstrated capability, current curriculum position where relevant, accessibility and support preferences.
- **What has already happened:** recent conversation topics and durable memories that are appropriate to recall, without pretending to remember events that were never stored.

A repeat visit must not simply rotate through a list of canned lines. It should be able to produce a genuinely different, coherent interaction while preserving character consistency and world continuity.

## 3. Resident-to-resident social life

Residents must converse with each other even when the learner is not participating. Examples include:

- Café regulars discussing a new menu, a local musician or a community event.
- A shopkeeper and a delivery worker resolving a practical misunderstanding.
- Friends making plans for a festival or a trip.
- A librarian recommending a book to another resident.
- Harbour workers discussing weather, routes or a ship's arrival.
- Neighbours sharing news, helping one another or having a good-natured disagreement.

These interactions create a world the learner can discover rather than a stage that activates only when tapped.

Background social life must be simulated economically and responsibly. The system should use authored schedules, event rules, relationship state and lightweight simulation to decide *that* a conversation occurs. It should generate or retrieve dialogue only when useful for presentation, learner proximity, a story consequence or an explicitly requested replay. It must not continuously run expensive AI conversations for every resident off-screen.

Background events may be summarized into small, durable facts when they have a meaningful consequence. Do not persist every ambient line as a permanent memory.

## 4. Learner participation modes

The learner should have control over how deeply to participate:

1. **Observe:** listen to or read a resident-to-resident exchange without being forced to join.
2. **Join naturally:** enter an appropriate conversational opening and respond in the target language.
3. **Ask or explore:** ask a resident about a topic, object, place, custom or event within that resident's knowledge.
4. **Get language support:** request a translation, hint, slower phrasing, vocabulary explanation, pronunciation example or alternative wording.
5. **Practise deliberately:** choose a focused role-play or learning activity when they want a more structured challenge.
6. **Leave gracefully:** end the interaction without penalty, guilt or loss of progress.

The resident should react naturally to the learner's contribution. Do not force every interaction through a multiple-choice response. Support typed and, if later approved, spoken interaction. Voice is an optional modality, not a prerequisite for social participation.

## 5. Conversation freshness and continuity

Freshness should come from changing context, not arbitrary randomness. The conversation director can select from:

- New topics based on resident interests and current world events.
- Follow-up questions based on the current conversation.
- New perspectives from another resident.
- A changed location, activity, time, weather or social group.
- A developing story, community project or shared plan.
- A previous topic revisited after a meaningful interval.
- Learner-selected interests and optional conversation goals.

Use topic rotation, recency controls and repetition detection to avoid repetitive visits. Do not promise a completely unique conversation every hour: content quality, coherence, safety, offline availability and generation cost take priority over a timer-based novelty guarantee.

The system must not treat an hour as a mandatory reset. World time and schedules can create opportunities, but visits should remain worthwhile at different times and on different days.

Continuity is explicit:
- A resident may recall only facts actually stored or present in the current context.
- Memory records carry source, time, confidence, scope, sensitivity and retention rules.
- Uncertain recollections are phrased tentatively or not used.
- Learners can correct or ask about remembered information where appropriate.
- Private learner disclosures must not become public resident gossip.
- A resident's knowledge is not automatically shared with every other resident.
- The system must distinguish canon, resident knowledge, learner-provided facts, inferred context and generated suggestions.

## 6. AI conversation architecture

Use a provider-neutral service boundary. The product must not be designed around one model vendor or one prompt format.

A proposed request path:

1. **Presence and context director** identifies the location, participants, time, activity and interaction mode.
2. **Character and world context assembler** retrieves only the relevant canon, resident profile, relationships, current event facts and permitted memories.
3. **Conversation planner** chooses a grounded conversational purpose, tone, topic and learning opportunity.
4. **Dialogue generator** produces the next turn within structured constraints.
5. **Policy and grounding validator** checks safety, character consistency, factual grounding, language level, privacy and output format.
6. **Learning observer** extracts possible learning evidence separately from the dialogue generator; it does not award mastery merely because a response sounds fluent.
7. **Continuity recorder** writes only approved, meaningful events or memories through durable domain commands.
8. **Presentation director** delivers text, optional audio, expression, gesture and animation through semantic presentation contracts.

The model may suggest dialogue and candidate facts. It must not directly mutate authoritative world, economy, curriculum, identity, relationship, inventory or memory state. All durable changes go through validated domain services with authorization, idempotency and auditability.

## 7. Grounding and character integrity

Every resident needs an authored character contract:

- Stable identity, biography, personality and language profile.
- Interests, goals, responsibilities, routines and relationships.
- Places they can plausibly know and visit.
- Knowledge boundaries and sources.
- Speech style, register, cultural context and vocabulary range.
- Topics they can discuss, topics requiring care, and topics they should not claim expertise in.
- Personal boundaries and interaction preferences.
- Allowed emotional range and continuity constraints.

The AI must not invent major biography, family relationships, past events, world history, local geography, prices, opening hours, quest outcomes or learner memories. When facts are unavailable, the resident can say they do not know, ask someone, or suggest where the learner could find out.

Generated dialogue must not silently rewrite canon. Proposed new story facts or persistent character developments require authored rules or reviewable content updates.

## 8. Learning without turning life into a classroom

Conversation is a valuable learning surface, but the resident's primary purpose is not to deliver a lesson on every visit.

Learning opportunities may include:
- Comprehension through listening or reading.
- Natural vocabulary and phrase exposure.
- Pragmatics, turn-taking, politeness, register and conversational repair.
- Asking follow-up questions and expressing opinions.
- Contextual listening and response.
- Optional correction, hints and explanation.
- Retrieval of language previously encountered in the fixed curriculum.
- Optional role-play for a real-world situation.

The learner's fixed, authored curriculum remains the authoritative progression. AI conversations can reinforce, diagnose possible needs and create optional practice, but must not silently reorder curriculum, mark required lessons complete, or claim mastery from casual conversation.

Corrections should be proportionate and kind. Default conversation flow should prioritize meaning and confidence; the learner can request explicit correction or select a practice mode. Distinguish communicative success from grammatical accuracy and from durable mastery evidence.

The system must support the learner's target language and an appropriate proficiency band. It should avoid abruptly escalating complexity. Explain unfamiliar expressions when requested and support accessible alternatives.

## 9. Safety, age suitability and cultural quality

The product is intended for a broad age range. AI conversations require a safety design that is part of the product architecture, not a prompt-only promise.

Requirements:
- Age-appropriate content and interaction boundaries.
- No sexual content involving minors, grooming, romantic dependency or manipulative intimacy.
- No encouragement of self-harm, violence, illegal activity or dangerous real-world behaviour.
- No discriminatory stereotyping, harassment or demeaning treatment.
- No pressure, guilt, exclusivity, threats of abandonment or claims that a resident needs the learner to return.
- No solicitation of passwords, precise location, financial details or unnecessary personal information.
- Clear handling of distress, emergencies and requests outside a resident's role.
- Cultural and linguistic review by qualified speakers; avoid treating a language community as culturally uniform.
- Report, block, mute and exit controls appropriate to the experience.
- Moderation and safety evaluation across supported languages, not English-only checks.

Residents may disagree, tease lightly or express different opinions when authored as appropriate, but conflict must remain safe, respectful and consistent with the audience and character.

## 10. Privacy, memory and learner control

Conversation processing must follow the privacy and persistence specification:

- Scope all conversation records and personal memories to the correct learner identity.
- Collect the minimum context needed for the current turn.
- Make clear when AI is being used and whether audio is processed.
- Do not use private learner conversations to train external models unless a separate, explicit and valid consent path is designed.
- Define retention, export, correction and deletion for transcripts, audio, summaries and derived learning evidence.
- Do not store raw audio by default. If voice features are introduced, obtain clear consent and define processing, retention and deletion.
- Separate ephemeral context, session transcript, durable memory, learning evidence and analytics.
- Allow the learner to control whether optional personal facts can be remembered, subject to age-appropriate account controls.
- Never make private learner memories visible to other residents or learners without explicit authorization.

## 11. Reliability, cost and offline behaviour

AI is not guaranteed to be available, fast or inexpensive. The world must remain usable when generation fails.

- Use short, bounded context windows assembled from relevant facts rather than sending the entire world bible or full transcript.
- Cache approved authored content and safe generated conversation variants where appropriate.
- Reuse a resident's authored social schedule and lightweight event simulation while offline.
- Provide clearly authored fallback dialogue and activities; do not pretend fallback lines are live AI.
- Apply timeouts, retries, cancellation, rate limits, per-session budgets and provider failover where supported.
- Avoid duplicate turns or memory writes on retry using stable operation IDs and idempotency keys.
- Never block map navigation or core curriculum on an AI response.
- Show a graceful explanation when live conversation is temporarily unavailable.
- Track latency, failure rate, safety interventions, repetition, cost and learner-reported quality without collecting unnecessary private content.

Provider, model, hosting, budget, connectivity assumptions and whether inference is cloud-based or partly on-device remain open decisions.

## 12. Accessibility and presentation

Support text-first conversations with readable turn structure, speaker identity and clear controls. Later voice support must include captions/transcripts, replay controls, adjustable speed where feasible, mute, text alternatives and explicit microphone permission.

Animation, facial expression, gaze and gestures should reinforce dialogue rather than carry essential meaning alone. Reduced-motion settings, skip controls, interruption recovery and low-performance presentation fallbacks apply.

Learners must be able to use the system with screen readers and without precise camera gestures or speech input.

## 13. Authoring and content operations

AI does not remove the need for authored content. Each world needs:
- Resident profiles and character contracts.
- Place-specific social situations and conversation opportunities.
- Local event calendar and event-state definitions.
- Language and cultural reference material reviewed by qualified contributors.
- Approved vocabulary, register and proficiency guidance.
- Safety boundaries and escalation guidance.
- Test conversations covering ordinary, unusual, ambiguous and adversarial inputs.

Content authors should be able to revise resident canon, social schedules and approved facts without changing application code. All content is versioned, reviewed and traceable. Generated content should be observable in testing and reproducible enough to diagnose quality failures, without retaining more personal data than necessary.

## 14. Evaluation and acceptance criteria

Before release, demonstrate that:
- Returning to the same café at different times can produce meaningfully varied, coherent social opportunities.
- Residents can have plausible resident-to-resident exchanges without the learner being present.
- Background simulation is bounded and does not require continuous model generation.
- The learner can observe, join, request support, choose practice or leave.
- Dialogue respects resident identity, relationships, location, schedule and knowledge boundaries.
- The system admits uncertainty rather than inventing world facts or memories.
- Conversations do not automatically become lessons or disrupt the fixed curriculum.
- Language level and support are appropriate and adjustable.
- Unsafe or manipulative content is blocked or safely redirected across supported languages.
- AI outages, slow responses, retries and offline sessions do not corrupt progress or prevent core app use.
- Memory is accurate, scoped, correctable and deletable under the privacy policy.
- The experience remains useful with text only, reduced motion and accessibility settings.
- Repetition, latency, model cost and safety interventions can be measured without unnecessary surveillance.

## 15. Open decisions

- First release: text-only AI, limited voice, or voice deferred entirely.
- Which residents and locations receive dynamic conversation first.
- Supported language pairs, proficiency levels and cultural review process.
- Model/provider, hosting, budget and fallback strategy.
- Whether resident-to-resident dialogue is generated on demand, pre-generated in batches, or a hybrid.
- Conversation transcript retention and learner-controlled memory defaults.
- Age-tiered account and guardian controls.
- Exact quality thresholds and release evaluation dataset.

These decisions must be resolved in the blueprint and technical evidence phase. This specification does not authorize implementation.


## 16. Resident community as the source of conversation

The Living Conversation System must be grounded in the authored community bible, not generate an arbitrary cast. Resident-to-resident dialogue draws on stable resident identities, households, home/work locations, relationship links, schedules, current events and explicitly scoped knowledge. Social circles overlap naturally; residents have lives and boundaries beyond the learner. The conversation director must not treat a relationship link as permission to disclose private information. AI cannot invent family links, addresses, biography or shared history. See [Emerald Valley — Residents, Neighbourhoods and Community Bible](EMERALD_VALLEY_RESIDENTS_AND_COMMUNITY_BIBLE.md).

## 17. Place activity context

The [Emerald Valley — Place Activity and Interaction Blueprint](EMERALD_VALLEY_PLACE_ACTIVITY_AND_INTERACTION_BLUEPRINT.md) defines how conversations fit within the operational and social life of each candidate place. It establishes when residents may be busy, absent, on break or available; what the learner can observe or join; and how service facts, private information, resident knowledge and durable state remain grounded. Conversation generation must respect these place-specific boundaries.

## 18. Character presentation preferences and place assignment context

Conversation identity is keyed by stable resident ID, never by the learner's custom display name. If a learner renames a core resident, speaker labels and appropriate forms of address may use the learner's chosen label, while canonical biography, relationships, voice, knowledge and memory remain attached to the same resident ID. Arbitrary custom-name pronunciation must not be promised by voice playback. If the learner selects a core resident for an eligible place slot, conversation generation must use that resident's own profile, expertise, relationships, schedule and location permissions; it must not inherit the previous slot occupant's dialogue or memories. Fixed and story-critical assignments remain protected. Full rules are in the [Emerald Valley Character Design and Personality Bible](EMERALD_VALLEY_CHARACTER_DESIGN_AND_PERSONALITY_BIBLE.md).
