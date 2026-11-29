# Language-world — Visual and Rendering Architecture

**Status:** Working specification v0.1 — Unity 6 + URP provisional production direction; Android proof required  
**Owner:** Product/technical design  
**Depends on:** Master Blueprint, World & Universe Bible, Asset Handoff Standard, Technical Architecture, UX & Accessibility  
**Purpose:** Define one coherent visual system for distant 2D scenery, semi-distant 2.5D spaces, and nearby explorable 3D locations without forcing every place into the same rendering technique.

## 1. Visual promise

Language-world should feel like a premium, stylized, welcoming animated universe. Quality comes from coherent art direction, composition, lighting, colour, material response, character performance, environmental motion, sound, and camera—not from maximizing polygon count or enabling every expensive effect.

**Established direction**
- Android is the first platform.
- Every authored location uses a horizontal/landscape-oriented composition.
- Emerald Valley's world map pans in both axes; individual location scenes may scroll horizontally.
- The universe intentionally combines 2D, 2.5D, and 3D.
- Nearby explorable locations and interiors use full 3D where interaction benefits from spatial depth.
- Distant scenarios may remain illustrated 2D; semi-distant scenarios may use 2.5D.
- High-quality custom assets will be produced later by the graphics designer. Proxies are expected during validation.
- The old GoPAL-AI 3D pipeline and its outputs/tools/contracts are excluded.

## 2. Rendering tiers

### Tier A — Distant 2D
Use authored illustration, layered scenery, matte-painting-like backgrounds, sky layers, silhouettes, distant architecture, and restrained parallax. It is appropriate when the learner observes rather than freely navigates or manipulates the scene.

Requirements:
- Layer order, parallax depth, camera range, and focal hierarchy are authored.
- Atmospheric perspective and colour separation preserve depth/readability.
- Environmental motion is selective: clouds, leaves, flags, water glints, birds, distant smoke, and light changes.
- Interactive elements are not falsely presented as 3D objects.
- Provide alternate compositions/crops for supported aspect ratios and accessibility.

### Tier B — Semi-distant 2.5D
Combine layered illustration/sprites/cards with selected 3D meshes, particles, animated props, and camera motion. Use it for scenic approaches, town vistas, travel reveals, and places where the learner can inspect or trigger a limited set of interactions but does not need full spatial freedom.

Requirements:
- Define the boundary between fixed artwork and independently animated/interactive elements.
- Control parallax and camera movement to avoid depth contradictions.
- Keep collision and navigation limited to explicit interactive zones.
- Use 3D selectively for foreground landmarks, vehicles, characters, or objects that materially benefit from depth.
- Ensure visual transitions to/from 3D locations do not expose abrupt scale, lighting, or style changes.

### Tier C — Nearby explorable 3D
Use 3D for locations where the learner can move, approach, inspect, enter, interact, or experience character performance: Cassidy's house and rooms, selected Emerald Valley streets/places, important interiors, and destination-world locations.

Requirements:
- Modular environment kits with consistent scale, pivots, collision, material and lighting conventions.
- Human character rigs and semantic animation/action contracts.
- Interaction anchors independent of mesh names.
- Navigation, occlusion, camera bounds, interaction reach and accessible alternatives.
- LODs, culling, texture budgets, mesh budgets, pooling, and bounded simulation.
- Interior/exterior transitions with deterministic state restoration.

## 3. One shared Unity project

**Provisional direction:** Unity 6 with Universal Render Pipeline (URP), using one project and shared runtime conventions for 2D, 2.5D, and 3D. URP is the selected prototype baseline because it supports cross-platform scalable rendering and Android; this is not a claim that performance is already proven on the target device.

Do not create disconnected 2D and 3D applications or separate render engines. Use the appropriate scene composition and renderer features inside one coherent project. Keep product/domain state independent of Unity scene objects and ScriptableObject implementation details.

Unity package versions must be pinned and recorded. Avoid upgrading editor or rendering packages mid-slice without a documented compatibility and regression check.

## 4. Presentation architecture

Logical flow:
1. World/location content identifies semantic places, objects, actors, and presentation profile.
2. A presentation resolver selects a 2D, 2.5D, or 3D composition and supported quality variant.
3. Unity scene/prefab/asset bindings instantiate the visual representation.
4. Interaction adapters translate user input into domain commands.
5. Domain systems commit durable world, learning, story, travel, and learner state.
6. Presentation reacts to confirmed state and semantic events.

A scene, prefab, Animator state, Timeline clip, GameObject, or asset filename is never the authoritative identity of a learner-owned object or world fact.

### Location presentation profile

Each location declares:
- Stable location ID and content version.
- Presentation tier (2D / 2.5D / 3D / mixed).
- Camera and viewport profile.
- Navigation/interaction mode and boundaries.
- Lighting and environment profile.
- Audio/acoustic profile.
- Required asset bundle and preload dependencies.
- Quality-tier variants and fallbacks.
- Memory estimate and expected active-object budget.
- Accessibility alternatives and reduced-motion behaviour.
- Entry/exit, interruption and re-entry behaviour.

## 5. Camera and landscape composition

Create reusable camera profiles for:
- Valley map: two-axis pan, readable districts, landmarks, plot markers, and orientation cues.
- Scenic 2D/2.5D: horizontal composition, bounded parallax, safe zones for text and controls.
- 3D exploration: follow/orbit or authored camera modes selected per experience, collision-aware camera bounds, and touch-friendly controls.
- Interior: tighter camera limits, clear interaction focus, occlusion handling, and comfortable movement.
- Cinematic: authored camera tracks with safe framing for captions and interface controls.

The visual requirement is landscape composition. The final device-orientation policy (orientation lock, rotation on entry, or landscape viewport within another orientation) remains open until target-device and accessibility testing. Do not silently assume orientation lock.

## 6. Lighting, materials, atmosphere and animation

Establish world-level art direction and material families before mass asset production:
- Stylized physically based or deliberately simplified material response; choose per art direction, not by default shader complexity.
- Consistent roughness/value range and readable silhouettes.
- Baked lighting for suitable static environments; selective real-time lighting for characters and meaningful moving elements.
- Restrained real-time shadows with explicit quality fallbacks.
- Fog/atmosphere and post-processing as authored style controls, not mandatory global effects.
- Wind, water, foliage, particles and weather effects use bounded update and spawn budgets.
- Semantic animation intents (idle, locomotion, listen, speak, gesture, gaze, expression, interact) map to replaceable rig/clip implementations.

## 7. Android quality profiles

Create at least three measured profiles; exact values are not guessed in advance.

| Profile | Purpose | Expected strategy |
|---|---|---|
| Performance | Minimum supported device | Lower render scale where needed, limited real-time lights/shadows, conservative particles, smaller textures, simpler foliage and fewer active actors |
| Balanced | Main supported device class | More detailed environment, selective dynamic lighting, moderate effects and stable frame pacing |
| High | Strong Android devices | Higher texture/LOD detail, richer selective effects, improved shadows and more active environmental detail |

Quality changes must preserve interaction, readability, narrative meaning, and visual identity. Never hide an essential clue, character, or learning affordance only on lower quality.

## 8. Asset pipeline and replacement contract

Every runtime reference uses a stable semantic asset ID, not a path or filename. Asset manifests include version, type, dimensions/units, provenance, licence, dependencies, compatible rig/animation contract, platform variants, quality tier, checksum, and fallback.

A placeholder-to-production replacement must preserve:
- Semantic identity.
- Pivot/origin and scale contract.
- Collision/interaction anchors.
- Skeleton/action compatibility or an explicit adapter.
- Material slots and shader fallback.
- LOD and platform variants.
- Loading and memory expectations.

A designer may replace the model, texture, animation, sound, or illustration without changing gameplay/story domain code. If a production asset cannot satisfy the contract, revise the content adapter deliberately and test it; do not add hidden filename coupling.

## 9. Loading and world composition

Treat each location as an independently addressable content unit. Use Unity Addressables or another measured content-delivery strategy only after a small proof confirms its build, memory, dependency, caching, update, and offline behaviour. Additive scene loading may be used for composition, but domain state must survive unload/reload.

Define:
- Preload dependencies and loading budget.
- Memory ownership and release points.
- Cancellation and failure recovery.
- Content version compatibility and rollback.
- Download size and incremental update strategy.
- Offline availability and missing-content fallback.
- Scene transition telemetry that avoids collecting personal content.

## 10. Performance validation

Measure on physical Android devices, not only in Editor or emulator. Record device model, SoC/GPU, RAM, Android version, display resolution, graphics API, Unity editor/package versions, quality profile, and build type.

Capture:
- Average, p95 and worst frame time; dropped frames and frame pacing.
- CPU/GPU time and memory at launch, after location load, and after repeated transitions.
- Cold/warm start, load/transition and asset-streaming times.
- Thermal and battery behaviour during a repeatable 20–30 minute session.
- Package size, downloadable content size and incremental update size.
- Shader compilation/stutter, driver issues, crash and recovery behaviour.
- Audio interruption and app background/foreground behaviour.

Use Unity Profiler, Frame Debugger, and suitable device/GPU tools. URP settings such as depth/opaque textures, shadow distance/resolution, additional lights, MSAA, render scale, SRP Batcher, and post-processing are hypotheses to profile—not universal presets.

## 11. Prototype acceptance criteria

The prototype must show:
- One attractive distant 2D landscape with layered parallax.
- One semi-distant 2.5D scene with selected 3D animated/interactive elements.
- One nearby 3D exterior and one 3D interior.
- A human placeholder character with locomotion, idle, gaze/gesture and dialogue staging.
- A camera transition between tiers without a visual discontinuity.
- Touch navigation and interaction on physical Android hardware.
- A proxy asset replaced by a better asset without changing domain/gameplay code.
- Save/relaunch recovery and measured performance on the agreed device tiers.

**Status:** Visual direction is established; exact art style bible, device budgets, orientation behaviour, and engine production lock remain subject to review and prototype evidence.

## 10. Physical exploration, solid architecture and interior continuity

**Established product-owner clarification:** the learner must be able to explore nearby environments as a physical place, not merely tap a building façade or view an interior through transparent walls. The default nearby experience is a controllable character moving through the world, approaching complete buildings, entering them and navigating their interiors.

An enterable building must be a complete spatial structure: exterior walls, roof, foundation, doors, windows, floors, ceilings, corridors, rooms and connected interior. Solid architectural elements and physically present props require appropriate collision. The learner must not pass through a visible wall, closed door, fence, tree trunk, table or building. Doors use explicit open/closed/locked states and animations, and an accessible threshold connects outdoor and indoor navigation.

Do not use transparent or x-ray walls to expose interiors from outside. The exterior should read as a whole building. Indoor camera framing, room streaming and carefully authored ceiling/roof visibility may keep rooms readable, while the actual walls and architectural collision remain solid. If technical streaming divides an interior and exterior into separate scene chunks, the learner must experience them as one coherent building with consistent state, orientation and re-entry.

Every visible object receives a collision/physicality decision. Static colliders and simplified collision shapes are preferred for stable architecture and complex props. Dynamic rigidbody simulation is reserved for objects whose movement matters. Decorative details may be non-colliding when appropriate, but must not make substantial visible solid objects behave like empty air. "Physical" does not mean every leaf or ornament must be movable.

### 10.1 Camera and locomotion profiles

Default nearby exploration is proposed as third-person follow with user-controlled orbit. Support distinct profiles for outdoor traversal, indoor movement, close interaction, cinematic scenes and the two-axis valley overview. First-person exploration may be evaluated later but is not a launch commitment.

Camera collision/occlusion must avoid clipping through walls, ceilings and furniture. Character locomotion and navigation must account for slopes, stairs, thresholds, doorways, furniture clearance and valid walkable surfaces. Movement and camera sensitivity must be adjustable, with accessible alternatives to precision gestures.

### 10.2 Presentation-tier boundary

Distant 2D and semi-distant 2.5D scenery remain valid and desirable. They are used for places the learner observes rather than freely traverses. When a place is presented as enterable or walkable, its nearby playable representation must satisfy the physical 3D standard. A distant illustrated building must not promise an accessible door or interior that does not exist.

### 10.3 Acceptance gate

A physical location must pass a route test: approach from a connected path, walk around the exterior, inspect from multiple camera angles, open an intended door, cross the threshold, navigate rooms without clipping through solid geometry, interact with authored objects, exit to the same connected world, and pause/re-enter with state intact. The complete test must pass on the supported Android performance tier.

These requirements apply to Cassidy's house, the learner's home, selected Emerald Valley public buildings, and explorable buildings/locations in every language world.
