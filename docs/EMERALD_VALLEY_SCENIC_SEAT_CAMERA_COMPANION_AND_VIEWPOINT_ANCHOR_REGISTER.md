# Emerald Valley — Scenic Seat, Camera, Companion and Viewpoint Anchor Register

**Status:** detailed design proposal; not surveyed, engineered, accessibility-certified or implementation-approved.  
**Scope:** PLA-054 Highridge Valley Overlook and PLA-055 Ocean Crown Overlook, with shared rules for future scenic destinations.  
**Coordinate convention:** inherits the relative 0–1000 atlas. All positions below are named logical anchors within each place, not world-space transforms, metres, final headings or terrain measurements.

## 1. Experience contract

These destinations exist for rest, scenery, quiet company and unstructured leisure. The default experience is complete without a task. No language prompt, lesson, quiz, vocabulary objective, assessment, collection, reward, chore, attendance, streak, progression gate or monetised interaction may be attached to the viewpoints or their seats.

The learner may arrive, pause, look, listen, move to another safe viewpoint and leave. Remaining still is valid. Leaving immediately is valid. Solitude is a first-class state, not an empty or failed scene.

## 2. Stable anchor naming

Anchor IDs are semantic and persistent. They identify intended functions, not final transforms. If terrain changes, preserve the ID and update its placement record with a change note; do not silently reuse an ID for a different function.

### PLA-054 — Highridge Valley Overlook

| Anchor ID | Function | View / placement intent | Interaction and safety contract |
|---|---|---|---|
| HVO-VIEW-01 | Primary valley panorama | Main inward-facing composition; village heart, river corridor and layered highlands readable together | Standing/slow-look camera; horizon and foreground framing must avoid clipping and unsafe edge approach |
| HVO-SEAT-01 | Primary solo rest seat | Oriented toward HVO-VIEW-01, set back from the exposed edge | Sit/stand/leave; seat footprint and approach clearance validated on final terrain |
| HVO-SEAT-02 | Accessible rest position | Stable level-area candidate near the primary view, not a narrow seat-only destination | Wheelchair/standing companion position with clear turning and passing space; certification remains open |
| HVO-COMP-01 | Optional companion position | Adjacent but not overlapping HVO-SEAT-01; preserves view and personal space | Used only after invitation acceptance; no forced proximity or automatic seating |
| HVO-VIEW-02 | Secondary valley angle | Alternate composition toward the river/green corridor, not a duplicate camera pose | Reachable through a safe public circulation loop; no cliff-edge camera placement |
| HVO-QUIET-01 | Quiet listening/rest zone | Low-interruption position away from the principal arrival point | Ambient audio may be reduced; no compulsory dialogue, prompts or crowd spawning |

**Composition priorities:** a layered foreground (grasses, rock or low planting), mid-ground settlement/river/gardens, and distant highland silhouette. Do not obscure the valley with oversized props, dense foliage or UI. The exact focal landmarks must be reconciled with final terrain and sightline tests.

### PLA-055 — Ocean Crown Overlook

| Anchor ID | Function | View / placement intent | Interaction and safety contract |
|---|---|---|---|
| OCO-VIEW-01 | Primary ocean panorama | Outward-facing sea and horizon composition, with coastline legible but harbour operations not presented as the beach | Standing/slow-look camera; edge-safe camera volume and occlusion checks required |
| OCO-SEAT-01 | Primary solo rest seat | Faces OCO-VIEW-01, set back from exposed coastal edge | Sit/stand/leave; weather exposure and surface stability reviewed |
| OCO-SEAT-02 | Accessible rest position | Candidate level landing with a view corridor | Wheelchair/standing alternative; route grade, turning and surface require validation |
| OCO-COMP-01 | Optional companion position | Beside, not on top of, the primary seat footprint | Invitation-only presence; respect distance and character autonomy |
| OCO-VIEW-02 | Coastline/shore angle | Secondary view along the coast, distinct from PLA-049 Headland Viewpoint | Public-route access only; must not intrude into habitat or restricted harbour areas |
| OCO-QUIET-01 | Quiet listening/rest zone | Sheltered candidate away from the busiest arrival path | Wind and sea ambience can be heard without forcing dialogue or social activity |

**Composition priorities:** open water and readable horizon first; coastal geology and vegetation frame rather than dominate. Keep the working docks (PLA-041), public harbour quay (PLA-039), public beach (PLA-046), existing headland viewpoint (PLA-049) and Ocean Crown (PLA-055) visually and functionally distinct.

## 3. Camera behaviour

1. Enter with a gentle, bounded orientation assist toward the primary view; never seize camera control for a long cinematic.
2. The player retains camera control. A dedicated look interaction may ease toward a view anchor and then release control.
3. Camera volumes must remain inside safe walkable bounds and avoid showing beyond-world voids, terrain seams, inaccessible backsides or private interiors.
4. Do not move the avatar toward an edge to improve framing. Camera placement must not imply a safe physical route where none exists.
5. Seat camera framing must support seated and standing viewpoints, different avatar heights and companion presence without clipping bodies, seat meshes or nearby props.
6. Avoid camera snapping between companions. If another character arrives, preserve the learner's current view unless the learner chooses to look.
7. Keep horizon, waterline and distant landmarks stable under LOD transitions; use authored transition bands and test on Android.
8. Final headings, field of view, camera offsets, collision volumes and occlusion parameters are deliberately unassigned until terrain blockout and device testing.

## 4. Seating, circulation and personal space

- Seats are optional affordances, not required interaction points. Standing and accessible rest alternatives must remain viable.
- Place seats on stable candidate pads, away from drop-offs, vehicle paths, water edges and habitat-sensitive ground.
- Preserve a continuous public approach/return path. Do not place props across route clear widths, turning areas or passing places.
- Companion positions must not block the route, accessible approach, view corridor or another seat.
- Use separate interaction and collision volumes: interaction range may be generous, but physical collision must match the visible object.
- Seat occupancy is exclusive per seat. No character or player may overlap, teleport into a seat, or displace an occupant.
- If all seats are occupied, remain standing or choose another rest anchor; do not spawn extra seats or characters dynamically.
- Do not infer accessibility from a flat-looking illustration. Surface, gradient, crossfall, turning, reach, transfer and weather conditions require specialist validation.

## 5. Optional companion invitation state model

The same contract applies to Cassidy and eligible residents. Cassidy remains an autonomous character with a separate home and life; she is not a permanent viewpoint attendant.

| State | Meaning | Required behaviour |
|---|---|---|
| AVAILABLE | Character is eligible, not committed elsewhere and can plausibly travel | Invitation may be offered by the learner; never unsolicited pressure |
| INVITED | Learner has made one explicit request | Character evaluates schedule, current activity, route and boundaries |
| ACCEPTED | Character agrees to accompany | Show a clear acknowledgement; plan a valid route and arrival |
| TRAVELLING | Character is moving through valid public access | No teleportation; route closure or interruption is handled honestly |
| PRESENT | Character arrives and chooses a compatible rest position | Optional quiet company; no forced dialogue or lesson |
| DECLINED | Character declines for a grounded, privacy-safe reason | Respect immediately; no penalty, relationship loss, guilt or repeated prompt |
| UNAVAILABLE | Character is off-duty, elsewhere, private, or route-ineligible | Explain briefly without exposing private details; learner can enjoy solitude |
| DEPARTING | Character leaves according to their own needs or schedule | No forced farewell scene; learner may continue resting |
| INTERRUPTED | Weather, route closure or world event prevents safe continuation | Use safe return/alternate route or cancel; never strand the character |

**Rules:** one invitation per character per visit unless the learner explicitly retries after a meaningful state change. No repeated reminders. No companion is guaranteed. Declines do not alter relationship scores or unlocks. Characters may initiate departure naturally, but never as punishment for learner absence or inactivity. A character's private schedule or personal reason must not be exposed as intimate detail.

## 6. Sound, weather and quiet mode

- Use layered location ambience: wind through highland planting and distant village/river life at Highridge; sea, wind and coastal wildlife at Ocean Crown.
- Audio layers should respond to weather and time without abrupt looping or competing voice lines.
- Provide a quiet mode that reduces ambience and suppresses non-essential character chatter.
- No voice line should fire repeatedly while the learner remains seated.
- Weather states may alter comfort, visibility and route availability. If a route is unsafe or closed, communicate the closure and preserve a safe return path.
- Do not promise shelter, handrails, lighting or all-weather access until those assets and operating rules are approved.

## 7. Route, weather and safety dependencies

- HVO anchors depend on RTE-21 and the public trail access class. OCO anchors depend on RTE-22 and the coastal public-route boundary.
- Arrival and return must be validated as complete round trips, including junctions, passing, accessible alternatives and night/weather conditions.
- Do not route through private residential plots, restricted harbour operations, unstable slopes or protected habitat.
- If a route segment closes, the viewpoint must either close gracefully or offer a verified safe alternative; never leave a learner or companion at an inaccessible endpoint.
- Edge setbacks, barriers, gradients, drainage, erosion, wind exposure, lightning policy, night visibility and emergency access require qualified review against final geometry.
- Scenic cameras must not reveal inaccessible or restricted areas as implied destinations.

## 8. Shared-state and persistence rules

Persist only necessary world state: selected quiet-mode preference, whether a seat is currently occupied in the live scene, and a short-lived invitation/travel state. Do not create a collectible, visit streak, attendance counter or hidden engagement score for scenic use. A completed visit must not be required for any progression.

If the app closes, the character's ordinary world routine resumes through the existing absence-safe continuity system. Do not persist a character as waiting indefinitely for the learner. Re-entry restores a calm scene, not a missed appointment.

## 9. Android and production constraints

- Use low-cost distant panorama geometry and progressively detailed foreground props; do not load a full high-detail landscape merely to render a horizon.
- Seat, avatar, companion and camera interaction volumes must be tested at target screen aspect ratios and landscape exploration mode.
- LOD transitions must preserve silhouettes and horizon continuity. Audio concurrency and ambient character counts must be budgeted.
- Provide reduced-effects fallback for weather particles, foliage motion and water shimmer.
- Exact mesh counts, texture sizes, draw calls, memory budgets and device tiers belong in the later engine-specific performance plan; do not invent them here.

## 10. Acceptance checklist

- [ ] Both viewpoints are visually and geographically distinct from one another and from PLA-049, PLA-046, PLA-039 and PLA-041.
- [ ] Every anchor has a surveyed placement, stable transform, collision/interaction volume and parent place ID.
- [ ] Camera bounds cannot reveal voids, restricted spaces or unsafe implied routes.
- [ ] Seated, standing and accessible alternatives are tested with final geometry and specialist review.
- [ ] Companion arrival/departure uses valid routes and never overlaps or blocks the learner.
- [ ] Invitation, decline, unavailability, interruption and route-closure states pass absence-safe tests.
- [ ] No learning, reward, attendance, collection, chore or progression mechanic is present.
- [ ] Quiet mode and no-repeat ambient behaviour work.
- [ ] Weather/night states preserve safety and communicate closures.
- [ ] Android landscape-mode performance and LOD transitions pass on representative devices.
- [ ] Product-owner review approves the final scenic experience before implementation.

## 11. Open decisions — intentionally not guessed

Final terrain and exact elevations; actual route grades and surface materials; barrier/handrail requirements; accessibility certification; final seat models and counts; camera FOV/offsets/headings; weather closure thresholds; night lighting and emergency provisions; approved ambience recordings; companion eligibility rules shared with the wider resident simulation; target Android device tiers and performance budgets.

**Readiness:** the anchor vocabulary and interaction/state contracts are now specified. Physical placement, route engineering, accessibility, asset selection, audio production, Android profiling and owner approval remain open. This register is not evidence that either viewpoint is built or safe for release.
