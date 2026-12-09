# Emerald Valley — Godot Android comparison slice

**Status:** First disposable greybox implementation on `emerald-valley-prototype`.  
**Engine decision:** NOT made. Godot is only the first comparison candidate; this folder can be discarded if the measured comparison favours another engine.

## What is in this first build

- A 2 km × 2 km world footprint using the blueprint's north-west origin and metre scale.
- A detailed central village blockout around PLA-001, with the square, café, market hall, bakery, general shop, community room and varied small homes.
- Pedestrian-first lane placeholders, planted spaces, a water reserve and a southern coastal reserve.
- Basic solid ground/building collision proxies.
- A free landscape camera with touch-drag look and keyboard movement for editor testing.
- A mobile-compatible Godot Compatibility renderer setting.

## Coordinate convention

- X = east, Z = south, Y = up.
- Atlas coordinate × 2 = metres.
- Prototype origin is centred on the blueprint world centre (1000 m east, 1000 m south) to keep the camera and local geometry numerically stable.
- The detailed slice is intentionally partial. It is not the complete 56-place village and is not visually approved art.

## Run

Open this folder as a Godot 4 project and run `scenes/main.tscn`. For Android device testing, export a debug APK from Godot's Android export workflow after installing the matching Android build templates and SDK/JDK dependencies.

## Next implementation gates

1. Replace primitive blockout forms with selected, license-verified temporary models while preserving semantic IDs.
2. Build continuous terrain, stream banks, bridge, route splines and shoreline from the atlas.
3. Add a first-person/third-person learner controller and a walkable café interior with door, floor, wall and furniture collision layers.
4. Add resident/character placeholder animation only after a compatible licensed model and rig are verified.
5. Profile a release-like Android build on the actual target phone before selecting an engine.

No main-branch files are touched by this prototype.
