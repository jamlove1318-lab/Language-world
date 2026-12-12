# Emerald Valley — Full-World Prototype (prototype branch)

**Canonical branch:** `emerald-valley-prototype`  
**World envelope:** 10,000 m × 10,000 m (100 km²)  
**World envelope:** 2,000 m × 2,000 m (4 km² planning footprint)  
**Design registry:** 56 candidate places, 16 macro-landscape anchors, 23 route corridors  
**Runtime:** Three.js browser prototype; not the production Android client

## What this prototype is

This branch carries the complete canonical Emerald Valley planning envelope into one continuous, freely explorable browser scene. It is not a village-only slice. The map uses the authored place, landscape and route registries and retains the coastal, harbour, estuary, river, woodland, orchard, highland and culture-quarter geography.

The canonical world envelope is 10 km × 10 km (100 km²). The existing authored settlement, terrain features, routes and landmark footprints have been repositioned across the expanded coordinate grid while keeping building and path dimensions at their authored real-world sizes. The 100 km² envelope is a planning and exploration space; it does not imply every square metre already has final art or bespoke activities.

## Included in this pass

- Continuous 2 km × 2 km terrain with the northern ridge, western/eastern uplands, garden plateau, village terrace, Brookside water corridor, riverwalk, estuary, protected harbour, sheltered bay and coastal headland.
- All 23 authored route corridors rendered from the route network data.
- A complete world atlas generated from all 56 canonical place anchors, with coordinates and waypoint travel.
- Third-person learner avatar and free movement using keyboard or an on-screen analog joystick; drag to orbit the camera; optional aerial overview of the entire valley.
- Cassidy can be asked to walk alongside the learner, then asked to wait again.
- Building-footprint collision plus explicit river, estuary, harbour, spring-pool and sea boundaries.
- Distinct first-pass interiors for cinema, café/bakery, school, hospital, mall/market, library/museum, station/terminal and theatre.
- Personal cinema video selection from the current device. Playback uses a local object URL in the browser; the video is not uploaded by this prototype.
- Existing Cassidy welcome flow, environment mood controls, place-specific landmark data, replaceable CC0 environment/character assets and the original baseline archive remain in the branch.

## Controls

- **WASD / arrow keys:** move.
- **On-screen direction pad:** move on mobile.
- **Drag:** orbit the third-person camera.
- **E:** interact with a nearby place or leave an interior.
- **World atlas:** browse all 56 place anchors and set a waypoint.
- **Aerial view:** switch between ground exploration and a full-valley overview.
- **Day / night:** cycle the current visual atmosphere.
- **Cinema:** enter Emerald Cinema, choose a local video, and play it in the personal-theatre overlay.

For the intended experience, open the preview on a phone in landscape orientation.

## Important implementation boundaries

This is a substantial whole-world prototype, not a claim that all 56 places have final production assets or fully authored gameplay. Some candidate places are represented by spatial anchors and first-pass interaction descriptions; the current preview still uses procedural geometry and temporary CC0 asset candidates. Several interiors are first-pass room layouts rather than final place-specific building plans.

Collision is a prototype approximation. It includes building footprints and major water boundaries, but it is not yet a complete mesh-accurate physics, cliff-safety, vehicle, swimming, NPC pathfinding or accessibility implementation. Route centerlines are visualized from the canonical data; grades, widths, crossings and accessible alternatives have not been surveyed or certified.

The personal cinema is local-device playback only. No selected video is uploaded, transmitted to residents, analyzed, transcribed, scored or stored as learning memory.

## Validation status

The GitHub Pages workflow validates JavaScript syntax, terrain/world-transform regression tests and the pinned asset build before deployment. The 10 km coordinate transform has been applied to the canonical place, landscape and route registries. A successful workflow does not replace real-device visual, frame-time, memory, thermal, touch-control, accessibility or full collision testing.

## Preserved references

- `preview/baseline-2026-12-10.html` — preserved earlier scene baseline.
- `preview/archive/first-prototype-2026-12-11.html` — preserved earlier first exploration prototype.
- `preview/archive/gemini-emerald-valley-reference-2026-12-11.html` — complete user-supplied Gemini HTML reference, preserved unchanged.
- `preview/index.html` — active whole-world prototype entry point.
- `test/data/place-anchors.js`, `landscape-anchors.js`, `route-network.js` — canonical spatial data sources.
