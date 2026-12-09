# Emerald Valley — Interactive Objects and Physical Environment Blueprint

**Status:** Detailed system specification for blueprint review; implementation not authorized  
**Scope:** Physical object taxonomy, interaction grammar, collision, animation, environmental states, camera/readability, accessibility, content authoring, Android performance and acceptance.  
**World baseline:** Emerald Valley expanded planning catalogue; 53 existing candidate places plus PLA-054–055 scenic relaxation destinations.  
**Principle:** Objects exist first to make the world coherent and enjoyable. Interaction is meaningful but never turns every object into a compulsory task.

## 1. Product intent

The learner must experience a physically legible world rather than a painted backdrop. Doors have thresholds, furniture occupies space, objects have weight and placement, public spaces have usable seating, water and vegetation respond to the environment, and places change over time.

The system must support:
- A world that can be explored, approached, entered, viewed and left naturally.
- Clear physical boundaries: no walking through buildings, furniture, walls, trees, railings or other solid objects.
- Interaction where it adds value, without a button prompt on every prop.
- Coherent indoor/outdoor transitions and camera framing.
- Replacement of temporary assets without rewriting gameplay logic.
- Android-first scalability from modest devices to stronger phones.
- A 360-degree explorable world map and landscape/horizontal place exploration; learning UI remains vertical-first.

## 2. Interaction principles

1. **Presence before prompts:** objects should read correctly without an interaction icon.
2. **Contextual affordance:** only objects with a meaningful action expose an interaction.
3. **One clear action:** use simple, discoverable actions before multi-step object menus.
4. **No false simulation:** do not claim an object changed state unless its state actually changed.
5. **No compulsory chores:** cleaning, repairing, watering, collecting, shopping or maintaining objects are optional world activities, never daily obligations.
6. **No learning requirement:** scenic places and their seating/view interactions have no learning objective, assessment, vocabulary gate or reward requirement.
7. **Respect ownership and access:** public, private, learner-owned, staff-only and restricted objects inherit the access rules of their place.
8. **State continuity:** doors, lights, furniture placement and authored object states persist only when persistence is meaningful and supported.
9. **Safe defaults:** no interaction invites dangerous climbing, jumping from heights, entering restricted water or crossing operational boundaries.
10. **Sensory control:** reduce motion, flashes, sound and visual clutter through settings.

## 3. Canonical object taxonomy

### 3.1 Architecture and fixed environment
- Foundations, walls, floors, ceilings, roofs, stairs, ramps, balconies, porches, doors, windows, shutters, gates, railings, fences, retaining walls, bridges, tunnels, signs and street fixtures.
- Physical collision must match visible geometry closely enough to avoid invisible barriers or pass-through surfaces.
- Doors and gates have explicit states: open, closed, locked, automatic, staff-controlled or decorative/non-interactive.
- Windows may support view/light/weather response without being breakable.
- No climbable or traversable surface is implied by appearance alone.

### 3.2 Furniture and seating
- Chairs, benches, stools, sofas, beds, tables, counters, shelves, cabinets, lockers, display cases, public seating, picnic tables and accessible rest spaces.
- Furniture has stable placement, interaction anchor, collision footprint, animation/pose compatibility and access clearance.
- Seating anchors include facing direction, camera framing, companion positions and exit path.
- Do not let decorative objects block wheelchair/step-free circulation or narrow required routes.
- Public seating can be used without points, ownership or a lesson.

### 3.3 Everyday portable objects
- Books, cups, plates, food, bags, umbrellas, tools, stationery, instruments, sports equipment, shop goods, cleaning items, luggage and authored quest/story props.
- Objects are grouped by interaction tier: visual-only, ambient animated, simple interactable, stateful interactable and authored story-critical.
- Avoid simulating every loose object as a full physics body. Use authored placement and lightweight animation by default.

### 3.4 Lighting and atmosphere
- Lamps, lanterns, streetlights, window glow, signage illumination, indoor fixtures, ambient sky contribution and authored event lighting.
- Lighting changes should follow the world clock, weather and place operation state.
- No high-frequency flicker or sudden brightness spikes.
- Provide a reduced-effects option and preserve readable contrast at night.

### 3.5 Vegetation and natural objects
- Trees, shrubs, grasses, flowers, crops, orchard plants, rocks, soil, paths, fallen leaves and approved habitat objects.
- Vegetation responds at appropriate levels to wind, season and weather.
- Plants are not all individually simulated; use clustered animation and distance tiers.
- Species, habitat placement and seasonal behavior must follow the Natural World and Ecology Bible; do not invent species to fill a scene.

### 3.6 Water and weather
- Stream, river, estuary, harbour, sea, rain, puddles, snow/frost only if climate-approved, wind, cloud, fog and wet/dry material states.
- Water zones have distinct visual and audio profiles; freshwater, brackish estuary, working harbour and open sea must not be interchangeable.
- Water boundaries and currents are not traversable unless an explicit safe activity is authored.
- Reflections, foam, ripples, rain and wet surfaces scale by device tier and distance.

### 3.7 Transport and service objects
- Cars, buses, trains, ships, bicycles if approved, stops, platforms, signs, ticketing props, cargo, loading equipment and maintenance objects.
- Vehicles follow authored paths and service states; they do not randomly cross pedestrian areas.
- Harbour cargo and passenger movement remain separate.
- School, hospital and mall service access retain their own restricted/public circulation boundaries.

### 3.8 Scenic and relaxation objects
- View benches, low stone seating, timber platforms, sheltered seats, lookout rails, orientation markers, trail signs, accessible rest landings, binocular/viewing devices if approved, and discreet path lighting.
- These objects support stillness and observation. They are not collectible stations or learning terminals.
- Scenic seating has clear sightline and safe camera anchors, with a nearby route back.
- Viewpoints remain enjoyable when empty; companion presence is optional.

## 4. Interaction tiers and state contracts

| Tier | Name | Example | Runtime expectation |
|---|---|---|---|
| 0 | Static visual | Distant roof, far bench | No interaction, minimal simulation |
| 1 | Ambient | Tree sways, water ripples, curtain moves | Lightweight state/animation |
| 2 | Simple interaction | Sit, open public door, read sign | One action and clear feedback |
| 3 | Stateful | Toggle lamp, move approved chair, open gate | Authored state transition and persistence rule |
| 4 | Multi-step authored | Use workshop tool, complete a story prop sequence | Explicit workflow, permissions and recovery |
| 5 | Critical/system | Train door, hospital access control, harbour gate | Validated state machine; never generic interaction |

Every interactable must define: stable object ID, parent place, access class, collision, interaction tier, action verbs, preconditions, state transitions, feedback, animation, sound, persistence, accessibility alternative, failure/cancel behavior and Android LOD policy.

## 5. Physical movement, collision and camera

- Use simple collision proxies for most props; reserve detailed collision for objects that must be closely approached.
- Character collision, visual mesh and interaction anchor must agree.
- Prevent clipping through walls, furniture, doors, railings, trees, counters, vehicles and other solid objects.
- Avoid snagging on small decorative geometry; collision should be intentionally simplified.
- Doors have clear approach space and do not swing through occupied space.
- Stairs, slopes, ramps and uneven paths require tested movement alternatives.
- Camera collision should avoid cutting through walls and should recover gracefully in small rooms.
- Use authored camera volumes/anchors for important interiors and scenic seating, not arbitrary forced camera snaps.
- Landscape place exploration remains the chosen orientation; camera orbit and look controls must be comfortable on touch screens.
- A vertical UI mode must not change the physical world into a portrait-only map.

## 6. Environmental state system

Environmental state is driven by a shared world clock and authored rules:
- Day/night lighting and interior window glow.
- Seasonal plant, foliage, garden and public-space changes.
- Weather state and safe visual/audio response.
- Place opening/closing and service state.
- Event dressing and removal.
- Water, wind and cloud states.
- Bounded ambient resident/visitor activity.

The world should not simulate every second while the app is closed. On return, apply a small number of deterministic, meaningful state transitions. No absence penalty, missed-event debt or accelerated decay.

## 7. Scenic relaxation interaction contract

At a scenic place, a learner may:
- Walk to a designated seat or safe viewing point.
- Sit, stand, change seat or leave.
- Look around and adjust the view.
- Listen to the natural ambience, lower it or mute it.
- Invite an eligible resident or Cassidy to accompany them.
- Enjoy the place alone without prompts.

There is no learning mode, quiz, XP task, collection, streak, attendance check or progression gate here. A scenic place must be complete as leisure.

### 7.1 Companion invitation
- The learner can ask Cassidy or any eligible resident whether they would like to come.
- The invitation is a request, not a command. The character may accept, decline, be unavailable, or suggest another time based on authored schedule, current activity, story commitments, privacy and personality.
- No guilt, negative relationship change, penalty or repeated nagging follows a decline or no response.
- A companion must travel by a valid route and occupy a compatible seat/standing anchor; no teleporting.
- The learner can enjoy the view alone while waiting or if the character cannot join.
- Cassidy's occasional spontaneous visit is allowed only when consistent with her independent schedule and boundaries; it must not become a promise of constant availability.
- Residents can independently visit scenic places for their own authored reasons.
- No character is duplicated or scheduled in two places simultaneously.

### 7.2 Seating and view presentation
Each seat/view anchor defines:
- Seat transform and facing vector.
- Safe camera orbit limits and view framing.
- Companion anchor and personal-space separation.
- Accessible alternative and transfer animation, if supported.
- Weather exposure/shelter state.
- Exit path and nearest safe route.
- Optional ambient sound zone.
- No mandatory UI beyond basic sit/stand/leave controls.

## 8. Scenic viewpoint portfolio

The current candidate scenic network includes:
- PLA-014 Lower Woodland Lookout — woodland/valley glimpse.
- PLA-043 Estuary Public Viewpoint — freshwater-to-estuary and harbour landscape.
- PLA-049 Headland Viewpoint — coastal trail and broad headland perspective.
- PLA-054 Highridge Valley Overlook — elevated panorama over the village, river corridor, gardens and distant highlands.
- PLA-055 Ocean Crown Overlook — separate elevated ocean-facing destination with a wide sea horizon, distinct from the beach and working harbour.
- PLA-046 Main Public Beach and PLA-047 Quiet Shoreline remain shoreline experiences, not hilltop viewpoints.
- PLA-039 Harbour Public Quay remains a working-waterfront/public quay experience, not the beach.
The viewpoint list is for rest and enjoyment. None is a learning destination.

## 9. Asset authoring and replacement

Use stable semantic asset keys, not hard-coded filenames in gameplay logic. Every asset slot should define:
- Semantic ID and object category.
- Visual style/material requirements.
- Scale and pivot convention.
- LOD variants and texture budget.
- Collision proxy.
- Animation and interaction capability.
- Audio hooks.
- Accessibility/contrast requirements.
- Licensing/source/provenance and replacement notes.

Temporary low-detail assets may be used during development only after implementation approval; they must be replaceable without changing place IDs or interaction contracts. No asset is approved by this document.

## 10. Android performance and quality tiers

- Near: full interaction, character animation, high-value object detail and local lighting.
- Mid: simplified materials/animation and fewer active objects.
- Far: silhouette/cluster representation, low-frequency state changes and no detailed collision.
- Off-screen: no per-object updates unless required by a meaningful persistent state.
- Use instancing for repeated props and vegetation.
- Limit simultaneous physics bodies, dynamic lights, transparent layers, shadows, particles and water effects.
- Stream interior detail by place entry/exit and camera visibility.
- Keep navigation collision independent from visual LOD.
- Provide low-memory fallback, reduced motion/effects and adjustable ambience.
- Set actual numerical budgets only after representative Android profiling; do not invent a target-device performance claim here.

## 11. Privacy, access and safety
- Place access class governs all contained objects.
- Private homes, Cassidy's home, learner plots, school/student areas, hospital/clinical areas, staff spaces, mall loading and harbour cargo remain protected.
- No camera view, binocular interaction or scenic platform may expose private interiors or restricted operations.
- Public scenic platforms need safe edges, railings where justified, clear boundaries and no implied cliff-jumping/climbing.
- Weather and time cannot remove safe return routes.
- No forced camera view that discloses private activity.

## 12. Required object authoring schema

Minimum record fields:
- `object_id`, `place_id`, `object_family`, `semantic_asset_key`
- `interaction_tier`, `access_class`, `collision_profile`
- `interaction_anchors`, `allowed_actions`, `preconditions`
- `state_model`, `persistence_policy`, `animation_profile`, `audio_profile`
- `environment_bindings`, `lod_profile`, `accessibility_profile`
- `safety_constraints`, `asset_provenance`, `acceptance_tests`

## 13. Acceptance tests

- No walking through solid architecture or large props.
- No invisible collision walls on ordinary routes.
- Doors, gates, stairs, ramps and furniture have consistent physical and interaction behavior.
- Scenic seating can be used without any learning or reward prompt.
- Scenic camera anchors show the intended panorama and never reveal restricted/private areas.
- Companion invitations respect availability, travel, personal space, refusal and absence-safe continuity.
- No character duplicates or impossible route jumps.
- Beach, harbour and ocean overlooks are distinct in geography, route, sound and activity.
- Environmental states are coherent across time, weather and seasons.
- Reduced-effects and low-memory modes remain usable.
- Object state survives only where persistence is intended.
- No core learning is gated by object interactions or scenic visits.

## 14. Dependencies and open gates

This blueprint must be reconciled with the canonical place register, 53-place crosswalk, route/access register, resident routines, character autonomy, coastal masterplan, ecology, day cycle, accessibility, audio, learning design, asset pipeline and Android technical architecture.

Still open: exact object catalogue per place, collision tolerances, seat/companion anchors, asset licensing, animation coverage, numerical device budgets, final engine and production tooling, accessibility testing and owner approval.

**Conclusion:** this establishes the object/environment interaction contract and scenic leisure rules. It does not authorize implementation or declare Emerald Valley complete.


## 15. Scenic route integration

The scenic object and seating system is linked to:
- **RTE-21:** public highland trail approach to PLA-054 Highridge Valley Overlook.
- **RTE-22:** public coastal upland approach to PLA-055 Ocean Crown Overlook.

These are provisional routes. Seat anchors, camera framing and companion positions must be validated against the final route geometry, gradients, edge protection, habitat and accessible alternatives. Neither route may cross private land, restricted harbour operations or unsafe cliff edges.


## 16. Place-by-place coverage matrix

The [Object and Physical Environment Coverage Matrix](EMERALD_VALLEY_OBJECT_AND_PHYSICAL_ENVIRONMENT_COVERAGE_MATRIX.md) applies this shared contract to all 56 candidate PLA anchors. Use it as the first-pass coverage index, then reconcile each place against its detailed dossier before authoring exact object instances.
