# Emerald Valley — Android-First 3D Asset Production Pipeline Evaluation

**Date:** 9 December 2026  
**Status:** Research-backed provisional pipeline; no tool has yet passed an on-device production test.  
**Scope:** Asset creation, finishing, validation, world assembly and Android delivery for Emerald Valley.  
**Authority:** This document does not select the final runtime engine, approve visual assets, or authorize full implementation.

## 1. Executive decision

Use a **modular production pipeline**, not one supposed Blender replacement.

| Pipeline role | Candidate | Provisional responsibility | Decision |
|---|---|---|---|
| Procedural architectural geometry | [Sculta](https://github.com/wrong-nebula/sculta) | Dimension-driven building shells, wall/floor/roof parts, openings, structural props, repeated modules, geometric checks and GLB export | Adopt for a controlled pilot, subject to Termux/Android and export tests |
| Visual mesh editing and finishing | [Mesh Editor](https://github.com/peer2p/mesheditor) / [browser app](https://peer2p.github.io/mesheditor/app.html) | Touch-based mesh editing, sculpting, retopology, path extrusion, UVs, materials, baking, texture optimization, terrain heightmaps and GLB export | Adopt as a pilot finishing workbench; test on the actual phone |
| Runtime and world assembly | [Godot Android Editor](https://godotengine.org/download/android/) | Import assets, build scenes, collision/navigation, world streaming, lighting, animation, interaction and Android test builds | Strong first engine candidate for a phone-first vertical slice; final engine remains unselected |
| Source control and repeatable scripts | GitHub + Termux | Store source scripts, manifests, versioned assets, validation reports and project files | Retain as the project backbone |
| Characters and complex organic assets | Separate licensed character/organic asset workflow | Characters, expressive faces, rigs, animation, creatures and complex foliage | Keep separate; do not force these through a building-geometry tool |

**Core principle:** Sculta generates controlled geometry; Mesh Editor provides visual/manual mesh work and finishing; the runtime engine assembles and runs the world. They have different jobs.

## 2. Why Sculta is suitable — and where it is not

Sculta is a compact pure-Rust procedural/polyhedral modelling engine. Its repository documents:
- Declarative Sculta-Pipe construction using primitives and operations such as bevel, shell, cut, sweep, loft and patterns.
- Watertight/manifold-oriented geometry, Boolean operations, geometric clearance checks, section queries and deterministic lint/inspection.
- Import of GLB/OBJ/STL and export of GLB, OBJ, STL, STEP, 3MF and other engineering outputs.
- GLB export in metres, with PBR material factors and optional newly generated UVs. Its documented GLB round-trip is deliberately limited: imported image textures, existing UVs, vertex colours, skeletons, skin weights, morph targets and animations are dropped; it exports solid PBR factors and generates fresh UVs only when asked. It also converts internal Z-up coordinates to glTF Y-up.
- A WebAssembly build and npm CLI route, as well as a native Rust CLI.

Official project source: https://github.com/wrong-nebula/sculta

### Best Emerald Valley uses
- Building shells with controlled dimensions.
- Wall, floor, roof and foundation components.
- Door/window openings and repeated structural patterns.
- Stair/railing/bridge structural parts.
- Modular furniture and architectural props.
- Collision proxy geometry and clearance checks.
- Reproducible source scripts so dimensions can be revised without hand-editing every mesh.

### Do not assign Sculta these jobs by default
- Final painterly/stylized surface art and hand-authored texture painting.
- Complex sculpted terrain, cliffs, coast erosion and natural rock formations without a separate finishing pass.
- Trees, flowers, detailed foliage, people, faces, cloth, hair or creatures.
- Character rigging, facial animation, cinematic performance or final lighting.
- Runtime scene assembly, navmesh baking or Android packaging.

Its documented GLB/PBR-factor export is not a complete texture-authoring workflow. **Never send a texture-finished GLB back through Sculta and expect its image textures or authored UVs to survive.** Sculta is an upstream geometry producer; after its export, do UV/material/texture finishing in Mesh Editor or another verified DCC, then treat that finished file as downstream-only. Keep a separate collision proxy and render mesh as named outputs; do not assume Sculta automatically creates engine-specific collision metadata. Its Z-up to glTF Y-up conversion must be tested against the runtime import contract.

### Android/Termux risk

The repository documents WASM/npm and Linux native routes, but does not document an official Android app or a guaranteed Termux ARM64 binary. Therefore:
1. First test the npm/WASM CLI route in Termux.
2. Test the browser/WASM route in the Android browser as a fallback.
3. Test a native Rust build only after confirming Android target/dependency compatibility.
4. Pin the exact working version/commit and save the test logs.
5. Do not mark Sculta as Android-compatible for production until a real GLB is generated and opened on the target phone.

The repository is GPL-3.0. If Sculta is used as a separate tool to generate assets, preserve licence notices and review distribution obligations before bundling or modifying its code. Asset files generated by a tool should still carry their own provenance and asset licences.

## 3. Why Mesh Editor is the visual finishing candidate

[Mesh Editor](https://github.com/peer2p/mesheditor) is an open-source TypeScript/Babylon.js 3D workbench with an Android/mobile touch-oriented browser interface. Its repository declares Apache-2.0 licensing and documents GLB/GLTF/OBJ/STL/PLY support.

Its documented toolset includes:
- Touch viewport orbit, pan, zoom and object manipulation.
- Primitive creation, Boolean/CSG operations, facet editing and dynamic-topology sculpting.
- Path extrusion and spline-based geometry.
- UV unwrap, PBR material editing, normal/AO/diffuse baking and texture optimization.
- Heightmap terrain editing and three-texture terrain splatting.
- Mesh decimation/compression and optimized GLB export.
- Skeletal rigging and animation inspection tools.

Repository: https://github.com/peer2p/mesheditor  
Browser app: https://peer2p.github.io/mesheditor/app.html

### Best Emerald Valley uses
- Visual refinement of Sculta-generated building parts.
- Hand-shaped terrain patches, hillsides, banks and small rock forms.
- Curved paths, fences, retaining walls and shoreline transition pieces.
- UV/material adjustments and texture baking where supported.
- Mesh cleanup, retopology and polygon reduction.
- Reviewing imported models on a touch interface.

### Risks and restrictions
- The public repository is relatively small and active development does not equal production maturity.
- The app's feature list does not guarantee that every workflow is stable on this specific phone/browser.
- Browser memory limits, large scenes, touch precision, save/reopen behaviour and export fidelity must be tested.
- AI texture/neural generation features may depend on external providers or credentials; the pipeline must remain usable without paid AI services.
- Do not send private project assets to third-party AI endpoints without explicit review and approval.
- A model that looks good in the editor is not automatically game-ready. It still needs correct scale, pivots, materials, LODs, collision and runtime testing.

## 4. Runtime candidate: Godot Android Editor

Godot's official documentation confirms an Android editor port that can create, develop and export 2D/3D projects on Android. It supports Git-based project sync and explicitly recommends Termux as one route for Git utilities.

However, the official documentation also identifies material limitations:
- The Android editor is early access.
- The interface is not optimized for phone form factors; Bluetooth keyboard/mouse is recommended for productivity.
- Forward+ is not recommended on the Android editor due to severe performance issues.
- C#/Mono is unavailable in the Android editor.
- Native extensions require compatible Android binaries.

References:
- https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html
- https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html
- https://docs.godotengine.org/en/stable/about/system_requirements.html

This makes Godot a practical candidate to test first on a phone, not a final engine decision. Use GDScript for the initial test. Compare Compatibility and Mobile renderer behaviour on the target device; do not assume that the editor's own rendering mode is the final shipping configuration. Measure the exported app, not only the editor preview.

## 5. Proposed end-to-end asset workflow

### Stage A — authored source
1. Select one canonical place ID and read its approved footprint, height, entrances and room program from the dimensioned and 3D construction specifications.
2. Create a source folder named by semantic asset ID, not by a temporary model filename.
3. Record units, origin, axes, bounds, material slots, access zones, collision classes and provenance.
4. Create a Sculta-Pipe source file for dimension-driven structural geometry. Keep the script as the editable source of truth.

### Stage B — procedural geometry
1. Generate the building shell and major structural parts in Sculta.
2. Generate a separate simplified collision proxy wherever practical.
3. Run strict geometry evaluation and lint/inspection.
4. Export GLB and a geometry report.
5. Keep decorative meshes separate from collision meshes.
6. Record the Sculta version/commit and exact generation command.

### Stage C — visual finishing
1. Open the GLB in Mesh Editor.
2. Inspect scale, orientation, normals, openings and hierarchy.
3. Add or refine non-structural geometry only where needed.
4. Create/adjust UVs and materials; bake or optimize textures where the tool supports the required result.
5. Export a new GLB without overwriting the procedural source export. This becomes the downstream finished asset; do not re-import it into Sculta because Sculta's documented importer drops image textures and existing UVs.
6. Reopen the exported GLB in Mesh Editor and then the runtime importer to verify that materials, textures, transforms and mesh hierarchy survived the round trip.

### Stage D — runtime assembly
1. Import the asset into the selected engine.
2. Create the runtime scene from the render mesh, collision proxy, navigation surface and interaction triggers as separate nodes/resources.
3. Set static/dynamic collision deliberately; never use the ornate render mesh as the default collider.
4. Test door openings, wall corners, stairs, furniture clearance, camera obstruction and navigation.
5. Add LODs/visibility ranges and split the world into the planned streaming cells.
6. Test a real landscape-to-building-to-interior transition.

### Stage E — Android validation
1. Export/install a release-like Android build.
2. Test touch controls, landscape world exploration and portrait learning transition.
3. Measure frame time, memory, loading, thermal behaviour, texture residency and scene-transition stalls.
4. Test repeated entry/exit, app background/resume and low-memory recovery.
5. Record results on the actual device and keep the test project reproducible.

## 6. First pilot — one complete building, not the whole village

The first pilot should be **PLA-002 Café**, because it tests an exterior, an interior, a door threshold, furniture, interaction points and a small surrounding public area without requiring the full valley.

### Required pilot outputs
- Dimension-accurate exterior shell and roof.
- Actual doorway/window openings.
- Interior floor, walls, ceiling and room partitions.
- Counter, seating, tables, kitchen/service boundary and accessible circulation.
- Separate render and collision geometry.
- Door interaction trigger, counter interaction point and at least two seat interaction points.
- Correct metric scale and documented origin/axes, including a verified Z-up (Sculta) to Y-up (glTF) conversion.
- Materials and textures that demonstrate the premium stylized direction, authored downstream of Sculta so they are not lost in a later Sculta import/export.
- GLB export plus editable source.
- Runtime scene with a controllable character capsule.
- Walk-in/walk-out test, wall/door/furniture collision test and Android performance capture.

### Pass/fail gates
| Gate | Pass condition | Failure response |
|---|---|---|
| Sculta execution | Runs repeatably through an Android-available route and emits a valid GLB | Do not depend on it; test the browser/WASM route or revise the tool plan |
| Geometry | Openings, shell, dimensions and mesh integrity pass inspection | Correct source script; do not patch final mesh blindly |
| Mesh Editor round trip | GLB opens, edits, exports and reopens with required materials/transforms intact | Limit its role to inspection or use another verified editor for that task |
| Runtime import | Correct scale, axes, hierarchy and materials | Fix exporter/import contract before making more assets |
| Collision | Character passes doors and corridors without snagging; walls/furniture block correctly | Revise collision proxies and threshold geometry |
| Navigation | Character and test NPC can traverse intended public paths | Revise navigation surfaces/obstacles |
| Visual quality | Materials, silhouette and lighting meet the approved premium stylized direction | Do not lower the target to fit a weak tool; change the art workflow |
| Android runtime | Stable scene with recorded frame-time/memory/thermal results | Reduce scope/LOD/material cost and retest; no unsupported performance claims |

A pilot is not passed by generating a GLB alone. All gates must have evidence.

## 7. Asset folder and provenance contract

Proposed production layout inside Language-world:

```text
assets/
  emerald-valley/
    buildings/
      PLA-002-cafe/
        source/
          cafe-shell.sculta
          dimensions.json
        procedural/
          cafe-structure.glb
          cafe-collision.glb
          geometry-report.json
        finishing/
          cafe-finished.glb
          textures/
        runtime/
          cafe-scene-assets/
        previews/
        validation/
          pilot-report.md
        manifest.json
    terrain/
    roads-and-bridges/
    vegetation/
    water/
    props/
    characters/
    audio/
```

This is a proposed layout, not a claim that these directories or assets already exist. The manifest must record:
- Semantic asset ID and canonical PLA/GEO/RTE parent IDs.
- Source script and generated-file hashes/versions.
- Tool names and pinned versions/commits.
- Unit scale, axes, pivot/origin and bounds.
- Render, collision, navigation and interaction references.
- Material/texture inventory and memory estimates.
- LOD tier, streaming cell and dependencies.
- Source URL, author, exact licence, attribution and modification rights.
- Validation state: untested, imported, geometry-checked, runtime-checked, Android-checked, approved.

No downloaded asset enters the project merely because it is free to download. Its licence and redistribution rights must be recorded.

## 8. Android performance and world-scale rules

The 2 km × 2 km world must not be a single always-loaded high-detail scene. Retain the dimensioned layout's provisional 250 m × 250 m streaming cells, 100–140 m high-detail active radius and medium/far detail bands as initial design targets, then adjust only from device measurements.

Production requirements:
- Near-field explorable buildings: full 3D, detailed collision and interaction anchors.
- Mid-field buildings and vegetation: reduced geometry/material cost, limited collision, simplified interiors or no interior load until entry.
- Far-field skyline and distant settlement: authored 2.5D/2D or low-cost 3D silhouettes.
- Interior content loads on entry and unloads or sleeps safely on exit.
- Use shared material atlases and instancing for repeated non-unique props where it improves measured performance.
- Keep render geometry and collision geometry separate.
- Avoid high-resolution textures on small objects; measure actual GPU memory.
- Use baked/static lighting where it preserves the art direction and reduces runtime cost; reserve dynamic lights for important focal effects.
- Water, foliage, shadows, transparency and post-processing require explicit device-tier budgets.

These are production rules and test hypotheses, not measured frame-rate claims.

## 9. Decisions deliberately left open

- Final runtime engine: still open until the same vertical slice is tested on the target Android device.
- Final terrain tool: Mesh Editor is a candidate for heightmap and sculpt work; large-world terrain workflow still needs a proof.
- Final texture painting tool: not selected.
- Final character/rig/animation pipeline: separate evaluation required.
- Final water shader, foliage rendering and weather/lighting stack: engine-dependent.
- Target FPS, memory ceiling, APK size and quality tiers: must be measured and approved against the actual device class.
- Whether Sculta is run through Termux npm/WASM, browser/WASM or a native Android binary: pending device test.

## 10. Immediate next work

1. Create and run a small Sculta test in Termux: box, shell, Boolean doorway, bevel, material, GLB export, lint and report.
2. Open that GLB in Mesh Editor on the phone; change one material and one mesh detail; export and reopen it.
3. Import the round-tripped GLB into a minimal Godot Android project.
4. Add a separate collision proxy and a controllable capsule.
5. Complete the PLA-002 Café pilot gates and record evidence.
6. Only then decide whether this pipeline is reliable enough to scale to the rest of Emerald Valley.

**Technical constraint discovered:** Sculta's published format matrix explicitly states that GLB image textures and existing UVs are dropped on import; skeletons, skin weights, morph targets and animations are also not preserved. Therefore Sculta must remain an upstream geometry stage, not a general-purpose round-trip editor. Mesh Editor or another verified finishing tool must own final texture/UV work after Sculta.

**Truthful status:** This document is a researched pipeline proposal. Sculta, Mesh Editor and Godot have not yet been installed, run together, or validated as a production workflow on the user's phone. No 3D asset or playable Emerald Valley build is claimed complete.
