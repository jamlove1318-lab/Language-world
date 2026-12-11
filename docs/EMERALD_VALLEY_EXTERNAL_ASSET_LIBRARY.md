# Emerald Valley — External Asset-First Library

**Branch:** emerald-valley-prototype  
**Primary source:** Grab3D's cohesive stylized CC0 library  
**Status:** 64 model families downloaded; 29 lightweight LOD variants downloaded; water shader source pinned and bundled. Actual in-world visual quality is still pending review.  
**Policy:** Prefer complete externally authored assets. Do not hand-model placeholder houses, roads, trees, harbor props, beach props or water shaders.

## Primary downloaded library

The selected assets come from one coherent stylized art family, avoiding the earlier mismatch between Kenney's simpler low-poly assets and Mint's more realistic generated buildings.

| Category | Models | Purpose |
|---|---:|---|
| Buildings | 20 | Houses, hospital, school, cinema, supermarket, mall, library, station, cafe, museum, church, watermill, bakery, flower shop, restaurant and lighthouse |
| Roads | 9 | Tileable road segment, straight tile, 90-degree curve, four-way intersection, T-junction, crosswalk, dead end, curb/sidewalk and curb ramp |
| Nature | 7 | Birch grove, spruce, autumn tree, birch tree, rock set, bush and cherry blossom |
| Terrain | 6 | Mountain range, cliff face, hill segment, cave entrance, ocean wave tile and lake plane |
| Harbor | 10 | Fishing pier, boathouse, dock bollard, fish-market stall, fishing hut, warehouse, rowboat, fishing cutter, crane and fish-drying rack |
| Beach | 6 | Sandcastle, beach chair, towel, lifeguard tower, beach bag and seashells |
| Characters | 6 | Baker, doctor, farmer, fisherman, teacher and shopkeeper static display models |
| **Total** | **64** | **93 GLB files including available LODs** |

### Mobile LOD and technical checks

- 64 full-quality GLBs plus 29 available lightweight GLB variants.
- Full-quality source models total approximately 136.9 MB; lightweight variants add approximately 32.4 MB. These are source-library candidates for region streaming, not a single initial mobile download.
- The downloaded model set contains approximately 1.78 million triangles across all 93 files, including duplicate full/light LOD variants. This is an asset-library count, not the number of triangles to render at once.
- Each model is checked against its per-model CC0-1.0 metadata and original LICENSE.txt. The downloader stores the original manifest, license, source URL, file size and SHA-256 hash.
- Roads are actual modular assets with curbs and sidewalks, not flat strips drawn by GoPAL. The Road Segment is 10.0 × 11.8 m, tileable, with a dashed centre line, granite curbs and concrete sidewalks.
- The water effect is the external MIT-licensed boona13 WaterPlane shader, pinned to revision 97fb7ea3135362dbb1ba80cdfa8fb27ec8d0b159. It is bundled from upstream TypeScript with esbuild; GoPAL does not author the shader. The downloaded Ocean Wave Tile is a separate shoreline-detail model.

## Important limits

1. Most downloaded building models are closed static exteriors. Do not assume walkable/furnished interiors, collision meshes or working doors unless the individual source manifest/notes identify movable parts. Interior scenes and collision must be handled separately using suitable downloaded modular interior assets and the app's interaction system.
2. The six Cozy Villager GLBs in this batch are static meshes, not rigged/animated characters. They are not approved for moving residents. The project keeps its separately sourced rigged character assets for animated NPC work; Cassidy will need her own accepted character.
3. The source library has a cohesive stylized look, but the actual models must still be reviewed in the Emerald Valley scene at overview, street and close-up distances. A successful download or a good polygon budget does not equal visual acceptance.
4. The 64 assets are candidates for the world, not an instruction to place all of them. Select assets by the canonical 56 place anchors, 16 landscape anchors and 23 routes. Keep the harbor separate from the beach.
5. Do not use the old Kenney/Mint candidate mixture in the world by default. Its downloader and research are preserved for comparison, but the current build uses Grab3D as the primary coherent family.

## Reproduction

Run:

```bash
bash tools/fetch-grab3d-world-assets.sh _site/test/assets/grab3d
npx --yes esbuild@0.24.2 _site/test/assets/grab3d/water-source/WaterPlane.ts --bundle --format=esm --platform=browser --external:three --outfile=_site/test/assets/grab3d/water-source/water-plane.js
```

The Pages workflow performs both steps automatically. The generated asset-manifest.json contains per-model CC0 provenance, file hashes, full/light LOD sizes, triangle counts, texture resolutions and model metadata.
