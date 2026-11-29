# Home World and Language World Spatial Experience & Progression Blueprint

**Status:** Working design v0.1 — proposed system architecture; map canon, content portfolio, curriculum and economy require product-owner approval  
**Purpose:** Define how Emerald Valley is organized as a personal home, how learners build and place things, how language-world locations are authored, and how structured learning progresses through those locations.

## 1. One universe, two complementary progression systems

Language-world contains two connected but distinct spatial experiences:

- **Emerald Valley — home progression:** belonging, personal expression, everyday life, exploration, relationships, local stories, collections, building and travel preparation.
- **Language World — learning and discovery progression:** a deliberate language curriculum delivered through characters, stories, audio, puzzles, games, real-world contexts, fictional adventures and increasingly independent communication.

They share the same universe, account, character continuity, accessibility standards and visual language. They do not share one progression meter. A learner must never have to decorate a house to prove language ability, nor complete a language lesson to be allowed to enjoy a quiet home activity.

A learner may spend a session learning in the French World, return to Emerald Valley to build a garden, visit Cassidy, or simply explore. The system preserves the core learning position without turning every other activity into a detour or penalty.

## 2. Spatial authoring rules shared by all worlds

Every place must be designed as a meaningful place before it is treated as a content container.

### 2.1 Spatial hierarchy

Author spaces using a consistent hierarchy:

1. **World:** Emerald Valley or a destination language world.
2. **Region/district:** a coherent geographic and thematic area.
3. **Location:** a village, neighbourhood, forest, station, harbour, city quarter, mountain pass or fictional site.
4. **Placeable site:** a building footprint, garden, plaza, landmark, activity area or natural feature.
5. **Building/interior:** exterior, entrance, room graph and exit links.
6. **Experience zone:** the part of a place where a story, lesson, puzzle, game, conversation or discovery takes place.
7. **Interactable:** a person, object, sign, tool, plant, clue, vehicle, furnishing or environmental element.

Stable IDs and world coordinates must exist independently of the rendered asset. A designer can replace a placeholder house with final art without changing its plot ownership, location identity, learning links or saved state.

### 2.2 Three visual distances

- **Distant:** painted or illustrated 2D scenery, silhouettes, skyline, mountains, coastlines, far settlements and atmospheric layers.
- **Semi-distant:** 2.5D compositions with layered depth, selective 3D landmarks, parallax, lighting and limited motion.
- **Nearby/playable:** 3D when navigation, interaction, character staging or spatial understanding benefits from it. A complete activity may still use 2D or 2.5D if that is the better choice.

Do not make every location a 3D level. Use visual fidelity where it improves meaning, readability or interaction.

### 2.3 Place placement and map readability

A map should communicate geography, routes, neighbourhoods and landmarks—not look like a board covered in buttons. Activities are anchored to believable locations. Contextual actions appear when the learner approaches, focuses or selects a place. The next core learning experience can be suggested with a gentle route or character invitation, but must not be hidden in a huge map.

Each location record includes: world and district IDs; coordinates and footprint; terrain/elevation; entrances/exits; transport connections; presentation tier; camera profile; exterior/interior relationship; activity anchors; residents; objects; story links; learning objectives; ambient profile; accessibility alternatives; persistent state; upgrade/ownership rules; asset references; and review status.

## Part I — Emerald Valley: the personal home world

## 3. Emerald Valley's overall shape

**Proposed geography, not final canon:** design the valley as a coherent basin with a welcoming inhabited centre, a residential neighbourhood, a natural landscape, a community/commercial centre, and a travel edge. The map should reveal a larger surrounding world through ridgelines, rivers, forests, distant roads and silhouettes.

Suggested districts:

- **Home Meadow:** learner's arrival point, their personal home plot or starter dwelling, a small green, paths and a clear valley landmark.
- **Cassidy's Lane:** Cassidy's own house and garden, nearby residents, a small shared meeting place and quiet walking routes.
- **Village Square:** market, café, community noticeboard, public gathering area and selected civic facilities.
- **River and Gardens:** stream crossings, footpaths, community gardens, nature observation and low-pressure discovery.
- **Forest Edge and Emerald Rise:** forest trails, lookout points, wildlife, environmental stories and optional mysteries.
- **Station Quarter:** train station, travel information, departure plaza and future transport links.
- **Open Valley / Expansion Lands:** visible fields, wooded edges, hillsides and carefully planned future districts. Some spaces may be buildable; others remain protected scenery, ecological areas or future authored destinations.

These districts should connect through plausible roads, paths, bridges and terrain. Their relative position, river flow, elevation, route lengths and sightlines must be settled in a top-down geography pass before production art.

## 4. What belongs in Emerald Valley

The valley needs a balanced mixture of owned, shared, character-owned, natural and public spaces.

### 4.1 Learner's personal home

The learner should have a clearly defined personal place. It may begin as a small furnished home or a simple starter plot with a modest structure; exact starting configuration is open. It should have:
- An exterior visible from the valley map.
- An interior with a small number of usable spaces.
- A place to display selected memories, discoveries or creations.
- Storage/display rules for permitted decorative objects.
- A comfortable return point and a way to leave for the valley.
- Clear ownership and privacy boundaries.

The learner's home is not Cassidy's house. It must not be presented as a copy of her residence or a required upgrade ladder.

### 4.2 Cassidy's residence

Cassidy owns her own persistent home, with its own design, rooms, personal objects, garden, routines and story history. It is not purchasable, transferable or a reward that the learner can claim. Candidate rooms include foyer, living room, kitchen/dining area, library/study, garden and other rooms supported by her approved character canon. Access to private rooms is governed by the character experience design and invitation, not by player building mechanics.

### 4.3 Shared community places

Candidate public places include:
- Café or bakery: casual visits, food routines, conversations and optional role-play.
- Market: everyday transactions, item discovery, community activity and seasonal stalls.
- Library: reading, stories, reference material, maps, language resources and mysteries.
- Community hall or plaza: gatherings, events, performances and announcements.
- Garden/nursery: plants, growing, ecology, decoration and community projects.
- Station: travel planning, tickets/boarding sequence and world discovery.
- Workshop: repair, making and approved creative interactions, if the valley's story supports it.

A building must earn its place through a distinct purpose. Avoid creating many buildings that all open the same generic activity menu.

### 4.4 Nature and quiet spaces

Not every place needs a building or reward. Include paths, benches, viewpoints, water, trees, wildlife, seasonal changes, gardens and scenic spaces where the learner can simply spend time. Natural spaces should support exploration and environmental storytelling without forcing a quest into every corner.

## 5. Empty spaces and user placement

Empty plots are a major part of Emerald Valley's identity. They should be intentionally planned into the geography rather than randomly appearing as vacant rectangles.

### 5.1 Plot categories

Use explicit plot classes:

- **Personal residential plots:** houses and home extensions owned by the learner.
- **Personal garden plots:** gardens, trees, outdoor furniture, small decorative structures and nature features.
- **Small utility plots:** optional personal workshop, studio or hobby space where approved.
- **Community project sites:** shared places that can be improved through collective or authored milestones; not privately owned.
- **Public development sites:** selected shared buildings whose upgrades are part of the valley's authored development.
- **Protected natural areas:** never buildable; preserve rivers, forests, habitats, viewpoints and ecological corridors.
- **Reserved future sites:** visibly planned for later authored content; do not imply that they are currently purchasable.
- **Decorative scenery parcels:** visual background only, not interactive construction land.

The first release should include a small, understandable number of personal plots and at least one visible shared improvement opportunity rather than a giant empty map.

### 5.2 Placement rules

A placement system should let the learner:
1. Select an available plot or a valid placement area.
2. Browse eligible structures/items.
3. Preview the object at true scale with a clear footprint.
4. Rotate or choose variants only when useful and accessible.
5. See the cost, placement restrictions and any consequence before confirming.
6. Confirm or cancel without losing currency.
7. Watch a short construction/arrival animation, with reduced-motion and skip options.
8. Enter or interact with the completed object where relevant.

The system validates collisions, terrain, paths, door access, emergency/accessibility clearance, sightlines, neighbouring plots, camera framing and future expansion constraints. It must never allow a building to block a required route or make a location inaccessible.

Provide alternatives to precise drag gestures: select plot, choose item, use simple placement controls, and confirm. Include undo or a clear relocation flow. Rules for selling, moving, removing and refunds are open economy decisions.

### 5.3 What learners can add

Candidate categories, not a promise that all ship at launch:

- Houses and approved home extensions.
- Garden beds, trees, flowers, shrubs, planters and paths.
- Fences, gates, lamps, benches and outdoor decorations.
- Furniture, rugs, shelves, tables, chairs and room decorations.
- Personal hobby spaces such as a reading nook, art corner or small studio.
- Display stands for earned discoveries, postcards, photos/illustrations or collections.
- Seasonal decorations and event keepsakes.
- Cosmetic building styles, colour/material variants and exterior details.
- Small functional items that create a real interaction, such as a reading chair or garden tool.

Do not let purchasable items create a pay-to-learn advantage. Decoration should primarily express identity and enrich the home. Functional objects may unlock optional activities, but not core language curriculum access.

### 5.4 Placement hierarchy and visual organization

Each plot has a fixed anchor, footprint, orientation rules and category restrictions. Large buildings occupy dedicated lots; small objects use sockets or zones around a building; furniture uses interior placement zones; garden items use terrain-aware cells or authored anchors. The learner does not freely place every object anywhere in the valley.

Use a hybrid model:
- **Fixed geography:** roads, river, bridges, major terrain, protected areas, public routes and important landmarks.
- **Authored plots:** locations where ownership and construction are supported.
- **Socket placement:** predefined positions for small decorations and functional items.
- **Interior zones:** room-specific furniture placement.
- **Free decoration within bounds:** only where collision, accessibility and visual quality remain controlled.

This preserves a coherent town layout while still giving learners meaningful creative control.

## 6. Building and upgrade progression

Building progress should be visual, understandable and non-punitive.

A possible structure:
- **Place/build:** establish a new home or structure on an approved plot.
- **Improve:** add a visible exterior/interior change, a new room, garden feature or useful facility.
- **Personalize:** select styles, decorations and layout variants.
- **Restore/expand:** complete an authored improvement project that changes the location's appearance and available optional activities.

A level number alone is not enough. Each upgrade should show what physically changes and what new optional experience it enables. A café upgrade might add seating and a new menu scene; a library improvement might open a reading corner or local archive; a garden project might add planting beds and a seasonal observation activity. Do not promise an upgrade that only increases a hidden stat.

### 6.1 Points and healthy economy

The current direction is to award home-development points for meaningful learning and participation. The economy remains unapproved. Before costs or balances are set, define:
- Which actions earn points and why.
- Whether the reward is fixed, capped or quality-weighted.
- Daily/weekly caps only if needed to prevent repetitive farming, never as pressure.
- How missed days and long absences are treated.
- Whether points can be earned through varied activities, not only formal lessons.
- How to prevent duplicate/replayed actions from being exploited.
- How to keep children safe from manipulative purchasing pressure.
- Whether there are any paid items at all; no monetization is implied by this blueprint.

Points are not a measure of intelligence, mastery, effort-worth or personal value. They must not gate the core curriculum, essential accessibility features, Cassidy's friendship, or basic world access. Never make learners lose buildings or progress because they stop using the app.

### 6.2 Keep separate records

Persist independently:
- Plot ownership and placement state.
- Building identity, visual variant and upgrade state.
- Point balance and immutable transaction history.
- Optional activity unlocks.
- Shared community project state.
- Curriculum progress and capability evidence.
- Story and character continuity.

A reward transaction must be idempotent and recoverable. A failed save must not charge points without placing the item or updating the building.

## 7. Emerald Valley activities and return loops

The valley should offer several kinds of visit:
- Visit Cassidy or a resident for a relaxed conversation.
- Walk to the market, café, library or garden.
- Follow an optional local story, rumour or mystery.
- Observe weather, wildlife, plants and changing scenery.
- Play a local mini-game or solve a puzzle.
- Decorate or improve a personal plot.
- Contribute to a shared community project.
- Review a postcard, journal entry or discovery.
- Prepare for travel or return from a destination world.
- Do nothing goal-oriented and simply enjoy the atmosphere.

A healthy return loop is: **arrive → notice what has meaningfully changed → choose a personal activity → optionally discover an invitation → leave whenever desired**. No missed-task backlog, expiring home rewards or resident guilt.

## Part II — Language Worlds: spatial learning experience

## 8. A language world is a geography, not a lesson map

Each language world contains a coherent geography made from researched real locations and original fictional places. Real locations ground the world in actual places, language use and cultural context. Fictional places create room for original characters, adventures, mysteries and imaginative routes. The two must be distinguishable in world canon and content metadata.

For the French World, the scope is wider than France: selected places and communities across the Francophone world, including relevant areas in France, Canada, Belgium, Switzerland, Africa, the Caribbean and elsewhere. This is not a claim that every person in those places speaks French. Each selected location needs local research, language-use context and qualified cultural review. Fictional places should connect plausibly to the world geography without pretending to be real.

### 8.1 Regions and routes

A language world should be divided into regions with a distinct identity. Each region contains several locations connected by believable paths, roads, rail, water or air routes. A region may include:
- A settlement or neighbourhood.
- A natural landscape or landmark.
- A transport node.
- A story location.
- A learning/activity venue.
- A fictional destination or mystery site.

Avoid a straight line of identical lesson nodes. The learner should see a place with branching side locations, landmarks and authored routes. The core curriculum path is still clear through story invitations, route markers, chapter journals or character guidance.

### 8.2 Place types and learning roles

Different places should support different kinds of communication:

| Place type | Natural language purpose | Possible experience |
|---|---|---|
| Home/neighbourhood | Greetings, routines, descriptions, relationships | Meet a character, understand a daily situation |
| Café/bakery/market | Requests, quantities, preferences, politeness | Order, listen to choices, solve a small misunderstanding |
| Station/transport hub | Directions, times, announcements, plans | Interpret an announcement and plan a route |
| School/workshop/studio | Instructions, tools, collaboration | Follow steps, describe objects, solve a task |
| Library/archive | Reading, research, questions, narratives | Discover a story, interpret a note or clue |
| Park/garden/nature | Observation, comparison, location, description | Identify clues, describe changes, follow directions |
| Community event | Introductions, opinions, invitations, social language | Participate in a festival or gathering |
| Fictional mystery site | Hypotheses, evidence, sequencing, explanation | Investigate a message or solve a language-rich puzzle |

A location may host several experiences over time, but each must have a clear narrative and learning purpose. Do not make every building a classroom or attach a quiz to every door.

## 9. How learning content is placed in the world

Learning is anchored to characters, places, objects and situations. It is not represented only by floating numbered circles.

Use five complementary placement patterns:

1. **Character anchors:** a resident or visiting character introduces a new communicative situation and invites the learner into a story.
2. **Story anchors:** a scene, chapter or narrative event appears at a place where it makes sense. Story beats can move across multiple locations.
3. **Activity anchors:** audio, quiz, puzzle and game experiences are attached to a believable venue or object (for example, a station announcement board, a library recording corner, a market sorting game).
4. **Environmental anchors:** signs, menus, letters, maps, objects and clues provide language in context. They must remain readable and accessible, with optional support.
5. **Transfer anchors:** after guided learning, a character or resident uses the same capability in a fresh context with different wording, pacing or social intent.

Each learning anchor is metadata-linked to the curriculum sequence and learning objectives. Its visual placement is not the source of truth for completion; durable curriculum state is. If a map is redesigned, the learner's learning progress does not reset.

### 9.1 Visual presentation of the core path

The world map should show:
- The current chapter/region and a clear next invitation.
- Previously visited locations and meaningful story changes.
- Optional side experiences, visually distinct from required curriculum.
- Locked areas only where there is a real narrative, safety, content or prerequisite reason.
- A journal/map index for finding named places without exhaustive searching.

The core path can be highlighted subtly through a route ribbon, map annotation, character invitation or journal entry. Avoid giant glowing arrows, excessive icons, or a linear row of identical lesson bubbles.

### 9.2 Optional exploration and side activities

Side activities can deepen vocabulary, culture, listening, reading or enjoyment. They should be clearly labelled as optional and should not silently alter the core sequence. Some optional experiences may recommend a proficiency level or provide scaffolding. Learners can revisit completed activities without farming unlimited points.

## 10. The learning journey: fixed order, varied experiences

The curriculum uses an authored sequence with flexible pacing. A representative learning arc:

1. **Meet:** enter a new situation and meet a character with a genuine reason to communicate.
2. **Understand:** notice the scene, objects, intentions and useful expressions; receive a concise explanation when needed.
3. **Story:** experience one or more short story scenes that reuse the language naturally.
4. **Listen:** hear varied speakers, announcements or conversations; replay and use transcripts/support as configured.
5. **Practice:** complete short recognition, recall or construction tasks with meaningful feedback.
6. **Investigate:** use words, signs, messages or spoken clues to solve a puzzle.
7. **Play:** reinforce the target skill through a different game mechanic.
8. **Use it:** apply the language with a resident or character in a less scripted context.
9. **Reflect and revisit:** see what is becoming easier, what needs another encounter, and what the next chapter invites.

The sequence is not a mandatory nine-screen checklist. Authors may combine or omit beats when the learning objective calls for it. The learner should experience a changing rhythm rather than a repeated template.

A larger chapter can contain several cycles. For example, one chapter may begin with a new character in a town, continue through a story in the library, use an audio scene at the station, then place a puzzle in the market and a transfer conversation in a neighbourhood. The next chapter should change the context, cast, emotional tone and activity mix.

## 11. Curriculum progression and gates

Progression should be based on demonstrated capability and authored prerequisites, not points, streaks or total time spent.

Track separately:
- **Sequence position:** the current authored step/chapter.
- **Experience state:** not started, in progress, completed, revisitable or interrupted.
- **Capability evidence:** what the learner understood or produced, under what support and context.
- **Review needs:** useful future retrieval and re-encounter opportunities.
- **Narrative state:** story scenes, choices, clues and character knowledge.
- **World discovery:** places visited, regions revealed and travel routes experienced.
- **Home rewards:** eligible points and home-development unlocks.

A learner should be able to retry, pause, leave and return. Hints and support should not create shame. If the learner struggles, offer another explanation, a simpler example, a slower audio version, vocabulary support or a related practice activity. Avoid blocking the entire world because one answer was wrong.

### 11.1 Unlock principles

- Core curriculum steps unlock through the authored sequence and prerequisite policy.
- A prerequisite should exist because the next task genuinely depends on it, not to manufacture engagement.
- Optional side places may unlock through exploration, story discovery or chapter progress.
- New regions may be introduced by story and travel, but avoid making long waits or grinding the only route.
- Travel availability should be explained in-world and should not depend on buying home decorations.
- Review and replay remain available without reversing chapter progress.
- A missed optional activity never becomes a hidden debt.

### 11.2 What counts as completion

Completion should mean the learner reached the authored exit state and produced the intended evidence where appropriate. It does not necessarily mean perfect accuracy. Some experiences assess comprehension; others are narrative, exploratory or creative. Their completion records must say what actually happened.

Do not claim speaking mastery if the learner only listened to audio. Do not claim pronunciation accuracy without a validated method. Do not equate a multiple-choice correct answer with broad real-world fluency.

## 12. Review, mastery and long-term progress

Revisit important language naturally in later places and stories. A phrase learned in a café may appear later in a train conversation with different speakers and a new intention. Review should feel like recognition and increasing independence, not endless repetition of the same flashcard.

A capability view may show plain-language statements such as:
- I can recognize common greetings.
- I can understand a simple request when spoken slowly.
- I can ask for an item using a supported phrase.
- I can follow a short written direction.

These statements must be tied to actual evidence and qualified curriculum review. Use confidence/uncertainty appropriately. A learner may be strong in listening and still developing in writing; do not collapse all abilities into one misleading level.

Use a standards framework such as CEFR only if selected and properly mapped by qualified curriculum specialists. Do not assign official-looking levels from a few game scores.

## 13. Relationship between learning and Emerald Valley

The two worlds should exchange meaningful, bounded consequences:
- Learning and participation may award approved home-development points.
- A completed destination story may create a postcard, souvenir, map note or memory in the learner's home.
- The learner may bring back a decorative item or discovery when the narrative and ownership rules allow it.
- Cassidy can notice the learner's journey and ask about it, without claiming unverified knowledge.
- Home improvements can create new optional activities or comfortable spaces, but never unlock required curriculum.
- A learner may use everyday home interactions for low-pressure practice, but home life is not a substitute for a structured target-language curriculum.

The learner should feel that the universe remembers meaningful journeys, while the learning record remains accurate and private.

## 14. Content and map authoring pipeline

For every world region, define:
1. Geography and route map, including real/fictional classification.
2. Cultural and language-use research with sources and reviewer ownership.
3. Region identity: climate, architecture, ecology, sound, transport and everyday life.
4. Location list and spatial hierarchy.
5. Resident/character cast and their knowledge boundaries.
6. Learning objectives and curriculum sequence links.
7. Story arcs and activity portfolio.
8. Environmental anchors and interactable objects.
9. Access, progression, optional branches and re-entry rules.
10. Asset tier, animation requirements, audio and performance budget.
11. Accessibility alternatives and age-appropriate review.
12. QA evidence, content version and release status.

Real-world locations require fact checking and cultural review. Fictional places require canon review and clear fictional classification. Language examples require qualified language review, including regional variety, register and valid alternatives.

## 15. First coherent release recommendation

A first release should demonstrate a complete loop, not attempt to build an enormous empty universe.

**Proposed slice:**
- Emerald Valley: one coherent central district, Cassidy's house exterior and a selected interior route, learner's starter home/plot, a few public places, nature path, station, a small number of intentional build plots, and one shared improvement.
- French World: one carefully researched region or connected micro-region with a small set of real-world locations plus at least one original fictional location, a believable route network, a small recurring cast, and several complete varied learning cycles.
- Learning: enough connected content to demonstrate meet → story → listen → practice → puzzle/game → transfer → review, with optional side experiences.
- Home connection: return journey, a souvenir or memory, points if the economy is approved, and one visible home change.
- Quality: reliable save/resume, accessibility, localization, age-aware safeguards, physical Android performance and replacement-ready placeholder art.

The exact region, locations, content count, home plot count and curriculum volume remain open. Do not select them without research and product-owner review.

## 16. Open decisions and approval gates

- Final Emerald Valley map topology, scale, district names and landmarks.
- Learner starter home and personal plot configuration.
- Exact number and types of plots, building catalogue, placement and relocation rules.
- Home-development point earning, costs, caps and whether any monetization exists.
- First-release shared building/community project and visible upgrade.
- First French World region(s), real locations and fictional geography.
- French variety/varieties, proficiency range, learning outcomes and curriculum framework.
- Number and cadence of learning cycles and optional activities.
- How the map visually distinguishes core curriculum, optional experiences and story-only places.
- Offline/save behaviour and content download requirements.
- Age bands, privacy, accessibility, cultural review and operational safeguards.
- Device orientation, camera, touch and performance budgets.

**Implementation remains blocked until the complete blueprint and prototype scope receive explicit product-owner approval.**

## 17. Physical, walkable and fully explorable world requirement

**Established product-owner clarification:** Nearby explorable environments must feel physically present. The learner controls a character who can walk through streets, approach full buildings, enter them, explore their interiors and interact with physical objects. Buildings must not be transparent shells, flat façades, menu triggers or scenery that the learner can walk through.

### 17.1 Physical building standard

A building intended to be entered must be authored as a complete spatial structure:
- Exterior walls, façade, roof, foundation, doors, windows, steps, balconies and other designed architectural elements.
- A real entrance and a connected interior layout.
- Physically solid walls, floors, ceilings, stairs, doors and architectural boundaries.
- Rooms and corridors with believable dimensions, navigation clearance and collision.
- Interior furnishings and props with appropriate physical presence and interaction.
- Exterior and interior identity/state continuity: the learner enters the same building they approached, not an unrelated menu or visibly disconnected backdrop.

Do not use see-through walls or transparent buildings to reveal interiors from outside. The exterior should read as a complete building. When the learner enters, the camera and rendering should transition to a properly lit interior with solid walls and objects. Interior camera framing, room streaming and selective ceiling/roof occlusion may be used to keep the view readable, but must not turn walls into transparent x-ray surfaces. If a roof section must be hidden for an indoor camera, treat this as an explicit camera/visibility rule while retaining the physical roof and collision, not as a transparent building effect.

Not every distant building needs a complete explorable interior. Distant scenery may be illustrated 2D or 2.5D. A location presented as physically enterable, however, must meet the complete-building standard and must not mislead the learner with a fake door.

### 17.2 Collision and object interaction

The environment runtime must distinguish:
- **Solid world geometry:** terrain, building shells, walls, floors, ceilings, fences, rocks, trees, furniture and other objects that block movement where physically appropriate.
- **Dynamic physical objects:** selected movable objects with bounded physics, such as a ball, lightweight prop or movable chair.
- **Interactable objects:** objects with a defined action such as open, close, sit, read, pick up, inspect, use, place, operate or activate.
- **Decorative/static objects:** objects that may not have a special action but still have appropriate collision and cannot be walked through when they occupy physical space.
- **Nonphysical effects:** particles, light, weather, distant scenery and explicitly intangible elements.

Every object needs an authored collision decision. Do not attach expensive dynamic physics to every leaf, flower or decorative detail; use appropriate static collision, simplified collision volumes or non-colliding visual detail. But do not let a visible solid wall, table, tree trunk, fence or building façade behave like empty air.

Interaction must be deliberate and readable. Proximity, contextual prompts, touch/focus and animation communicate what can be used. The learner should not accidentally open every object by brushing past it.

### 17.3 Doors, rooms and transitions

Doors should be physical objects with appropriate states and animations: closed, opening, open, closing and locked where the story requires it. Doorways must connect to valid walkable space. The learner should be able to approach, open and pass through a door when permitted.

Interior transitions should preserve position and orientation where appropriate, restore the correct door state, and avoid loading flashes or camera jumps where the device budget allows. Interior and exterior may be streamed as separate technical scene chunks, but they must behave as one coherent building to the learner. Re-entry, interruption and save/resume must restore consistent state.

### 17.4 Character movement and camera

The default exploration view is proposed as third-person follow with user-controlled camera orbit. Camera profiles should also support close interaction framing, indoor navigation, cinematic sequences and the two-axis valley overview. First-person view may be evaluated later but is not a launch commitment.

Character locomotion should support natural walking/running, turning, stopping, slopes, stairs, doorways, sitting and contextual interaction where authored. Camera collision and occlusion must prevent clipping through walls and furniture. Indoor camera bounds should maintain spatial readability without making rooms feel artificially tiny.

### 17.5 Physicality without making everything a physics simulation

"Physical world" means coherent spatial presence, collision and authored interaction—not every visual element needs a dynamic rigidbody or can be picked up. Use static colliders for architecture and stable props, simplified collision for complex meshes, and dynamic physics only for objects whose movement matters. Performance, accessibility and predictable control take priority over simulation for its own sake.

### 17.6 Acceptance criteria for an explorable location

A location is not accepted as fully explorable until a test learner can:
1. Approach it from a connected outdoor route.
2. Walk around its exterior without passing through solid architecture or props.
3. Inspect its façades and entrances from multiple camera angles.
4. Open an intended door and physically cross the threshold.
5. Navigate the interior rooms and corridors without walking through walls, floors, furniture or ceilings.
6. Interact with the authored objects using clear, reliable actions.
7. Return outside and continue along the connected world route.
8. Pause, leave and re-enter without losing the correct world/building state.
9. Complete the same route on the supported Android performance tier.
10. Use supported accessibility alternatives for movement, camera and interaction.

This requirement applies to Emerald Valley and every destination language world.
