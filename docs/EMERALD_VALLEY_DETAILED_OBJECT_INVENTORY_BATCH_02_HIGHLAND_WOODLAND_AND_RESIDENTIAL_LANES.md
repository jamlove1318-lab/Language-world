# Emerald Valley — Detailed Object Inventory, Batch 02: Highland, Woodland and Residential Lanes

**Status:** object-level authoring proposal; not implementation-approved.  
**Coverage:** PLA-011 through PLA-019. Learner plots PLA-020–022 are deliberately reserved for a separate ownership/build-system inventory.  
**Authority:** Canonical Place Register; Place Dossiers Volume 2; Interactive Objects and Physical Environment Blueprint; Route Segment and Access-Class Register; scenic anchor register.  
**Boundary:** semantic object IDs and interaction contracts only. No surveyed transforms, final dimensions, certified accessibility, asset selection or release safety claims.

## 1. Shared authoring rules

Each production instance must have a stable object ID, parent PLA ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

Residential access must remain visibly tiered: public street/path, shared space, invited threshold and private interior. A visible door/window does not grant entry or observation rights. Residents are not permanently stationed at home. No learner chore, ownership gate or hidden visit score is created by these objects.

Outdoor route objects must not imply that a slope, bank, trail or water edge is safe merely because it is rendered. Exact route grade, edge protection, surface, drainage and accessibility require final geometry and qualified review.

## 2. PLA-011 — Brookside Stream Path

**Purpose:** everyday public walking corridor beside the freshwater stream; nature observation without making the bank a play surface.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA011-PATH-01 | Path surface, T0 | Public walkable corridor; collision follows surveyed path edge | Wet/dry and seasonal material response | Continuous route; no deceptive walkable texture |
| PLA011-EDGE-01 | Path/bank transition, T0 | Clear boundary between path and unstable bank | No climb or water-entry action | Edge legible in daylight, rain and low light |
| PLA011-WATER-01 | Stream surface, T1 | Non-walkable; water collision/interaction only if separately approved | Flow, ripple and rainfall state | No accidental walkable water plane |
| PLA011-VEG-01 | Bank vegetation, T1 | Habitat setback; trunks/solid shrubs collide, soft foliage may be non-blocking | Wind and season response | Does not hide hazards or block route |
| PLA011-SEAT-01 | Optional rest seat, T2 | Public path-side pad outside clear width | Sit/stand/leave | Approach, turning and companion clearance |
| PLA011-SIGN-01 | Nature/wayfinding marker, T2 | Public-facing; post/base collision only | Read approved route and ecological information | No invented water-quality or wildlife claims |
| PLA011-LIGHT-01 | Path lighting, T1 | Public route edge | Night state with low ecological spill | No dark gaps or habitat overlighting |
| PLA011-DRAIN-01 | Drainage/culvert visual, T0/T1 | Engineering asset; no interaction | Rain-flow response from environment state | Does not imply safe flood access |

**Required composition:** path remains the primary route; water and bank are observed from safe positions. Quiet walking is valid without a resident encounter or lesson.

## 3. PLA-012 — Highland Edge Homes

**Purpose:** slope-responsive residential fabric with varied homes and a clear public-to-private gradient.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA012-HOUSE-01 | Distinct home shell, T0/T1 | Private building envelope; wall/roof collision matches visible geometry | Window/light state only from approved household simulation | No cloned façade row; no interior visibility leak |
| PLA012-DOOR-01 | Private entrance, T0/T2 | Private threshold; closed by default | Knock/visit only when invitation is granted | No entry from proximity or generic open action |
| PLA012-WINDOW-01 | Window/curtain, T0/T1 | Private interior occluded | Exterior light/curtain state without revealing private activity | No camera peeking or see-through LOD |
| PLA012-STOOP-01 | Front step/landing, T0 | Household threshold; safe approach pending grade review | No compulsory interaction | Avoid abrupt collision steps |
| PLA012-BOUNDARY-01 | Gate/fence/hedge, T0 | Access boundary; collision matches intended barrier | Gate state only if public/shared access is explicitly authored | No walk-through fence or misleading shortcut |
| PLA012-PLANT-01 | Household planting, T1 | Private or semi-private; no learner access by default | Seasonal growth/wind | Avoid blocking public path or sightlines |
| PLA012-LAMP-01 | Exterior household light, T1 | Private frontage | Household day/night state | Do not illuminate private rooms unnaturally |
| PLA012-RETAIN-01 | Slope retaining/terrace element, T0 | Structural terrain edge; collision and fall boundary follow final geometry | Rain/erosion visual response only when approved | Requires terrain and safety review; not climbable by default |

**Required composition:** homes step with the hillside in varied, believable clusters. No final building count, household assignment or exact slope is asserted here.

## 4. PLA-013 — Highland Edge Trailhead

**Purpose:** clear public trail decision point and route information, not a mandatory adventure gate.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA013-MAP-01 | Trail map board, T2 | Public approach with readable standing/accessible viewing position | Read only approved route data | Map matches route register and current closures |
| PLA013-SIGN-01 | Directional signpost, T2 | Public; no route obstruction | Choose/view destinations | Never point to unapproved or private route |
| PLA013-MARK-01 | Trail marker set, T0/T1 | Along authorized route only | Reflect official route identity and closure state | Consistent IDs, no false reassurance |
| PLA013-GATE-01 | Optional managed access gate, T2/T5 | Only if route authority requires it; not assumed | Open/closed state controlled by route operations | Never invent a gate or block public access without approval |
| PLA013-SEAT-01 | Trail rest seat, T2 | Public level pad; clear path bypass | Sit/leave | Rest point before route commitment |
| PLA013-WATER-01 | Optional drinking-water point, T2 | Include only if verified service is approved | Operates only with authoritative availability/maintenance state | Do not imply potable water without verification |
| PLA013-SHELTER-01 | Weather shelter candidate, T0/T2 | Include only if terrain, ownership and safety plan support it | Shelter access; no guaranteed protection claims before review | Wind/rain/lightning safety review |
| PLA013-LIGHT-01 | Trailhead lighting, T1 | Public arrival zone | Night operation per route policy | No invitation to enter a closed trail |

**Required composition:** the map and signs reflect the 22-corridor route authority; temporary closures must be visible and consistent across signs and navigation.

## 5. PLA-014 — Lower Woodland Lookout

**Purpose:** small nature viewpoint distinct from the larger Highridge Valley and Ocean Crown overlooks.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA014-VIEW-01 | Primary woodland view anchor, T2 | Camera target from a safe standing area | Optional look/orient; camera remains user-controlled | Woodland canopy/valley composition without edge approach |
| PLA014-SEAT-01 | Optional rest seat, T2 | Set back from slope/edge; clear approach | Sit/stand/leave | Stable pad and safe exit |
| PLA014-RAIL-01 | Guarding candidate, T0 | Only where final hazard assessment requires it | No climb action | Do not assume rail is sufficient safety measure |
| PLA014-ORIENT-01 | Small orientation marker, T2 | Public-facing, unobtrusive | Read place/direction | No duplicate map hub |
| PLA014-TREE-01 | Woodland tree cluster, T1 | Trunk collision, canopy LOD | Wind/season state | Preserve sightline and stable silhouettes |
| PLA014-GROUND-01 | Ground/leaf litter/rock surface, T0/T1 | Walkable only within surveyed safe footprint | Seasonal wetness/leaf state | No slippery visual cue mismatch |
| PLA014-QUIET-01 | Quiet audio anchor, T1 | No physical object required | Low-density forest ambience; quiet mode supported | No forced wildlife spawn or repeated voice |
| PLA014-LIGHT-01 | Minimal route light, T1 | Only where approved by ecology/night policy | Night visibility state | Avoid overlighting woodland habitat |

**Required composition:** a compact lower woodland pause, not a second scenic mega-landmark. No lesson, quiz, collection, reward, attendance or progression is attached.

## 6. PLA-015 — Cassidy's Home Enclave

**Purpose:** protected personal home domain for Cassidy, separate from learner-owned property and public village buildings.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA015-HOUSE-01 | Canonical home exterior, T0/T1 | Private building envelope | Exterior day/night state only; no learner ownership | Preserve established Cassidy home design; no canonical redesign by this inventory |
| PLA015-DOOR-01 | Private entrance threshold, T2 | Access only through explicit story/invitation permission | Knock/await/enter only after granted access | No automatic entry or permanent open-door state |
| PLA015-WINDOW-01 | Private window, T0/T1 | Interior occlusion is mandatory | Non-identifying light/curtain state | No spying, camera clipping or private scene disclosure |
| PLA015-BOUNDARY-01 | Enclave boundary, T0 | Clearly legible private-domain transition | Access state owned by Cassidy/story authority | Public path does not become a shortcut through the enclave |
| PLA015-PATH-01 | Approach path, T0 | Public/authorized segment only; private segment gated by permission | Route-valid approach and return | No teleportation or implied invitation |
| PLA015-GARDEN-01 | Home garden visible from exterior, T1 | Private or invited area only | Seasonal ambient state | Do not make garden objects public interactions |
| PLA015-LIGHT-01 | Exterior lighting, T1 | Home boundary | Cassidy/home schedule state | No always-on signal implying she is waiting |

**Required composition:** Cassidy's home remains her own place and life. The learner cannot purchase, relocate, assign residents to, or control this home. This batch does not author interior rooms or private possessions.

## 7. PLA-016 — Cassidy's Garden and Approach

**Purpose:** a distinct threshold and garden setting for approved visits, not an unrestricted public park.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA016-APPROACH-01 | Approach path, T0 | Public-to-private transition clearly marked | Route and permission state | No accidental access bypass |
| PLA016-GATE-01 | Garden gate/threshold, T2 | Private boundary | Invitation/story-controlled access | Closed means closed; no clipping |
| PLA016-PATH-01 | Garden path, T0 | Private/invited area | Walkable only after permission | Safe surface and clear route |
| PLA016-PLANT-01 | Garden planting, T1 | Private garden footprint | Seasonal growth, wind and rain | No learner harvesting/ownership without authored permission |
| PLA016-SEAT-01 | Garden seat candidate, T2 | Private/invited area | Sit/leave only while access is valid | Does not imply Cassidy is present |
| PLA016-WATER-01 | Optional garden water feature, T0/T1 | Include only if established in canonical design | Ambient state only | No invented feature; no water interaction unless authored |
| PLA016-LIGHT-01 | Garden path light, T1 | Private area | Day/night and weather state | Avoid always-lit garden or false availability signal |
| PLA016-VIEW-01 | Approach sightline anchor, T2 | Camera remains outside private boundary until invited | Look from authorized position | No camera peeking through boundary |

**Required composition:** the garden and approach feel personal and coherent with Cassidy's home, while respecting her autonomy. A visit is never compulsory; refusal or unavailability has no penalty.

## 8. PLA-017 — West Residential Lane Cluster A

**Purpose:** ordinary residential street fabric with varied frontage and no assumption that every house is interactive.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA017-HOUSE-01 | Varied home façade set, T0/T1 | Private envelope; varied collision shells | Exterior household state | No cloned façade repetition |
| PLA017-DOOR-01 | Private entrance, T0/T2 | Private threshold | Knock/visit after explicit permission | No unsolicited entry |
| PLA017-WINDOW-01 | Window/curtain set, T0/T1 | Interior occluded | Non-identifying exterior light | No privacy leak |
| PLA017-GATE-01 | Gate/fence/hedge, T0 | Boundary collision | Open only where access is explicitly shared | Barrier geometry matches art |
| PLA017-MAIL-01 | Mailbox cluster, T0 | Household property | No learner access to private mail | No names/address data exposed |
| PLA017-STREET-01 | Street paving/curb, T0 | Public walkable corridor | Weather response | Clear route and safe crossing |
| PLA017-LAMP-01 | Street light, T1 | Public route | Night state | No dark pocket or window glare |
| PLA017-PLANT-01 | Front garden/planter, T1 | Private/semi-private | Seasonal state | Does not obstruct public path |

**Required composition:** a recognisable lane with differing household signatures, quiet periods and believable frontage. No permanent crowd is required.

## 9. PLA-018 — West Residential Lane Cluster B

**Purpose:** a second residential cluster with a distinct street rhythm and transition to surrounding neighbourhoods, not a reskin of PLA-017.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA018-HOUSE-01 | Distinct home façade set, T0/T1 | Private envelope; varied footprints and rooflines | Household exterior state | Distinct composition from PLA-017 |
| PLA018-DOOR-01 | Private entrance, T0/T2 | Private threshold | Permission-based visit only | No proximity-triggered opening |
| PLA018-WINDOW-01 | Window/curtain set, T0/T1 | Private interior occluded | Non-identifying light state | Privacy under camera and LOD |
| PLA018-BOUNDARY-01 | Fence/hedge/low wall, T0 | Boundary collision where visually intended | No climb/shortcut | No collision mismatch |
| PLA018-POST-01 | Public wayfinding/post, T2 | Public lane edge | Read neighbourhood orientation | Accurate route names |
| PLA018-SEAT-01 | Optional shared rest point, T2 | Public/shared edge, not private frontage | Sit/leave | Does not narrow path |
| PLA018-PLANT-01 | Street tree/planting, T1 | Trunk/planter collision | Wind/season state | Sightline and route clearance |
| PLA018-LIGHT-01 | Street light, T1 | Public path | Night state | Even transition between clusters |

**Required composition:** cluster identity comes from layout, topography, frontage rhythm and planting—not a different colour applied to the same house kit.

## 10. PLA-019 — Shared Residential Green

**Purpose:** shared neighbourhood open space for rest and ordinary community life.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA019-LAWN-01 | Public/shared green surface, T0/T1 | Walkable only in approved lawn zones | Seasonal growth and weather | No hidden slope or collision traps |
| PLA019-PATH-01 | Shared path, T0 | Public/shared route; continuous | Wet/dry response | Connects surrounding lanes without cutting private plots |
| PLA019-BENCH-01 | Shared seat, T2 | Public; accessible approach and companion offset | Sit/stand/leave | No compulsory social interaction |
| PLA019-PLANT-01 | Tree/shrub planting, T1 | Trunks/solid planters collide | Wind/season response | Shade without blind corners |
| PLA019-PLAY-01 | Optional play kit, T2/T3 | Include only after safeguarding and safety review | Optional authored play; no learning gate | No unsafe climb/fall or supervision assumptions |
| PLA019-LIGHT-01 | Low-spill path light, T1 | Shared public route | Night state | Neighbour privacy and ecology respected |
| PLA019-WAYFIND-01 | Neighbourhood marker, T2 | Public-facing | Read orientation | No misleading private access |
| PLA019-EVENT-01 | Small temporary gathering kit, T0–T3 | Only in approved event footprint | Scheduled authored state; bypass remains open | No permanent crowd or route obstruction |
| PLA019-BIN-01 | Public amenity, T0 | Edge placement | No learner cleaning chore | Clear route and sightlines |

**Required composition:** quiet rest, play and neighbour activity can coexist without requiring any of them. The green must not become a compulsory quest or social hub.

## 11. Shared state, privacy and interaction rules

- A private door, gate, window or mailbox never becomes interactable merely because the learner approaches it.
- Invitation is explicit, scoped to the place/visit and revocable; it does not grant blanket access to a household or Cassidy's home.
- Resident presence is schedule- and route-aware. A façade light does not prove the resident is available.
- No private mail, interior contents, household routines or intimate facts are surfaced by ambient dialogue or generative AI.
- A resident social-presence slot does not change employment, household, specialist duties or story assignments.
- Nature objects do not create collection, harvesting, watering or maintenance chores unless a separate optional activity is authored and consent/access rules are clear.
- Scenic and residential leisure never silently counts as curriculum mastery.

## 12. Validation checklist

- [ ] Reconcile every proposed object with the full place dossier and route segment/access class.
- [ ] Assign exact transforms only after terrain and street blockout.
- [ ] Verify all collision proxies against visible geometry and avatar traversal.
- [ ] Survey path gradients, drainage, edge protection, accessible alternatives and night visibility.
- [ ] Validate public/shared/private/invited boundaries from all camera angles and LODs.
- [ ] Review Cassidy's home/garden access with the character/story authority; preserve established canon.
- [ ] Confirm no private information can leak through windows, mail, signs, ambient audio or generative dialogue.
- [ ] Define object state ownership and persistence without hidden chores or visit scores.
- [ ] Attach asset provenance/licences and replacement mappings.
- [ ] Test season/weather/lighting/LOD and profile on representative Android devices.
- [ ] Product-owner approval before implementation.

**Readiness:** nine place-level inventories are proposed. None of these objects is thereby sourced, placed, modelled, animated, collision-tested, accessibility-certified or implemented. Learner plot build objects remain a separate system and are not covered by this batch.
