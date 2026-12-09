# Emerald Valley — Detailed Object Inventory, Batch 03: Garden, Orchard and Sanctuary

**Status:** detailed semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-023 Garden/Orchard Lanes; PLA-024 Community Orchard; PLA-025 Nursery/Greenhouse Cluster; PLA-026 Garden Sanctuary.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volume 4; Natural World and Ecology; Residential and Housing Masterplan; Place Activity and Interaction; Living Calendar and Place Operations; route access-class register; Object and Physical Environment Blueprint.  
**Boundary:** stable logical object IDs and behavioural contracts only. Exact species, final transforms, quantities, dimensions, horticultural advice, asset choices, water engineering, route grades and accessibility certification are not asserted.

## 1. Inventory contract

Every production object instance must record: stable object ID, parent PLA ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static/non-interactive; T1 ambient state/animation; T2 explicit inspect/use interaction; T3 bounded activity; T4 curriculum activity only when separately authored and assessed; T5 staff/operations/restricted. A prop's presence does not make it a learning activity.

No object in this batch creates mandatory watering, pruning, harvesting, cleanup, collection, attendance, points grinding or visit streaks. Accessibility, safe circulation, ecological protection and essential public information are baseline responsibilities, not paid upgrades.

## 2. PLA-023 — Garden/Orchard Lanes

**Identity:** inhabited residential fabric where homes, small gardens, productive edges and shared routes meet. It is not one giant farm or a public garden where every household plot is accessible.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA023-STREET-01 | Lane surface and curb, T0 | Public walkable corridor; collision follows final surveyed street edges | Wet/dry, seasonal debris and lighting response | Continuous route; no deceptive walkable texture |
| PLA023-HOUSE-01 | Varied residential shell set, T0/T1 | Private envelope; wall/roof collision matches visible geometry | Exterior day/night state only | Distinct footprints, rooflines and frontage rhythm; no cloned row |
| PLA023-DOOR-01 | Household entrance, T0/T2 | Private threshold; closed by default | Knock/visit only with explicit permission | No proximity-triggered entry |
| PLA023-WINDOW-01 | Window/curtain set, T0/T1 | Private interiors occluded | Non-identifying exterior light/curtain state | No camera peeking or private-life reveal |
| PLA023-GARDEN-01 | Household garden boundary and planting, T0/T1 | Private/semi-private; public route remains outside | Seasonal growth/wind state; no learner harvesting by default | Boundary legible and no path obstruction |
| PLA023-ORCHARD-TREE-01 | Occasional lane fruit-tree cluster, T1 | Public/shared planting only where mapped; trunk collision | Seasonal canopy/flower/fruit visual phases | Do not confuse ornamental/lane trees with community orchard harvest |
| PLA023-WALL-01 | Low wall/fence/hedge, T0 | Boundary collision matches visible form | Gate state only if explicitly shared | No walk-through barriers or implied shortcut |
| PLA023-SEAT-01 | Optional public/shared seat, T2 | Public edge outside clear route; not against private windows | Sit/stand/leave | Approach, turning and companion clearance |
| PLA023-WAYFIND-01 | Neighbourhood sign, T2 | Public-facing; post/base collision only | Read approved destination info | Route names and direction agree with route register |
| PLA023-LIGHT-01 | Street/path lighting, T1 | Public route illumination; private windows protected | Time/weather state | Night readability without window glare or ecological overlighting |
| PLA023-DRAIN-01 | Drain/channel/soakaway visual, T0/T1 | Engineering feature; not a traversable shortcut | Rain response from environmental state | Drainage continuity and no misleading flood-safety claim |

**Required composition:** a lived-in residential district with small productive edges, not a uniform garden theme park. Household planting is not automatically community property or an interactive gardening task.

## 3. PLA-024 — Community Orchard

**Identity:** shared, community-managed productive landscape. Keep it distinct from private household gardens (PLA-023), nursery production/retail (PLA-025) and quiet sanctuary planting (PLA-026).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA024-ENTRY-01 | Public orchard entrance/threshold, T2 | Public entry only at approved access point; clear accessible approach | Read orchard orientation and access rules | Entrance connects to verified public route |
| PLA024-PATH-01 | Orchard path network, T0 | Public walkable paths; separate maintenance access where needed | Wet/dry and seasonal surface response | Continuous loops/return routes; no dead-end trap |
| PLA024-TREE-01 | Orchard tree family, T1 | Planted terrain; trunk/root collision and canopy LOD | Authored phenology states only after species/calendar review | Species and timing grounded in approved ecology |
| PLA024-BLOSSOM-01 | Blossom/fruit canopy state, T1 | Attached to approved tree asset | Seasonal transition controlled by orchard calendar | No random fruiting or invented harvest windows |
| PLA024-GROUND-01 | Orchard understory, T0/T1 | Walkable only in designated zones; habitat patches protected | Seasonal growth/moisture state | Distinguish maintained paths from habitat |
| PLA024-SEAT-01 | Public rest seat, T2 | Stable pad outside path clear width | Sit/leave | Accessible approach and companion spacing |
| PLA024-GATHER-01 | Small gathering/interpretation pad, T2/T3 | Public shared space; no blocking service route | Optional scheduled gathering only | Gathering can be absent; no crowd required |
| PLA024-INFO-01 | Orchard interpretation board, T2 | Public-facing | Display approved plant/ecology information with provenance | No unverified species, toxicity, medicinal or food-safety claims |
| PLA024-TOOLSTORE-01 | Maintenance store, T5 | Staff-only, locked/restricted collision | Inventory/state controlled by operations | No learner entry or tool pickup by default |
| PLA024-WATER-01 | Irrigation/water infrastructure, T5/T1 | Restricted engineering footprint; protected collision | Irrigation state controlled by approved operations model | No user-operated valve or water-use claim without design |
| PLA024-COMPOST-01 | Compost/organic matter station, T1/T2 | Staff/shared controlled area, not in main path | Visual decomposition state; interaction only if a safe authored activity exists | Hygiene, access and environmental review |
| PLA024-BOUNDARY-01 | Habitat/harvest boundary markers, T0/T2 | Mark protected vs public/harvest zones | Read approved access and seasonal restrictions | Clear and consistent with ecology authority |
| PLA024-WEATHER-01 | Seasonal response set, T1 | Environment state, not a separate physical interaction | Wind/rain/season transitions | No destructive random loss or mandatory attendance |

**Governance contract:** public observation is always allowed on open routes. Harvest, distribution, maintenance and specialist access require separately approved governance. Do not imply that every tree is harvestable or that learner action changes community supply.

**Required composition:** irregular tree groupings, clear paths, varied canopy, a modest shared gathering point and habitat patches. Avoid identical rows, collectible fruit spawns or per-fruit physics.

## 4. PLA-025 — Nursery / Greenhouse Cluster

**Identity:** a working horticultural service where plants are propagated and cared for. It is not a second orchard, a generic shop or an ungrounded tropical glass palace.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA025-GREENHOUSE-01 | Greenhouse shell/module, T0/T1 | Structural envelope; glass/frames have accurate collision and occlusion | Light/condensation state within approved climate model | Avoid excessive transparent overdraw and interior visibility leaks |
| PLA025-DOOR-01 | Public/customer entrance, T2 | Public threshold only during approved open state | Enter/exit and honest closed state | Clear accessible threshold |
| PLA025-STAFF-DOOR-01 | Staff/service threshold, T5 | Restricted; collision/access gate | Staff-only operation | No learner shortcut into work/storage |
| PLA025-BED-01 | Propagation/growing bed, T0/T1 | Staff or supervised public boundary; soil/bench collision | Plant growth stages from approved catalogue | No arbitrary plant species or growth rates |
| PLA025-PLANT-01 | Plant display/stock family, T1/T2 | Customer area only; stable placement | Inspect approved plant profile; no unverified advice | Clear distinction between display and stock availability |
| PLA025-POT-01 | Pot/container family, T0/T1 | Physical collision where solid; no loose per-pot physics | Visual stock state | Bounded variants and LOD |
| PLA025-WORKBENCH-01 | Potting/work surface, T2/T5 | Staff side or supervised demo position | Activity only if a defined safe procedure and state owner exist | No unsupervised tool/chemical use |
| PLA025-SHADE-01 | Shade/ventilation device, T1/T5 | Structural/service zone | Automated climate response or staff-only control | Climate parameters reviewed; no false control |
| PLA025-WATER-01 | Irrigation/hose system, T1/T5 | Staff-only and kept outside accessible circulation | Controlled watering state; no learner chore | No hose trip hazards or unapproved water interaction |
| PLA025-LABEL-01 | Plant label/information card, T2 | Customer-readable | Approved name/care data only | Advice has source/review status; no toxicity/medicinal claims without authority |
| PLA025-COUNTER-01 | Service counter, T2/T3 | Public customer side; staff side restricted | Ask for guidance/order; transaction only after confirmed service | No fabricated stock, price or order status |
| PLA025-QUEUE-01 | Customer waiting cue, T0 | Public edge without narrowing path | Orientation only | Clear door and accessible turning |
| PLA025-STORAGE-01 | Restricted supplies/storage, T5 | Staff-only; opaque/occluded where needed | Operations state only | No learner access to chemicals/tools |
| PLA025-DRAIN-01 | Floor drainage and wet-zone marking, T0/T1 | Non-interactive engineering feature | Wet/dry visual state | No slippery appearance mismatch or standing-water trap |
| PLA025-EXTERIOR-01 | Outdoor nursery beds and frontage planting, T1 | Public/customer vs staff boundary clearly marked | Seasonal plant state | Does not spill into pedestrian route |

**Climate and safety contract:** no specific temperature, humidity, species, plant toxicity, edible status or care instruction is invented by this inventory. Any displayed guidance must come from reviewed authored data. If reliable data is absent, characters say they do not know.

**Required composition:** visible working growing environment, public service frontage, bounded staff work zone and climate-plausible planting. On Android, use a small number of grouped growth states and careful glass transparency.

## 5. PLA-026 — Garden Sanctuary

**Identity:** quiet public garden for slow exploration, rest and nature observation. It is not a productivity space, mandatory learning venue, spiritual institution or event plaza by default.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA026-ENTRY-01 | Public entrance/threshold, T2 | Public approach and clear orientation | Read basic place/access information | No confusing or hidden entrance |
| PLA026-PATH-01 | Garden path network, T0 | Walkable only within surveyed route; step-free/lower-gradient options planned | Weather/season surface response | Legible loops, safe exits and accessible alternatives |
| PLA026-GARDENROOM-01 | Garden-room/planting composition, T1 | Public garden zones; protected habitat boundary where required | Seasonal growth and wind state | Distinct visual rooms without maze-like navigation |
| PLA026-PLANT-01 | Planting palette family, T1 | Grounded in ecology review; no unsupported species claim | Seasonal phases from approved calendar | Habitat and climate plausibility |
| PLA026-SEAT-01 | Quiet rest seat, T2 | Stable pad outside circulation and sensitive planting | Sit/stand/leave | Accessible approach and no forced companion |
| PLA026-ACCESS-01 | Step-free/low-gradient route cues, T0/T2 | Public route network; actual geometry governs | Optional route orientation | Never claim accessibility before measured review |
| PLA026-WATER-01 | Optional water feature, T0/T1 | Include only if approved by hydrology, maintenance and safety design | Ambient flow state only | Omit entirely if not justified; no invented water feature |
| PLA026-EDGE-01 | Habitat/quiet-zone boundary, T0/T2 | Protect sensitive planting and private/staff areas | Read access guidance | Boundary visible without intrusive fencing everywhere |
| PLA026-INFO-01 | Subtle interpretation marker, T2 | Public-facing, optional | Read approved nature information | No compulsory reading or lore dump |
| PLA026-LIGHT-01 | Low-spill route light, T1 | Only on approved routes and locations | Night state per ecology policy | No overlighting wildlife habitat |
| PLA026-SOUND-01 | Quiet soundscape anchor, T1 | Logical audio zone, not necessarily visible prop | Layered ambience; quiet mode suppresses/reduces sound | No repeated voice lines, loud loops or forced wildlife |
| PLA026-VIEW-01 | Framed garden view/camera anchor, T2 | Camera target from safe public path/seat | User-controlled look assist | No camera through walls, into private spaces or beyond world boundary |
| PLA026-EVENT-01 | Optional seasonal micro-event footprint, T0/T3 | Only in pre-approved open area; quiet bypass retained | Scheduled and optional; no unique essential reward | Sanctuary remains calm when event absent |

**Required composition:** several coherent garden rooms with varied shade, planting, seating and sightlines. The learner can simply walk, sit, listen and leave. No prompts or companions are required.

## 6. Cross-place object/state contracts

### 6.1 Plant and seasonal state
- Plant assets use a reviewed species/asset key and authored phenology profile; do not derive exact real-world growth timing from broad season labels.
- Group state changes by meaningful plant cluster rather than simulating every leaf, flower or fruit.
- Wind, rain, temperature and season visuals are presentation inputs, not proof of ecological survival or horticultural advice.
- A season transition cannot destroy learner progress, close essential learning or create an attendance penalty.
- Private household gardens, community orchard, commercial nursery and sanctuary planting use separate ownership/access and state authority.

### 6.2 Water and maintenance
- Irrigation, drainage, greenhouse climate, tools and storage are operations/staff systems unless an explicit safe supervised activity is later authored.
- Water features are optional and must be justified by hydrology, maintenance, accessibility and safety.
- Do not turn ordinary presence into watering, pruning, harvesting, composting or cleanup chores.
- Never invent potable water, edible plant, toxicity, medicinal or safety information.

### 6.3 Boundaries and privacy
- Public lanes, customer areas, shared orchard paths, protected habitat, staff-only growing areas, private home gardens and sanctuary quiet zones must be visually and physically distinct.
- A sign or gate state must agree with the authoritative route/access system.
- Residents may appear in authored activities but are not permanent attendants. No character is assigned an occupation by the presence of a tool or workbench.
- Generative dialogue may explain only approved public facts and resident knowledge; it cannot fabricate plant science, household ownership or private details.

### 6.4 Learning and leisure
- Optional plant/garden language activities must be separately authored, objective-linked and assessed.
- Passive observation, sitting, walking and ambient exposure are leisure, not mastery evidence.
- No essential curriculum content is locked behind orchard events, plant purchases, garden upgrades or resident attendance.

## 7. Required validation before production

- [ ] Reconcile every object ID against the full dossier and 55-place canonical register.
- [ ] Approve climate, species, habitat and seasonal phenology with ecological review.
- [ ] Decide orchard governance, harvest permissions, nursery services and operational role ownership.
- [ ] Survey terrain, path grades, drainage, accessible alternatives and safe route round trips.
- [ ] Assign exact transforms, dimensions, collision proxies and interaction volumes in blockout.
- [ ] Confirm public/shared/private/staff/protected access classes against all route segments.
- [ ] Review plant information for accuracy, toxicity/edibility boundaries and cultural suitability.
- [ ] Define water, greenhouse climate and maintenance state owners; avoid unsupported service claims.
- [ ] Attach free/licensed asset provenance and replacement mappings.
- [ ] Test seasonal/weather/lighting/LOD and glass transparency on representative Android devices.
- [ ] Product-owner approval before implementation.

**Readiness:** four place-level object inventories are drafted. This does not mean any object is sourced, placed, modelled, animated, collision-tested, ecologically approved, accessibility-certified or implemented. Learner-owned plots remain a separate upcoming system and are not included in this batch.
