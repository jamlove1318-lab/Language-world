# Engine Evaluation — Android-First Language-world

**Status:** Unity 6 + URP is the current product-owner-approved direction for the prototype and planned baseline; final production lock is conditional on Android proof  
**Date:** 2026-11-29  
**Decision rule:** Use Unity 6 Personal + URP for the first representative hybrid-rendering prototype. Do not claim production performance or final engine lock until the prototype passes on agreed physical Android devices.

## 1. Current direction

The product owner has agreed to proceed with the free Unity Personal edition initially and the Universal Render Pipeline (URP). The desired art direction is premium stylized, Android-first, with deliberate use of:
- 2D for distant scenery and selected fully illustrated experiences.
- 2.5D for semi-distant scenic approaches and limited-interaction compositions.
- Full 3D for nearby explorable locations, buildings, interiors, characters and objects where spatial interaction adds value.

Use one Unity project and one URP-based runtime, not separate application engines for each visual tier. The engine choice is a **provisional technical direction** for prototyping and architecture planning. The final production commitment remains gated by measured Android evidence.

Official Unity documentation confirms URP is a cross-platform rendering pipeline designed to scale from mobile to higher-end platforms and that URP is supported on Android. Android graphics APIs and feature support still vary by device and GPU. See [URP overview](https://docs.unity.com/en-us/engine/6000.0/manual/render-pipelines/universal-render-pipeline), [Android compatibility](https://docs.unity.com/en-us/engine/6000.7/manual/platform-specific/android/introducing/requirements-and-compatibility), and [URP performance guidance](https://docs.unity.com/en-us/engine/6000.0/manual/render-pipelines/universal-render-pipeline/introduction/configure-for-better-performance).

## 2. Why Unity 6 + URP is the working choice

- Broad Android build, profiling, animation, audio, UI, asset-import and production ecosystem.
- One rendering pipeline can support the project's mixed 2D/2.5D/3D presentation.
- URP is supported on Android; HDRP is not the intended Android path.
- It provides a practical route to create cinematic sequences and character performances while retaining mobile quality controls.
- The project can start with Unity Personal if the project remains eligible under current licensing terms.
- It aligns with the selected production direction without requiring reuse of the old GoPAL-AI pipeline.

This is a workflow and capability rationale, not a claim that Unity automatically outperforms Godot or Unreal on a specific phone.

## 3. Alternatives retained as contingency

### Godot
Open-source and viable for Android and stylized 2D/3D. Keep as the first alternative if Unity's licensing, workflow, package complexity, or measured performance becomes unacceptable.

### Unreal Engine
Strong cinematic and high-end character tooling, but the project must prove that its mobile workflow, package size, memory and thermal cost fit the target device class. Retain as a reference/contingency, not the default prototype path.

Do not build three full prototypes by default. First validate the chosen direction. Reopen comparison only if the Unity proof fails a material requirement or a new constraint justifies it.

## 4. Constraints and risks

- Unity editor/package versions and URP package compatibility must be pinned.
- Android graphics API, driver and device capability differences require a tested fallback matrix.
- Premium stylized visuals must be achieved through art direction and selective effects, not unrestricted real-time rendering.
- Asset Store and third-party packages require licence, provenance, maintenance and dependency review.
- Unity Personal eligibility and licensing terms must be rechecked before commercial release or when revenue/funding changes.
- Project must remain independent of GoPAL-AI code, assets, models, rigs, animations, scripts, exporters, validators and old pipeline contracts.

## 5. Required prototype

Use the dedicated [Android Hybrid Rendering Prototype](ANDROID_HYBRID_RENDERING_PROTOTYPE.md). It must include:
1. Distant 2D landscape with layered parallax.
2. Semi-distant 2.5D composition with selected 3D props/actors.
3. Nearby 3D exterior and explorable 3D interior.
4. Human character placeholder with movement, idle, gesture and expression staging.
5. Touch interaction and camera controls.
6. One short cinematic and transport/travel sequence.
7. Durable state, force-close/relaunch recovery and asset replacement.
8. Physical-device performance/thermal tests.

## 6. Android validation

Agree a minimum-supported and representative device class before performance budgets are frozen. Record exact device, SoC/GPU, RAM, OS, display, graphics API, Unity/URP versions and build settings.

Measure:
- Average, p95 and worst frame time; dropped frames and frame pacing.
- CPU/GPU and memory through repeated location transitions.
- Cold/warm start, load and streaming times.
- Shader compilation stutter and graphics-driver issues.
- Thermal and battery behaviour during 20–30 minutes of repeatable play.
- Package and content bundle size.
- Audio interruption, background/foreground recovery and save integrity.

Use physical devices and release-like builds. Unity's URP documentation specifically recommends profiling the impact of render path, memory features, shadows, lights, textures, cameras, MSAA and other rendering settings rather than assuming a universal configuration.

## 7. Decision status

**Current decision:** Unity 6 Personal + URP is the approved direction for the first prototype and the working architecture baseline.

**Not yet proven:** final device compatibility, sustained performance, memory/battery envelope, production asset pipeline, and final quality budgets.

**Production lock gate:** proceed with Unity as the production engine only after the representative prototype passes the agreed Android device and quality criteria. If it does not, revise the visual budget or reopen the engine decision with evidence.

## 8. References

- [Unity 6 URP documentation](https://docs.unity.com/en-us/engine/6000.0/manual/render-pipelines/universal-render-pipeline)
- [Unity Android requirements and compatibility](https://docs.unity.com/en-us/engine/6000.7/manual/platform-specific/android/introducing/requirements-and-compatibility)
- [URP performance configuration](https://docs.unity.com/en-us/engine/6000.0/manual/render-pipelines/universal-render-pipeline/introduction/configure-for-better-performance)
- [Unity render pipeline strategy for 2026](https://unity.com/topics/render-pipelines-strategy-for-2026)
- [Unity Personal](https://unity.com/products/unity-personal)

**Status:** Provisional engine direction recorded. Physical-device proof and final product-owner approval remain required before production lock.
