# Emerald Valley — World Scale and Streaming Contract

**Prototype branch:** emerald-valley-prototype  
**Survey source:** original 2,000 m × 2,000 m authored anchor plan  
**Runtime region:** 4,000 m × 4,000 m, with a 200 m outer margin (4,400 m terrain extent)

## Why the scale changed

The first render used the survey coordinates directly as a 2 km square. That made the whole region read like a small isolated diorama and left too little breathing room between residential clusters, public districts, coast, harbor and scenic areas.

The authored survey remains canonical and unchanged. A reversible runtime transform expands all surveyed anchor positions and terrain geography by 2× around the centre:

- Survey centre (1,000, 1,000) maps to world (0, 0).
- Survey corners (0, 0) and (2,000, 2,000) map to (-2,000, -2,000) and (2,000, 2,000).
- The runtime terrain extent is 4,400 m, leaving a 200 m margin around the 4 km region.
- All 56 place anchors, 16 landscape anchors and 23 routes keep their original source coordinates. The transform is applied at runtime; generated anchor files are not hand-edited.

## What does not scale

The transform expands the distance between places, not the physical size of their assets:

- House/building footprints remain their authored metre dimensions.
- Road widths, sidewalks, paths, bridges and pier dimensions remain real-world metres.
- The road network's 23 canonical route definitions remain unchanged; route atlas coordinates are converted through the 2 m atlas scale and then into world coordinates.
- Waterway centre-lines and natural landforms expand with the region; their physical channel widths can be tuned separately.

This gives the village districts and scenic places more breathing room without making every building twice as large.

## Mobile streaming plan

- World chunk size: 512 m.
- 4,400 m terrain extent: 9 × 9 logical chunks.
- Only nearby chunks should load detailed buildings, road modules, NPCs and interactive props.
- Distant mountains, coast and skyline use low-detail silhouettes and lightweight LODs.
- Full-quality and lightweight downloaded GLBs are retained as source LOD pairs where Grab3D provides them.

## Validation

preview/rebuild/world-transform.mjs owns the transform. Tests verify centre/corner mapping, exact inverse mapping, route-atlas conversion, the 4 km dimensions and the 9 × 9 chunk count. Terrain regression tests verify that the ridge, shoulders, brook, river, estuary and harbor remain connected after expansion.

The 4 km scale is a layout foundation, not visual acceptance. The new full render still needs Android landscape inspection before we accept the geography or begin mass placement.
