# Emerald Valley — Godot Android comparison slice

**Status:** Ongoing disposable blockout on `emerald-valley-prototype`.  
**Engine decision:** NOT made. Godot is a comparison candidate only; no production commitment is implied.

## Implemented in this branch

- A continuous 2 km × 2 km terrain mesh and static collision surface.
- A central village blockout with the square, café, market hall, bakery, general shop, community room and varied homes.
- A first walkable café shell with a real entrance gap, a glazed wall aperture, floor collision, counter and seating placeholders.
- A connected freshwater channel proxy following the northern watershed → Brookside → lower river/estuary → harbour direction.
- A separate sheltered public bay, beach strip, quiet shoreline and coastal headland proxy.
- A public quay, passenger terminal, visually marked restricted cargo dock and a replaceable placeholder boat.
- A Brookside bridge proxy, initial pedestrian lanes and planted spaces.
- A landscape free camera with touch-drag look and keyboard movement.
- Mobile Compatibility renderer configuration.

## Coordinate contract

The source atlas is north-west-origin, 0–1000 units, with 1 atlas unit = 2 metres. This prototype recentres the 2 km envelope at the scene origin:

- local X = (atlas X × 2) − 1000; positive east.
- local Z = (atlas Y × 2) − 1000; positive south.
- local Y = elevation; sea level is the design datum.

The place anchor identifies the approach/cluster, not automatically the building centre. The prototype is still a rough interpretation of the authored dimensioned plans; it must be reconciled against all detailed site envelopes before claiming placement approval.

## Run and test

Open this folder as a Godot 4 project and run `scenes/main.tscn`. Android export requires the matching Godot export templates and Android SDK/JDK setup.

**Not yet verified:** this repository-writing environment cannot launch Godot or export an APK, so the scene has not yet passed a Godot parser run, device test, visual review or performance profile. Please treat the geometry as an implementation draft until it is opened and run.

## Next work

1. Validate script parsing and scene startup in Godot 4; fix any runtime issues before adding complexity.
2. Reconcile every building and water body against the dimensioned layout, including exact approach anchors and terrain elevations.
3. Add a ground-based learner controller with a 0.9 m diameter × 1.8 m capsule, camera collision, touch movement controls and safe boundaries.
4. Finish café interior room program, interactive door/roof visibility and object interaction anchors.
5. Add terrain refinement, riverbanks, spline paths, safe shoreline transitions, harbour water depth cues and restricted-zone bypasses.
6. Replace primitives with individually inspected, license-verified temporary assets, preserving semantic IDs and source records.
7. Export and profile on the target Android phone before making an engine decision.

No main-branch files are changed by this prototype.
