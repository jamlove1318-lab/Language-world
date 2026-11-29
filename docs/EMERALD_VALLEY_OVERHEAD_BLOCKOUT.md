# Emerald Valley Overhead Blockout
## Draft 0.1 — Relative geography and circulation

**Status:** Working spatial blockout for review. Not approved canon, not to scale, and not a coordinate-ready Unity terrain plan.

**Purpose:** Translate the Master Geography proposal into a more explicit overhead arrangement, with district relationships, river logic, route hierarchy, reserved space and spatial validation questions.

**Parent document:** [Emerald Valley Master Geography](EMERALD_VALLEY_MASTER_GEOGRAPHY.md)

---

## 1. Design intent

Emerald Valley should read as one elongated, irregular valley with a broad central/southern basin and a narrower wooded northern end. The central settlement is an anchor, not the whole world. The learner should be able to leave the village, follow the river, climb toward the forest, visit Cassidy, return home and reach the station without feeling they are moving between unrelated game levels.

Avoid perfect symmetry, circular theme-park zoning, a square board layout or equal-sized districts arranged around a hub. The terrain and river should determine the final geometry.

## 2. Overhead relationship diagram

North is at the top. This diagram expresses relative relationships only. It is not a scale drawing.

```text
                         NORTH
             HIGH RIDGE / DISTANT MOUNTAIN LINE
        ______________________________________________
       /                                              \
      /       FOREST EDGE & EMERALD RISE               \
     /   woodland trails • stream sources • lookout    \
    /             |                     \               \
   /       CASSIDY'S LANE                 \ RIVER HEAD    \
  /   Cassidy's house • gardens            \             \
 /          |                                \            \
|           |          VILLAGE SQUARE         |           |
|           +------ bakery / café / market ---+           |
|                    library / noticeboard    |           |
|                         |                    |           |
|                 CENTRAL STREET               |           |
|                         |             RIVER & GARDENS    |
|       HOME MEADOW        |           riverbank paths      |
|   learner home + plots  |           gardens • bridges    |
|          |              |                    |           |
|          +------ SOUTHERN GREEN LOOP --------+           |
|                                     \                   |
|                              STATION QUARTER             |
|                          forecourt • station • platforms |
|                                      |                  |
|                    OPEN VALLEY / FUTURE EXPANSION        |
|                 meadows • reserved district corridors   |
 \                                                        /
  \___________ SOUTHERN VALLEY OPENING __________________/
                         SOUTH
```

**Important correction to test during blockout:** the river should pass beside the central settlement, not run directly through the Village Square or cut off the station. The drawing is a relationship diagram, not a literal river alignment. The river may bend and change sides locally if the terrain pass produces a more convincing landscape.

## 3. Suggested spatial proportions

Do not lock world-unit dimensions yet. Use these proportions as an initial composition guide for a greybox:

- Central settlement and its immediate approach routes: approximately one quarter of the playable valley footprint.
- Home Meadow and residential connections: approximately one sixth.
- River corridor and gardens: approximately one sixth.
- Forest paths, lower woodland slopes and nearby clearings: approximately one fifth.
- Station approach and transport area: approximately one tenth.
- Open meadows and protected/reserved expansion areas: the remaining area.

These are rough visual-planning proportions, not measured land allocations. Protected nature and expansion reserves must not be treated as spare buildable land.

## 4. River and terrain blockout

### 4.1 Proposed flow

Use the north/north-west highlands as the general source region. Small streams descend through the forested slopes and combine into a main river. The main river then follows the eastern side of the central settlement and continues toward the south-east/southern valley opening.

### 4.2 Required geographical logic

- Water flows downhill and has a visible drainage destination.
- The river has a coherent channel, banks and floodplain.
- Buildings and essential roads sit outside unsuitable flood-prone terrain.
- Footpaths follow the banks where safe and accessible.
- Bridges cross at locations where paths naturally meet.
- Tributaries join the main river rather than appearing as disconnected decorative blue strips.
- Waterfalls, ponds and cascades require a plausible elevation/source relationship.
- The river must not create an accidental barrier between core districts.

### 4.3 Initial crossing proposal

1. **Village Bridge:** a reliable main crossing connecting the central settlement to the River Gardens and the eastern approach.
2. **Garden Footbridge:** a smaller pedestrian crossing away from the square, creating an optional loop through the gardens.

The crossings should not be placed at arbitrary equal intervals. Their exact positions depend on river bends, bank height, route destinations and camera views.

## 5. District anchors and adjacency

| District | Relative position | Must connect to | Should feel like |
|---|---|---|---|
| Forest Edge & Emerald Rise | North / north-west | Cassidy's Lane trailhead and a village route | Elevated, wooded, quieter, exploratory |
| Cassidy's Lane | North-west of square | Village Square and designated forest path | Intimate, residential, welcoming |
| Village Square | Central terrace | Home Meadow, Cassidy's Lane, River Gardens, Station route | Social, legible, active |
| River & Gardens | East / south-east | Square, bridge routes and station-side path | Open, natural, calming |
| Home Meadow | South-west | Square and southern green loop | Personal, safe, residential |
| Station Quarter | East / south-east | Square and southern/eastern approach | Purposeful, connected, transitional |
| Open Valley / Expansion | South and south-east | Southern loop and future corridors | Spacious, natural, intentionally unfinished |

## 6. Road and path hierarchy

### 6.1 Primary circulation

A legible main pedestrian route should connect:
**Home Meadow → Village Square → River Gardens → Station Quarter.**

The primary route may branch around the square rather than forcing every learner through a single narrow street. It should be wide enough for comfortable character movement, accessibility alternatives, residents and future activity.

### 6.2 Secondary circulation

- Village Square ↔ Cassidy's Lane.
- Cassidy's Lane ↔ Forest Edge trailhead.
- Village Square ↔ bakery, café, market and library entrances.
- Village Square ↔ Village Bridge ↔ River Gardens.
- Home Meadow ↔ southern green loop.
- River Gardens ↔ Station Quarter.
- Station Quarter ↔ reserved southern/eastern expansion corridor.

### 6.3 Optional loops

**Woodland loop:** Village Square → Cassidy's Lane → forest trail → lookout/clearing → return by a different safe route.

**Waterside loop:** Village Square → Village Bridge → River Gardens → Garden Footbridge → return along the opposite bank.

**Community loop:** Home Meadow → Village Square → public buildings → river crossing → return toward Home Meadow.

Loops should be genuinely navigable and not rely on invisible teleportation. If a path is closed or only scenic, communicate that clearly through level design.

## 7. Building and plot placement zones

The blockout should reserve zones before detailed buildings are modelled:

- Cassidy's Lane: Cassidy's protected home footprint and a small number of authored neighbour plots.
- Village Square: civic/public building footprints and open pedestrian plaza.
- Home Meadow: learner starter plot and a limited set of future personal plots.
- River Gardens: public landscape and designated activity footprints; no arbitrary house plots on sensitive banks.
- Station Quarter: station footprint, forecourt, platform and safe circulation envelope.
- Forest Edge: protected natural area with only authored clearings and walkable trails.
- Open Valley: protected future district corridors and selected future development zones.

Every footprint needs space for exterior circulation, accessible entrance approaches, camera positioning, emergency/return paths where relevant and any required building-service or loading space. Do not place a plot merely because a patch of terrain looks empty.

## 8. Landmarks and sightline tests

Candidate landmark hierarchy:
- **Primary:** central Village Square feature; station silhouette; distinctive northern ridge/lookout.
- **Secondary:** Village Bridge; Cassidy's Lane landmark tree/garden feature; a recognizable river bend.
- **Local:** bakery frontage, library entrance, garden pavilion or other useful building-level cues.

Test whether the learner can:
- Identify the square from the Home Meadow approach.
- Recognize the station direction from at least one central route.
- Locate the river from the square without needing a map marker.
- Recognize Cassidy's Lane from its approach.
- Understand which trail leads toward the northern highlands.
- Return home using environmental cues.

Avoid placing all landmarks at the same height or making every building compete for skyline attention.

## 9. Greybox validation sequence

Build a rough, untextured blockout in this order:

1. Outer valley boundary and distant ridge silhouettes.
2. Terrain elevation bands and main slopes.
3. Main river, streams, banks and floodplain.
4. Central settlement terrace.
5. District footprint zones.
6. Primary road and pedestrian route network.
7. Bridge locations and approaches.
8. Major landmark volumes and sightline tests.
9. Cassidy's home, learner starter plot and station footprint placeholders.
10. Public building footprints and protected nature boundaries.
11. Test loops, route lengths, camera movement and accessibility.
12. Only after review, refine scale, coordinates, modular kits and art detail.

Do not use final art to disguise unresolved geography. Greybox geometry must be understandable and navigable before visual polish.

## 10. Validation scenarios

Run these with a controllable character, not only a top-down camera:

- Start at the learner home and reach the Village Square without confusing turns.
- Reach Cassidy's home and return to the square using a recognizable route.
- Walk from the square to the river and cross at the intended bridge.
- Complete the waterside loop without hitting a blocked or implausible path.
- Reach the station from the square and identify the station entrance and platform approach.
- Walk toward the forest lookout and return safely.
- Test all essential routes with accessible movement alternatives.
- Inspect key buildings from multiple angles and test their actual door/interior commitments.
- Confirm the river, hills and buildings do not create camera clipping or confusing occlusion.
- Test on representative Android devices for frame rate, memory, loading and thermal behaviour.

## 11. Decisions still open

- Actual outer boundary and final playable footprint.
- Exact elevation, slope, river alignment and stream geometry.
- Exact road and path widths, route lengths and world-unit scale.
- Bridge placement and structural design.
- District boundary curves and building footprint coordinates.
- Exact number and size of personal plots.
- Which buildings are fully enterable in the first release.
- Whether the southern valley should open toward a coastline, another river basin or a more enclosed meadow region.
- Camera sightline and performance results from the playable blockout.

## 12. Approval gate

This overhead blockout is a proposal to make geography discussion concrete. It is not approved for production.

The next geography review should answer:
1. Does the broad valley shape feel right?
2. Is the river route and its relationship to the settlement convincing?
3. Are the districts in the right relative positions?
4. Does the main route network feel natural and easy to understand?
5. Is there enough room for personal homes, protected nature and future expansion?
6. Does the arrangement support the physical exploration and learning approach?

Only after those questions are resolved should the team assign final coordinates and detailed dimensions.
