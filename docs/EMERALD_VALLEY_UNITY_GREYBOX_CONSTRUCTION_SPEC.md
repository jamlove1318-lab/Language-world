# Emerald Valley — Unity Greybox Construction Specification

**Status:** Proposed construction specification; pre-implementation.  
**Prototype direction:** Unity 6 Personal + URP, Android-first, pending physical-device proof.  
**World data:** `data/worlds/emerald-valley/placements.v1.json` and `data/worlds/emerald-valley/routes.v1.json`.

## 1. Purpose and boundary

This document converts the current geography, placement and route plans into a staged Unity greybox build. The goal is a small but genuinely walkable slice that proves the experience: a learner can move through a coherent outdoor space, approach complete buildings, enter real interiors, interact with objects, cross a bridge and return without clipping through solid geometry.

This is not a commitment to build the entire valley in one pass. It is not a claim that a Unity project or playable prototype already exists. No implementation begins until the relevant blueprint approval gate is passed.

## 2. Prototype success definition

The first proof slice should contain:
- A compact but representative piece of the central village terrace.
- A short, connected section of the main river with both banks and one bridge.
- A continuous path from the village square to a small set of nearby buildings.
- One complete enterable public building (bakery or library) with at least two connected interior spaces.
- A working stateful door and real threshold.
- A player avatar with landscape movement, turning, camera orbit and collision.
- Basic interaction on one or two authored objects.
- A clear route back outside and back to the square.
- A portrait learning-screen transition test that preserves world position and returns to the same landscape state.
- Replaceable greybox assets with stable semantic IDs.

The first slice is a systems proof, not a content-complete world. It should look cohesive and inviting with a small number of well-finished elements rather than a huge field of unfinished props.

## 3. Scene and runtime structure

Proposed Unity scene composition:

```
LanguageWorld
├── Bootstrap
│   ├── AppState
│   ├── OrientationCoordinator
│   ├── SaveAndRestore
│   └── ContentRegistry
├── World_EmeraldValley
│   ├── Environment
│   │   ├── Terrain
│   │   ├── RiverAndBanks
│   │   ├── LightingAndSky
│   │   └── DistantBackdrop_2D
│   ├── Navigation
│   │   ├── OutdoorSurfaces
│   │   ├── IndoorSurfaces
│   │   └── RouteMarkers
│   ├── Districts
│   │   ├── VillageSquare
│   │   ├── CassidyLane
│   │   ├── HomeMeadow
│   │   ├── RiverGardens
│   │   └── StationQuarter
│   ├── Buildings
│   │   ├── Bakery
│   │   ├── Cafe
│   │   ├── Market
│   │   ├── Library
│   │   ├── CassidysHouse
│   │   ├── LearnerHome
│   │   └── Station
│   ├── Crossings
│   │   ├── VillageBridge
│   │   └── GardenFootbridge
│   ├── Actors
│   │   ├── LearnerAvatar
│   │   ├── Cassidy
│   │   └── Residents
│   ├── Interactables
│   ├── Audio
│   └── WorldPresentation
└── Learning_Portrait
    ├── LessonHost
    ├── ReadingAndAudio
    └── ActivityUI
```

This is a logical hierarchy, not a requirement that every item be a separate Unity scene. Scene chunking and additive loading are implementation choices. Durable world state belongs to domain/state services, not to transient scene objects or cinematic timelines.

## 4. Visual tier assignment

- **2D distant:** far ridge silhouettes, remote tree masses, distant settlements and skyline details that cannot be reached.
- **2.5D semi-distant:** layered wooded slopes, hillside architecture clusters, far river bends and background vegetation.
- **3D near/explorable:** terrain underfoot, riverbanks, bridges, paths, accessible buildings, doors, interiors, furniture, characters and interactables.
- Any location presented as walkable or enterable must resolve to real nearby 3D geometry before the learner can reach it.
- No transparent façades, fake doors, flat walkable-looking building fronts or walls removed to reveal interiors.

The visual target is premium stylized realism with storybook warmth. Greybox geometry may be simple, but scale, silhouettes, route readability, lighting hierarchy and physical affordances should already feel intentional.

## 5. Construction stages and exit gates

### Stage 0 — Project and device baseline
- Create a clean Unity 6 project using URP; no Expo and no legacy GoPAL pipeline.
- Establish version control, project conventions, semantic IDs, scene naming and replaceable asset contracts.
- Record the actual Android test devices, OS versions, screen sizes, GPU class and available memory before setting performance budgets.
- Build a blank device test and verify landscape/portrait orientation handling.

**Exit:** clean project opens, builds and runs on the agreed Android test device(s); orientation can be changed deliberately without losing app state.

### Stage 1 — Terrain and hydrology greybox
- Block the valley basin, western/eastern shoulders and northern ridge using low-cost terrain geometry.
- Establish the central village terrace and the river corridor east of it.
- Add the proposed headwater channels and main river spline as terrain-conforming geometry.
- Create banks, shallow shelves and a floodplain; avoid abrupt river edges or arbitrary decorative waterfalls.
- Keep a southern lower meadow outlet open; do not invent a coast.
- Validate that proposed district envelopes have usable buildable pads and sightlines.

**Exit:** terrain is coherent from all directions; river flows downhill in the greybox; no district sits unintentionally in the flood channel; camera and walking scale are believable.

### Stage 2 — Route and crossing skeleton
- Build the primary route EV-RT-01 first, initially as simple walkable surfaces.
- Add Village Square and the first bridge crossing EV-X01 only after both banks and deck elevations are solved.
- Add route collision, navigation and turning areas.
- Add route landmarks as simple silhouettes for orientation.
- Keep the waterside return gap explicitly open until a real path is authored.

**Exit:** player can walk the primary test route both ways; bridge approaches connect without gaps; route is not blocked by building pads; accessible alternative is identified for any steep segment.

### Stage 3 — Building pads and complete physical shell
- Place selected buildings from the placement JSON using stable IDs.
- Create footprints, floor elevations, wall thickness, roof volumes and actual doorway openings.
- Validate footprint rotation and door approach points against route geometry.
- Add solid colliders to floors, walls, roofs, substantial props and fences.
- Use simplified static/compound colliders where appropriate; do not add dynamic physics to every decorative leaf.
- Assign explicit physicality decisions to all substantial placed objects.

**Exit:** learner can walk around the full exterior; cannot pass through solid walls; entrances are aligned to paths and remain clear.

### Stage 4 — One complete interior and door lifecycle
- Choose the bakery or library as the first complete interior.
- Build connected rooms with walkable floors, solid walls, ceiling/roof treatment and real door thresholds.
- Implement closed, opening, open, closing and locked door states.
- Ensure the door collider matches its animated state and the opening is physically traversable when open.
- Add one or two interactable objects and an interaction prompt/feedback contract.
- Use camera-aware indoor framing, room streaming or visibility management; never use transparent walls as the default solution.
- Preserve world/door/object state when leaving and re-entering.

**Exit:** the complete exterior → doorway → room(s) → doorway → exterior journey passes without clipping, snapping, falling or state loss.

### Stage 5 — Player, camera and control quality
- Third-person follow camera with user-controlled orbit on both axes.
- Camera collision and occlusion handling around walls, furniture, trees and tight spaces.
- Indoor framing that keeps the current room readable while respecting physical walls.
- Responsive movement, turning, stopping and interaction reach.
- User-adjustable sensitivity and accessible alternative input options.
- Test character scale against doors, steps, furniture, paths and bridge rails.

**Exit:** the same test route is comfortable and controllable on target Android devices; camera does not routinely clip through walls or hide essential interactions.

### Stage 6 — Orientation and activity handoff
- World exploration uses landscape presentation.
- Structured learning uses portrait presentation.
- On entering a portrait lesson, preserve the exact world position, facing, camera state, nearby interaction state and pending world events.
- On return, restore the landscape world without teleporting the learner or resetting the current interaction.
- Handle devices that do not support the requested orientation gracefully.
- Cinematic orientation may adapt to content but must use explicit transitions.

**Exit:** landscape → portrait activity → landscape round trip preserves state and remains understandable on supported Android devices.

### Stage 7 — Atmosphere and first visual polish
- Add a restrained material palette, high-quality key silhouettes, readable foliage masses, warm windows, river response and local sound.
- Add only enough residents/ambient motion to demonstrate life; do not populate every district.
- Use lighting and composition to make the square, river crossing, Cassidy Lane direction and station silhouette legible.
- Add day/night only after baseline lighting is stable.
- Do not add unapproved decorative geography (e.g. coast, waterfall, balloons or windmill) merely because it appeared in concept art.

**Exit:** a small coherent slice feels like a place worth exploring, remains readable, and passes performance checks. Polish a few elements rather than expanding the map.

### Stage 8 — Android profiling and proof
Measure on physical devices:
- CPU/GPU frame time and sustained frame rate.
- Memory, loading time and scene transition latency.
- Draw calls, shader cost, shadows, transparent overdraw and foliage cost.
- Thermal behaviour during a representative session.
- Battery impact for a normal exploration session.
- Input latency, camera stability and orientation transition time.
- Behaviour after pause, background, resume and low-memory recovery.

Set numeric budgets only after the device matrix is selected and a representative build is profiled. Do not promise a universal frame rate or minimum specification in advance.

**Exit:** the representative slice meets the approved device-specific performance and stability budgets with documented evidence.

## 6. Semantic identity and replaceable assets

World objects must be addressed by stable semantic IDs such as `EV-B01`, `EV-P04`, `EV-X01` and future interior/door IDs. A visual asset can be replaced without changing the identity of the building, its persistent state, narrative references or learning interactions.

Greybox meshes should be tagged as temporary. Avoid using mesh names, hierarchy paths or Unity instance IDs as durable save identifiers. Asset manifests, collision profiles, interaction definitions and world-state records should remain separable.

## 7. State ownership and transitions

- World position/facing and durable object state are owned by the world-state layer.
- Door open/locked state is owned by the building/door interaction domain.
- Lesson completion and learning evidence are owned by learning systems.
- Orientation and presentation state are owned by the experience/orientation coordinator.
- Cinematic timelines may present a transition but cannot be the sole source of durable state.
- Scene unload/reload must not silently reset durable state.
- Every transition needs interruption, pause/resume and failure recovery behaviour.

## 8. First test route

The first physical proof route is intentionally small:

1. Spawn at the Village Square edge.
2. Walk along a connected path to the bakery/library test building.
3. Approach its entrance without obstruction.
4. Open the door and cross a real threshold.
5. Navigate the main room and one connected secondary room.
6. Interact with an authored object.
7. Return through the doorway and close the door.
8. Walk around the exterior to inspect multiple sides.
9. Return to the square by the same route.
10. Open a portrait learning activity, then return to the exact landscape world state.
11. Pause, resume and repeat the route.

Only after this passes should the test slice expand to Cassidy's house, learner home, station, river gardens and the second bridge.

## 9. Quality gates and non-goals

A scene is not accepted merely because it renders. It must pass navigation, collision, door, camera, state persistence, accessibility and physical Android tests.

Not part of the first greybox:
- The entire 640 × 880 m valley at final detail.
- Every building interior.
- All residents, wildlife, quests, festivals or world simulation.
- Full French World or inter-world travel.
- Multiplayer/social systems.
- Final production character art, voice, music or cinematic sequences.
- A production performance guarantee before target devices are chosen.

## 10. Open decisions before implementation

- Exact Unity 6 editor and URP package versions to pin.
- First Android test device(s) and minimum supported tier.
- Movement/control scheme and accessibility alternatives.
- First interior selection (bakery or library).
- Character controller approach and navigation strategy.
- Terrain tooling and river mesh/water solution.
- Scene chunking/streaming strategy.
- Numeric performance budgets after device profiling.
- Approval of the current provisional geography, placements and route topology.

