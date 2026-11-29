# Android Hybrid Rendering Prototype — Unity 6 + URP

**Status:** Proposed proof plan — no implementation authorized  
**Purpose:** Validate the proposed Unity 6 + URP direction and hybrid 2D/2.5D/3D visual architecture on real Android hardware before production lock.

## 1. Decision being tested

The current product-owner direction is Unity 6 Personal with URP as the planned baseline. This prototype tests whether that direction can deliver the required stylized visual quality, touch experience, replaceable asset workflow, and sustained Android performance.

The prototype is not the full game, a production-ready architecture, or proof that every Android device can run the target quality.

## 2. Test device agreement

Before building, select:
- One minimum-supported Android device class and actual physical device.
- One representative/mainstream Android device.
- One stronger reference Android device if available.

Record exact model, SoC, GPU, RAM, Android version, display resolution, refresh rate, storage, graphics API, thermal state and battery condition. Do not infer the minimum device from the phone currently used for development without product-owner agreement.

## 3. Required scene set

### Scene A — Distant 2D
A premium stylized landscape with layered mountains/hills, sky, vegetation silhouettes, distant buildings and selective animation. Test parallax, camera bounds, compression, texture memory and readable composition.

### Scene B — Semi-distant 2.5D
A town/station approach using illustrated layers plus a small number of 3D props/characters/vehicles. Test camera movement, depth ordering, animation, limited interaction and transition into the 3D scene.

### Scene C — Nearby 3D exterior
A compact explorable outdoor location with a human placeholder character, navigation, touch camera, a few interactive objects, vegetation, lighting and environmental motion.

### Scene D — 3D interior
One small building interior with room transitions, occlusion, interaction anchors, audio identity and persistent object state.

### Scene E — Cinematic and travel
A short character reveal and a compact transport sequence with camera staging, actor animation, subtitles, audio, skip/replay, interruption and arrival handoff. This validates the cinematic production path, not final story content.

## 4. Asset replacement experiment

Use original proxy assets created specifically for this test. Give each a semantic ID and manifest. Replace at least one environment prop, one character visual/animation element, one illustration layer and one audio asset with revised versions. Gameplay/domain code must not depend on file names, prefab names or artist export folders.

Do not use GoPAL-AI assets, generated outputs, models, rigs, animations, scripts or pipeline tools.

## 5. Interaction and persistence

Demonstrate:
- Touch navigation and accessible alternative controls.
- Object inspection and one state-changing interaction.
- Character greeting/gesture and movement.
- One simple activity interaction.
- Save, background, force-close, relaunch and verify recovery.
- Failed/missing asset fallback.
- Scene unload/reload without losing authoritative state.

## 6. Measurement protocol

For each device and quality profile, capture:
- Average, p95 and worst frame time; dropped frames and frame pacing.
- CPU/GPU time and memory.
- Cold start, warm start, location load and transition times.
- Shader compilation and first-use stutter.
- Thermal and battery change over 20–30 minutes of repeatable use.
- Package size and content bundle size.
- Crash/driver issues, background/foreground recovery and save integrity.

Run repeatable scripted paths and record Unity version, URP/package versions, build configuration, graphics API and settings. Test release-like builds, not Editor-only performance.

## 7. Quality profiles

Create Performance, Balanced and High profiles. Do not choose numerical budgets until the target device class and product expectations are agreed. The team must propose budgets, run the prototype, and have the product owner approve the final thresholds.

All profiles must preserve essential interactions, clues, captions, character readability and learning content.

## 8. Pass/fail review

The proof passes only if:
- All five scene types are demonstrated on physical Android devices.
- Tier transitions are visually coherent.
- Touch controls are usable and accessible.
- Character animation and object interaction are credible.
- Asset replacement works without gameplay/domain rewrites.
- Save/recovery works after interruption.
- Performance and thermal results meet approved budgets.
- The workflow is reproducible and documented.
- No legacy pipeline dependency exists.

If the proof fails, adjust visual budgets, simplify selected scenes, compare an alternative engine, or revise the technical direction. Do not hide a failure by testing only a stronger phone.

## 9. Required output

Publish:
- Reproducible prototype project and build instructions.
- Device/test matrix and raw measurement summaries.
- Visual comparison captures for each tier/profile.
- Asset manifest and replacement demonstration.
- Known limitations and risks.
- Updated Engine Evaluation and Architecture Decision Record.
- Explicit recommendation to proceed, revise, or reopen engine selection.

**Status:** This is a future validation plan. Creating this document does not authorize implementation.
