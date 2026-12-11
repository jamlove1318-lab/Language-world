# Emerald Valley — External Asset-First Library

**Branch:** emerald-valley-prototype  
**Status:** Download pipeline implemented; models are candidates pending rendered visual review.  
**Policy:** Prefer complete externally authored assets. Do not substitute primitive placeholders or hand-modelled buildings, roads, trees or water effects.

## Current downloaded set

| Source | Downloaded | Purpose | License |
|---|---:|---|---|
| Kenney City Kit Suburban | 21 complete building GLBs | Houses and low-rise buildings | CC0 1.0 |
| Kenney City Kit Roads | 18 road GLBs | Road straights, curves, junctions, crossings, bridge, roundabout and access pieces | CC0 1.0 |
| Mint | 9 complete static building GLBs | Coastal houses, homes, hospital, school, cinema, cafe and supermarket | CC0 1.0 per model page |
| Three.js r160 | Water.js + waternormals.jpg | Reflective ocean-water fallback | MIT |
| boona13 stylized water | WaterPlane + WaterMask + noise LUT + shader | Animated stylized water, shore foam, ripples and river/pond masks | MIT |

The downloader pins Kenney source revision 1dd8e932402deb82422920df2e7fd079391e55d3 and each Mint artifact ID. It records SHA-256 hashes, byte sizes and source URLs in asset-download-manifest.json at build time. Original Kenney pack license files are copied into their respective asset folders.

## Model details

- Kenney houses: approximately 770–2,062 triangles each; one primitive and one material.
- Kenney roads: approximately 36–1,636 triangles each; one primitive and one material.
- Mint buildings: approximately 18,934–19,884 triangles each; one primitive, one material and embedded textures; approximately 1.8–2.4 MB each.
- Water candidates include the upstream Three.js reflective water implementation and the boona13 stylized WaterPlane shader. The latter includes animated normals, reflections, shoreline foam and ripple support. Both are downloaded from pinned upstream sources; neither shader is written by GoPAL.

## Important production cautions

1. The Mint GLBs are static exterior meshes; do not assume they contain walkable interiors, functional doors, stairs or collision.
2. Kenney and Mint have different art directions. Do not mix them casually. Compare actual rendered results and select a coherent visual language for the whole region.
3. No asset is marked accepted just because it downloaded or passes a polygon-count check.
4. Preserve the canonical 56 place anchors, 16 landscape anchors and 23 routes. Asset selection must not rewrite the world plan.
5. Do not add buildings to the scene until region scale, geography and road hierarchy are planned.

## Run

bash tools/fetch-verified-world-assets.sh _site/test/assets/external

The Pages workflow runs this downloader automatically for preview builds, then bundles the upstream WaterPlane TypeScript into a browser-ready ES module with esbuild.
