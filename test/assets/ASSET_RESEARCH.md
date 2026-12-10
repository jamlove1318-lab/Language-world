# Emerald Valley — Free asset research and quality gate

This file separates **assets already downloaded** from **candidate sources not yet approved**. A free download is not automatically a good fit for Emerald Valley.

## Quality gate

An asset is accepted into the production library only when it passes:
1. Clear reusable license (prefer CC0 1.0; otherwise record exact attribution/share-alike requirements).
2. Actual source file and preview inspected; no placeholder, stolen game rip, or mismatched art style.
3. GLB/glTF preferred; embedded or correctly linked textures; known scale/pivot/forward axis.
4. Mobile suitability measured: triangle count, texture resolution, material count, draw calls, file size, LOD/collision strategy.
5. Replaceable semantic slot; no world coordinates, identity, collision contract or interaction logic baked into the mesh.
6. Art-direction fit: premium stylized coastal village, not generic suburban rows, FPS scenery, or unrelated fantasy clutter.

## Installed starter set

See `README.md` and `asset-catalog.json`. The 12 local GLBs are from Quaternius and Kenney, under CC0 according to the source repository's per-pack attribution record. They are intentionally temporary and are not the final high-fidelity architecture or character set.

## Strong free candidates still under review

### 1. Quaternius Medieval Village MegaKit — modular architecture
- Source: https://quaternius.itch.io/medieval-village-megakit
- GitHub Standard-format mirror: https://github.com/J-Ponzo/gltf-medieval-village-megakit
- CC0 1.0; 300+ modular pieces in the full pack, including exterior/interior wall modules, doors, windows, floors, roofs and stairs; glTF/FBX/OBJ.
- Why it matters: modular walls and interior/exterior construction can support replaceable building shells and walkable interiors rather than one-piece house props.
- Caution: it is a medieval/fantasy-flavoured kit and the GitHub mirror contains only a subset. Use only components that fit the authored warm plaster/stone/timber village language. It must not redefine any building footprint or place anchor. Standard pack is large, so inspect and optimize before importing to Android.

### 2. Mint CC0 GLB architecture — individual detailed buildings
- Blue Seaside Cottage: https://mint.gg/free-3d-models/blue-seaside-cottage
- Thatched Roof Cottage: https://mint.gg/free-3d-models/thatched-roof-cottage
- CC0 1.0, self-contained GLB with embedded textures. Blue Seaside Cottage is listed at 19,428 triangles and 2.2 MB; Thatched Roof Cottage at 19,264 triangles and 3.4 MB.
- Why it matters: higher-detail single-piece exteriors for visual comparison and replaceable house shells.
- Caution: these are static exteriors, not furnished/walkable interiors. They are candidates, not installed assets. Scale to documented footprints and keep collision/interior geometry separate.

### 3. Poly Haven — high-fidelity environment surfaces and scanned props
- Source: https://polyhaven.com/
- CC0, no paywall or signup; photoreal 3D models, HDRIs and high-resolution scanned PBR materials.
- Why it matters: strong candidates for terrain rock, stone, timber, cliff, sand and ground materials when a realistic-stylized surface treatment is needed.
- Caution: source textures can be very large (8K+). Use optimized 1K/2K mobile variants, mipmaps and material atlases; do not stream desktop-resolution assets into the Android scene.

### 4. Quaternius character pipeline — rigged human characters and motion
- Universal Base Characters: https://quaternius.com/packs/universalbasecharacters.html
- Universal Animation Library: https://quaternius.com/packs/universalanimationlibrary.html
- CC0 per pack; humanoid base rigs plus a retarget-friendly animation library.
- Why it matters: a consistent human skeleton and shared animation pipeline is preferable to many unrelated NPC rigs.
- Caution: confirm that each selected base model/outfit is suitable for ordinary village residents, and verify retargeting before replacing the current stand-ins.

### 5. Free animation research
- KayKit Character Animations archive: https://github.com/MightyBubble/Ludots-Assets
- Quaternius animation tooling: https://github.com/NafisRayan/Animate-Rigged-Humanoid-No-Blender
- These are pipeline candidates only. Check the exact pack/rig license and skeleton compatibility before use.

## Current decision

- Downloaded: 12 CC0 GLBs listed in the local asset catalog.
- Integrated in the browser preview: trees, rocks, bushes, flowers, benches, human stand-ins, fishing boat, sailboat and cargo ship.
- Character spawn positions: stored separately in `test/data/character-spawn-slots.js` and anchored to canonical PLA IDs.
- Canonical metric place anchors: generated from the existing dimensioned specification in `test/data/place-anchors.js`.
- Not yet approved: final village architecture, final Cassidy/resident character models, facial expressions, animation set, premium terrain material library and final collision meshes.

Do not label the current starter models as final or highest-fidelity. Continue searching until the architecture and character assets meet the visual bar. Do not spend paid credits or add assets with unclear licensing.
