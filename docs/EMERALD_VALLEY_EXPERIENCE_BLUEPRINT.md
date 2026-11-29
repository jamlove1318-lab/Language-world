# Emerald Valley — Home-World Experience Blueprint

**Status:** Working design v0.1 — geography and content portfolio require product-owner review  
**Depends on:** Master Blueprint, World & Universe Bible, UX & Accessibility, World Objects and Spaces, World Simulation, Travel Experience, Product Scope  
**Purpose:** Turn Emerald Valley from a high-level concept into a coherent home-world experience that can be authored, navigated, explored and expanded.

## 1. Role in the universe

Emerald Valley is home, not the curriculum destination and not the entire product. It is the learner's familiar place to return to, meet Cassidy and residents, explore, relax, discover stories, enjoy local activities, customize spaces, and prepare for travel to other language worlds.

The learner must never be required to finish or upgrade the valley before accessing the actual language-learning journey. The valley can support everyday language practice, but it does not gate the universe.

## 2. Design principles

- A place first: geography and landmarks should make sense before menus are considered.
- Readable scale: the map suggests a larger world, while the active playable area is loaded in deliberate regions.
- A home with life: residents, animals, weather, light, sound, and small events create atmosphere without demanding attention.
- Multiple reasons to visit: conversation, exploration, story, games, creativity, nature, building, and travel preparation.
- Open-ended expansion: empty plots are intentional opportunities, not unfinished holes.
- Calm progression: upgrades visibly change places but never require grinding or punish absence.
- Distinct spatial tiers: distant scenery may be 2D, semi-distant areas 2.5D, and selected nearby spaces fully explorable 3D.
- Cassidy is central but not omnipresent; the valley and its residents have independent identity.

## 3. Geography framework

The following is a proposed authoring framework, not final canon or a locked map. The world bible should eventually approve a map with scale, topology, route continuity, sightlines, water flow, elevation, district boundaries, and future expansion areas.

### 3.1 Home district
The welcoming first-return area. It contains the learner's home or personal arrival point, a legible route to Cassidy's home, a small public square, a few nearby homes, and a clear landmark visible from the starting view.

### 3.2 Cassidy's neighbourhood
A warm, walkable residential area with Cassidy's house, garden, neighbouring homes, paths, and small environmental interactions. Cassidy's home is a persistent place with exterior, entrance, interior room graph, and re-entry state.

### 3.3 Village centre
Candidate public buildings include a café, market, library, community space, and noticeboard. Each must have a distinct functional reason, cast/owner, interaction set, activity portfolio, sound identity, and possible upgrade path. These are candidate locations until the first-release portfolio is approved.

### 3.4 Nature and discovery region
Candidate forest paths, stream, meadow, garden, hill, and Mount Emerald viewpoints. The region supports observation, wildlife/ecology, environmental storytelling, quiet exploration, and optional puzzles. Not every natural space needs a quest or reward.

### 3.5 Travel district
A station is the first major gateway to another world. A future harbour or airport may support boats or aircraft where geography and route design justify them. Transport modes are not decorative unlock icons: they need believable departure/arrival places and a complete journey lifecycle.

### 3.6 Expansion edge
Visible but not necessarily immediately accessible land, future plots, construction spaces, and distant landmarks. Use 2D/2.5D silhouettes where appropriate. Avoid fake doors or misleading promises; communicate whether a place is under construction, future content, or simply distant scenery.

## 4. Map and navigation model

The Emerald Valley map is a two-axis spatial map that pans horizontally and vertically. It is not the same as an individual location scene, which uses a landscape-oriented composition and may scroll horizontally.

Map requirements:
- Stable landmarks, district labels when needed, paths/roads, and clear player location.
- Touch drag/pan with inertia that can be reduced or disabled.
- Zoom bounds and sensible focus framing.
- Clear affordances for explorable locations, current activity, travel nodes, and build plots.
- Do not overload the map with icons; reveal contextual actions on focus/selection.
- Preserve map position and zoom when returning from a location.
- Provide accessible non-gesture navigation to named places.
- Avoid making the learner search a huge map for the next core learning experience; provide a contextual, optional route to it.

Individual location navigation:
- Landscape-oriented scene composition.
- Horizontal exploration where the scene extends beyond the viewport.
- Consistent camera bounds, interaction focus, entry/exit points and return position.
- Full 3D movement only where it adds meaningful value; a 2D/2.5D scene can be a complete experience.

## 5. Locations and content contracts

Every location must define:
- Semantic place ID, district, world coordinates and map footprint.
- Presentation tier and camera profile.
- Exterior/interior relationship and room graph.
- Entry/exit points and travel links.
- Interactable objects and resident/character anchors.
- Activities and learning opportunities (if any).
- Story, mystery, discovery and replay content.
- Ambient simulation, weather response, day/night behaviour and audio profile.
- Accessibility and reduced-motion options.
- Persistent state, upgrade graph, and asset bundle.
- Content owner, review status and quality acceptance criteria.

A building is not approved merely because it has an exterior model. It needs a purpose, believable access, an interior decision (or a reason not to enter), interactions, audio, accessibility and a maintenance/content plan.

## 6. Cassidy's house as the first detailed place

Cassidy's home should feel like her home rather than a generic player hub. The character bible owns Cassidy canon; this document owns how her house functions spatially.

Candidate room graph:
- Entry/foyer: arrival, coat/shoes/keys or other character-appropriate details, greeting and orientation.
- Living room: relaxed conversation, visitors, personal objects and story callbacks.
- Kitchen/dining: everyday routines, food, preparation and contextual language.
- Library/study: books, maps, letters, research, world history and story clues.
- Bedroom/private room: visible as part of her home only if the approved character/privacy design supports it; do not turn private space into unrestricted interaction content.
- Garden/outdoor area: plants, weather, seasonal changes and quiet activities.
- Optional later rooms: studio, workshop, archive, guest room or other spaces only when justified by canon and experience design.

Not every room must be available on first visit. Use authored access and character invitation rather than arbitrary locks. Cassidy's personal belongings, room states and narrative clues require clear privacy/canon boundaries.

## 7. Everyday life and activity portfolio

The valley must have worthwhile activities independent of formal lessons. Candidate families:
- Casual conversations and visits with Cassidy/residents.
- Market and café role-play or everyday transactions.
- Library reading, story discovery, research and puzzles.
- Garden care, nature observation and small environmental discoveries.
- Local mysteries, letters, notices, rumours and clue trails.
- Mini-games and seasonal/community activities.
- Personal building, decorating and location upgrades.
- Music, soundscape, scenic observation and quiet presence.
- Station preparation, travel planning and destination discovery.
- Creative archive activities such as postcards, journals or collections, if approved.

These are a portfolio to curate, not a promise that every item ships at launch. Each activity must identify whether it teaches, practises, entertains, advances a story, supports creativity, or simply enriches the world. Avoid attaching a quiz to every interaction.

## 8. Empty plots, building and upgrades

Empty plots are deliberate spatial content. Each plot needs a stable ID, footprint, allowed building categories, placement rules, accessibility/path clearance, visual state and future compatibility. The build system must support:
- Preview and placement before confirmation.
- Rotation/variant selection only where useful.
- Clear cost and consequence before spending points.
- Cancel/undo or confirmation safeguards.
- Visible construction/upgrade staging.
- Durable save and recovery.
- Relocation/removal policy, including whether refunds exist.
- Accessibility alternatives to precise drag/rotate gestures.

Points are earned from meaningful participation; they must not be awarded for meaningless repetition or required to access core language learning. Building upgrades should create visible changes and meaningful new options, not only numerical levels. Do not finalize currency names, prices, upgrade trees, timers, or monetization until the product owner approves the economy policy.

## 9. World life and simulation

Use bounded simulation tiers:
- Active location: detailed nearby characters, object interactions, animation and local ambience.
- Nearby district: coarse resident schedules and local event outcomes.
- Distant valley: authored state transitions and summary updates.
- Offline/hibernating: bounded deterministic or reproducible advancement only where useful.

Time, weather, seasons, resident schedules, ecology and festivals must never punish absence. Do not simulate every resident or environmental object continuously. Presentation time, simulation time, learner-local time and durable timestamps remain distinct as defined by World Simulation Specification.

## 10. First visit and return journey

The first-open cinematic introduces Cassidy and Emerald Valley, then moves into a short playable orientation:
1. Cassidy welcomes the learner and introduces herself.
2. The learner gets a clear view of the valley and understands it is home.
3. Cassidy shows a small number of meaningful nearby places, not a complete feature catalogue.
4. The learner visits one approachable place or interaction.
5. Cassidy explains that there are other language worlds and that travel is possible.
6. The station or travel gateway is revealed as a future journey point without forcing immediate departure.
7. The learner receives control and can continue exploring or follow the core learning path.

The exact script, timing, dialogue, camera and first activity belong in the Cinematic Experience Blueprint and Learning Journey Sequence. Keep the introduction skippable/replayable under the accessibility policy and preserve progress after interruption.

Return visits should orient the learner gently: current place, any meaningful changes, unfinished activity, and optional next steps. Never create a backlog of missed daily tasks.

## 11. Expansion and world identity

Emerald Valley must not become a template copied into every language world. The first destination world needs its own geography, climate, architecture, soundscape, social norms, cast, transport and activity logic. Shared systems should reuse contracts and runtime, not the valley's visual identity.

## 12. Open decisions

- Final valley geography, scale, district count and map layout.
- First-release location list and interior scope.
- Learner's personal home versus Cassidy's home distinction.
- Exact Cassidy room access and privacy boundaries.
- Plot categories, building catalogue, placement rules and economy.
- Device orientation policy and camera/gesture standards.
- Initial resident cast, ecology and daily event portfolio.
- First destination world and exact train route.
- Which activities are core release content versus future expansion.

**Status:** The home-world experience contract is defined at design level. Geography, canon, content volume, economy and launch scope still require product-owner approval.

## 13. Detailed plot, placement, ownership and home-life direction

The companion [Home and Language World Spatial Progression Blueprint](HOME_AND_LANGUAGE_WORLD_SPATIAL_PROGRESSION_BLUEPRINT.md) defines the proposed plot taxonomy, placement rules, home inventory categories and relationship between personal, shared, protected and future spaces.

The valley should use a hybrid geography model: fixed terrain and public routes; authored buildable plots; socket-based outdoor decorations; bounded interior placement zones; and protected natural areas. Learners may add houses, approved extensions, gardens, plants, paths, fences, lighting, furniture, display pieces, seasonal decorations and selected hobby spaces. The exact catalogue is a product-owner decision. Objects must fit valid footprints and preserve paths, entrances, accessibility clearance, sightlines and neighbouring lots.

**Important ownership distinction:**
- Learner-owned home and plots belong to the learner.
- Cassidy's residence and personal rooms remain Cassidy's own home and are never purchasable or transferable.
- Shared facilities and community projects belong to the world and use authored upgrade milestones.
- Protected natural spaces and reserved future sites are not personal build plots.

Placement should be previewable, reversible before confirmation, understandable without precise drag gestures, and saved reliably. Construction animations are skippable and have reduced-motion alternatives. The points economy is not finalized; no cost, timer, monetization or refund rule is implied.

## 14. Proposed valley layout and first-release balance

The proposed district framework is Home Meadow, Cassidy's Lane, Village Square, River and Gardens, Forest Edge/Emerald Rise, Station Quarter and Open Valley/Expansion Lands. This is a geography proposal, not approved canon. The final map needs a coherent top-down pass covering terrain, river flow, elevation, paths, landmarks, buildable footprints, protected ecology and expansion.

The first release should favor a small, coherent, inhabited central area over a huge empty map: a learner starter home/plot, Cassidy's distinct home, a few purposeful shared places, one nature route, a station, a small number of buildable plots and at least one visible shared improvement opportunity. Exact counts remain open.

## 15. Home-life loop and world progression

A healthy home visit can be: arrive → notice meaningful changes → choose a visit, conversation, activity, decoration or quiet exploration → optionally follow an invitation → leave at any time. No missed-task backlog, expiring home rewards, building decay or resident guilt.

Home progression includes personal placement, personalization, optional facility improvements, collections and community projects. It is separate from curriculum position, capability evidence, story state and travel access. Home upgrades may create optional activities, but never gate the required language curriculum or Cassidy's care.

## 16. Cross-world spatial authoring contract

Every world uses the same spatial hierarchy—world, region, location, placeable site, building/interior, experience zone and interactable—but not the same visual identity or map template. Every location is anchored to a real geographic and narrative purpose. Distant 2D, semi-distant 2.5D and nearby 3D are selected by interaction need, not a blanket rendering rule.

See the companion spatial progression blueprint for the detailed placement contract, language-world learning anchors, curriculum progression, review, and first-release slice.

## 17. Physical exploration and complete buildings

**Established product-owner clarification:** Emerald Valley is a walkable place to inhabit, not only a map from which users open building menus. Nearby explorable locations use a controllable character and camera. The learner can approach a house, move around its exterior, use its door, enter and physically explore connected rooms, then return outside.

Every enterable home or public building must have a complete exterior and a connected interior. Walls, floors, ceilings, doors, windows, stairs and substantial furniture/props have appropriate solid collision. Do not use transparent or x-ray façades to show interiors. Indoor camera framing and room streaming may support visibility, but the building remains physically coherent. A technical scene-loading boundary must not feel like a disconnected building or menu transition.

Visible objects receive explicit collision and interaction decisions. Static colliders are appropriate for stable architecture and props; dynamic physics is reserved for objects whose movement matters. Decorative detail need not all be movable, but substantial solid objects must not behave like empty air.

Default exploration camera is proposed as third-person follow with orbit control, with indoor, close-interaction and cinematic camera profiles. First-person mode is an optional future evaluation, not a launch commitment. A location is accepted only after exterior navigation, door entry, interior traversal, object interaction, exit and save/re-entry tests pass on supported Android devices.

Distant scenery may remain 2D and semi-distant areas may remain 2.5D. However, anything presented as a walkable/enterable place must resolve to a full nearby physical environment. Do not show fake doors or promise interiors that cannot be explored.
