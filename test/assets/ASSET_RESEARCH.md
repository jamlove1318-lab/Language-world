# Emerald Valley — Free asset research and quality gate

This file separates **assets already integrated into the preview** from **candidate sources still awaiting art-direction approval**. A free download is not automatically a good fit for Emerald Valley.

## Quality gate

An asset is accepted into the production library only when it passes:
1. Clear reusable license (prefer CC0 1.0; otherwise record exact attribution/share-alike requirements).
2. Actual source file and preview inspected; no placeholder, stolen game rip, or mismatched art style.
3. GLB/glTF preferred; embedded or correctly linked textures; known scale/pivot/forward axis.
4. Mobile suitability measured: triangle count, texture resolution, material count, draw calls, file size, LOD/collision strategy.
5. Replaceable semantic slot; no world coordinates, identity, collision contract or interaction logic baked into the mesh.
6. Art-direction fit: premium stylized coastal village, not generic suburban rows, FPS scenery, or unrelated fantasy clutter.

## Installed starter set

See `README.md` and `asset-catalog.json`. The 12 local GLBs are from Quaternius and Kenney under CC0 according to the source repository's per-pack attribution record. They remain temporary and are not the final high-fidelity architecture or character set.

## Preview-integrated asset candidates

### 1. Quaternius Medieval Village MegaKit Standard — modular architecture
- Original source: https://quaternius.itch.io/medieval-village-megakit
- GitHub Standard mirror: https://github.com/J-Ponzo/gltf-medieval-village-megakit
- Pinned fetch mirror: https://github.com/agentkaerf/FreeModels/tree/db3df04d1e4714298a09510b26fb6de6645138a2/Medieval%20Village%20MegaKit%5BStandard%5D
- License: CC0 1.0; Standard pack has a subset of the 300+ modular pieces, including exterior/interior wall modules, doors, windows, floors, roofs and stairs.
- Preview integration: four modular pieces are assembled into landmark exterior shells. The preview build fetches GLTF/BIN and referenced base-colour maps, then removes unused normal/roughness maps for a lighter browser prototype.
- Why it matters: replaces the repeated box-and-cone building silhouette with textured modular plaster, timber, window, door and tiled-roof construction.
- Caution: it is medieval/fantasy-flavoured. The current use is a **candidate visual language test**, not final approval. Do not let it redefine the documented village architecture, site footprints or building dimensions.

### 2. Quaternius Stylized Nature MegaKit Standard — richer foliage
- Original source: https://quaternius.itch.io/stylized-nature-megakit
- Pinned fetch mirror: https://github.com/agentkaerf/FreeModels/tree/db3df04d1e4714298a09510b26fb6de6645138a2/Stylized%20Nature%20MegaKit%5BStandard%5D
- License: CC0 1.0; Standard pack contains a subset of the 116 textured nature models.
- Preview integration: four tree variants, flowering bush, flower cluster, rock and tall grass. Base-colour maps are optimized to max 1024 px for the browser preview.
- Why it matters: more varied, textured foliage than the small starter set; supports the woodland, orchard, meadow and coastal transition.
- Caution: measure draw calls, overdraw, texture memory and LOD on actual Android devices before production approval.

## Other candidates still under review

### 3. Mint CC0 GLB architecture — individual detailed buildings
- Blue Seaside Cottage: https://mint.gg/free-3d-models/blue-seaside-cottage
- Thatched Roof Cottage: https://mint.gg/free-3d-models/thatched-roof-cottage
- CC0 1.0, self-contained GLB with embedded textures. Blue Seaside Cottage is listed at 19,428 triangles and 2.2 MB; Thatched Roof Cottage at 19,264 triangles and 3.4 MB.
- Why it matters: higher-detail single-piece exteriors for visual comparison and replaceable house shells.
- Caution: static exteriors, not furnished/walkable interiors. Candidates only; scale to documented footprints and keep collision/interior geometry separate.

### 4. Poly Haven — environment surfaces and scanned props
- Source: https://polyhaven.com/
- CC0, no paywall or signup; models, HDRIs and high-resolution scanned PBR materials.
- Why it matters: terrain rock, stone, timber, cliff, sand and ground materials.
- Caution: source textures can be 8K+. Use optimized 1K/2K mobile variants, mipmaps and material atlases.

### 5. Quaternius character pipeline — rigged human characters and motion
- Universal Base Characters: https://quaternius.com/packs/universalbasecharacters.html
- Universal Animation Library: https://quaternius.com/packs/universalanimationlibrary.html
- CC0 per pack; humanoid base rigs plus retarget-friendly animation.
- Why it matters: a consistent human skeleton and shared animation pipeline.
- Caution: inspect actual base/outfit quality and verify retargeting before replacing current stand-ins. Preserve the previously accepted character direction until a better candidate passes review.

## Current decision

- Downloaded and vendored: 12 starter GLBs in `test/assets/`.
- Preview build-time additions: 4 modular architecture models and 8 stylized nature models from the pinned Quaternius Standard packs.
- Character spawn positions remain separate in `test/data/character-spawn-slots.js`.
- Canonical metric place anchors remain separate in `test/data/place-anchors.js`.
- Canonical route waypoints now load from `test/data/route-network.js` (23 routes).
- Not approved as final: all village architecture, final Cassidy/resident character models, facial expressions, animation set, premium terrain materials, bespoke props, collision meshes and Android performance budgets.

Do not label the current preview assets as final or highest-fidelity. Continue searching and comparing until the architecture, environment and character assets meet the visual bar. Do not spend paid credits or add assets with unclear licensing.


## External asset-first pipeline — 2026-12-11

A reproducible build-time downloader now fetches original external models instead of replacing them with hand-built meshes. It pins source revisions / artifact IDs and writes a SHA-256 provenance manifest beside the downloaded files.

### Downloaded candidate libraries

- **Kenney City Kit Suburban (CC0):** 21 complete GLB building models (building-type-a through building-type-u). Measured at approximately 770–2,062 triangles each, one primitive and one material. Source bundle revision: petroulacl/fps-buildings-env-kit@1dd8e932402deb82422920df2e7fd079391e55d3. Original pack license files are fetched with the models.
- **Kenney City Kit Roads (CC0):** 18 GLB road pieces: straight, half-straight, bend, curve, intersection, crossroad, crossing, bridge, roundabout, end, side, side-entry/exit, driveways, split, slant and square. Approximately 36–1,636 triangles each. Same pinned source revision and original license file.
- **Mint CC0 building candidates:** Blue Seaside Cottage, Blue Suburban House, Three-Bedroom Bungalow, Modern Bungalow House, Hospital Building, Modern School Building, Movie Theater Building, Modern Coffee Shop and Supermarket Building. Each is a single embedded-texture GLB, approximately 18.9k–19.9k triangles, one primitive and one material. Each model has its own source page and pinned artifact ID recorded by the downloader. These are external downloadable candidates, not bespoke GoPAL models.
- **Water:** official Three.js r160 Water.js implementation and its example water-normal texture are downloaded from the Three.js project. The implementation is MIT-licensed. This is an animated reflective water material; it replaces the current flat-colour water treatment. The water surface still needs to follow the authored shore/waterway layout, but its appearance comes from the upstream water implementation rather than a hand-written shader.

### Important limits — not accepted as final yet

- Mint models are static single-mesh exterior assets. Their pages do not claim walkable/furnished interiors, working hinged doors, or collision meshes. Those need separate interior/collision systems or a suitable full building kit.
- Mint models have a more realistic look; Kenney is simpler stylized game art. They are both in the candidate library for comparison, not permission to mix them randomly. The final scene must settle on one coherent art direction.
- Download success, file size and triangle counts do not prove visual quality. Actual rendered models must be inspected at overview, street and close-up scales on Android before any asset is promoted to accepted production status.
- No new buildings or road pieces are placed in the world yet. This commit establishes a reproducible asset library and provenance first.

### Reproduction

Run: bash tools/fetch-verified-world-assets.sh _site/test/assets/external. The script downloads 39 Kenney models, 9 Mint CC0 building models, the official water implementation and water normal map, then writes asset-download-manifest.json with URLs, byte sizes and SHA-256 hashes.


## Primary art direction selected for implementation — Grab3D CC0 (2026-12-11)

The mixed Kenney/Mint candidate set is preserved for comparison but is no longer the primary source. A single cohesive stylized library from Grab3D is now the preferred source for Emerald Valley's buildings, roads, nature, terrain, harbor and beach.

- Source licence: CC0 1.0 per model, with no-login individual GLB downloads. Each selected model's original LICENSE.txt and manifest.json are fetched and retained.
- 64 selected model families: 20 buildings, 9 road pieces, 7 nature assets, 6 terrain/water models, 10 harbor assets, 6 beach assets and 6 static villager display meshes.
- 29 models also provide lightweight GLB LOD variants (1K textures / reduced triangles where the source offers them). The downloader preserves both full and light versions.
- Roads are complete modular meshes with asphalt markings, granite curbs and sidewalks; the road segment is tileable at real-world scale (10.0 × 11.8 m). The road network will be assembled from downloaded straight, curve, four-way, T-junction, crosswalk, dead-end and sidewalk assets.
- Water: the downloaded Ocean Wave Tile is a separate shoreline-detail asset. Animated water uses the upstream MIT-licensed boona13 WaterPlane shader, pinned to 97fb7ea3135362dbb1ba80cdfa8fb27ec8d0b159 and bundled unchanged for the browser preview.
- The six Cozy Villager models are static meshes, not rigged characters. Do not use them as moving NPCs. Keep the project's separately sourced rigged character assets for animated residents; Cassidy requires her own accepted character.
- Most building models are closed static exteriors. Interiors, collision and door interactions must be verified separately; the source manifest/notes must identify any movable parts before we claim an entrance works.
- Download/validation result from the test run: 64 models, 29 light LOD variants, 93 GLB files including LOD duplicates, approximately 169.3 MB source downloads plus metadata/licences/water source. Every GLB header, CC0 metadata and licence file was checked; the water bundle passed esbuild and Node syntax validation.
- These are the primary asset candidates, not visually accepted final placements. The model gallery at preview/rebuild/assets.html renders the actual downloaded GLBs. Visual fit in the full world still requires inspection.

Reproduce with: bash tools/fetch-grab3d-world-assets.sh _site/test/assets/grab3d.
