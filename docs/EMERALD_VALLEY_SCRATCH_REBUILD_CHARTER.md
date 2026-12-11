# Emerald Valley — Scratch Rebuild Production Charter

**Status:** Rebuild started; no visual stage is accepted yet.  
**Target branch:** `emerald-valley-prototype` only.  
**Quality bar:** a coherent, breathtaking explorable world — never a collection of 3D objects.

## Non-negotiable principles

1. Build the landform as one continuous geographic composition before placing buildings, trees, props or characters.
2. Use authored terrain forms and natural transitions: connected mountain systems, foothills, valley floor, watershed, river, estuary, headlands, coves, beaches and open sea.
3. Design the coastline as an irregular continuous boundary. Never represent the ocean, beach or harbour as visible rectangular slabs.
4. Establish a strong large-scale composition and readable silhouettes from the first overview. Protect negative space and real distances between districts.
5. Use consistent art direction across terrain, architecture, vegetation, water, materials, lighting and atmosphere.
6. Place architecture in response to topography, access, views, sunlight and neighbourhood character. No generic repeated building shells as final art.
7. Use verified, appropriately licensed high-quality assets as ingredients, not as a substitute for composition or art direction.
8. Design for landscape 360-degree exploration, with mobile performance budgets and a separate portrait learning interface.
9. Preserve the canonical planning data unless an explicit, verified redesign requires a change: 56 place anchors, 16 landscape anchors and 23 route definitions.
10. Keep useful previous work available in an archive. Do not silently destroy planning, asset provenance, tests or reusable systems.

## Visual acceptance gates

A stage is **implemented** only when its code/assets exist. It is **technically verified** only after relevant runtime/tests pass. It is **visually verified** only after the actual rendered preview is inspected at overview, mid-distance and close-up scales on a mobile-sized viewport. It is **accepted** only after it meets the intended visual bar.

No stage may be called complete based only on source-code inspection or a successful build.

## Production sequence

### 0 — Reference preservation and inventory
Archive the old prototype. Inventory canonical anchors, route data, asset files, licenses, and reusable technical systems.

### 1 — Landscape composition and terrain
Create the complete natural geography first. Establish mountain silhouettes, valley form, watershed, river basin, estuary, coast, beach, headlands, ocean horizon, and atmospheric depth. No buildings or decorative clutter in the first landscape review.

### 2 — Hydrology and natural transitions
Shape river banks, waterfalls, wetlands, estuary mixing zone, coastal shallows, coves, dunes and seabed transitions as connected forms.

### 3 — Village masterplan
Fit districts, streets, open spaces, sightlines and neighbourhoods into the geography. Keep the village, beach and harbour distinct and spatially believable.

### 4 — Architecture and vegetation
Create a consistent architectural language and habitat-based planting. Distinct landmarks; no generic one-room interior reused everywhere.

### 5 — Life, lighting and exploration
Add residents, boats, ambient life, day/night, seasons, weather, interiors, doors, stairs, collision and interactions.

### 6 — Quality validation
Inspect real rendered output at multiple scales and orientations, check performance on mobile, verify preserved locations/routes, and record remaining defects. Only then consider acceptance.

## Explicitly rejected shortcuts

- Stretched spheres standing in for mountain ranges.
- Flat rectangular water slabs or box-shaped coastlines.
- A flat sand rectangle pretending to be a beach.
- Random scatter or evenly spaced tree grids as landscape design.
- Primitive box-and-cone buildings presented as finished architecture.
- One generic interior for every public building.
- Calling a stage complete because it compiles or loads.
