# Emerald Valley — Detailed Object Inventory, Batch 12: Scenic Overlooks

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-054 Highridge Valley Overlook; PLA-055 Ocean Crown Overlook.  
**Authority:** Canonical Place Register; Volume 8 place dossiers; Scenic Seat, Camera, Companion and Viewpoint Anchor Register; Natural World and Ecology; Relative Coordinate Atlas and Route Network; Route Segment and Access-Class Register; Interactive Objects and Physical Environment Blueprint.  
**Boundary:** logical object IDs and behaviour contracts only. No final terrain, geotechnical certification, accessible route, weather safety forecast, exact seat transform or production asset is claimed.

## 1. Shared identity and interaction contract

Both are dedicated scenic leisure destinations. They are not learning venues. No lesson, quiz, vocabulary objective, assessment, reward, chore, collection, attendance requirement or progression gate may be attached to either place. Sitting, looking, listening, resting and leaving are complete interactions.

Companions are optional. The learner may visit alone or invite Cassidy/eligible residents. Invitations are voluntary, schedule- and route-aware, and may be declined without guilt, penalty, relationship loss or repeated prompting. A companion must travel by a valid route, occupy a distinct seat/anchor and leave without teleportation or duplicate presence.

All production objects require stable ID, parent place ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

## 2. PLA-054 — Highridge Valley Overlook

**Identity:** elevated inward-facing panorama across Emerald Valley, the river corridor, gardens/orchards and distant highlands. It is distinct from the lower woodland lookout (PLA-014), the headland viewpoint (PLA-049) and the outward-facing ocean overlook (PLA-055).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA054-APPROACH-01 | Scenic trail approach, T0 | Public route with safe ascent/descent and validated return | Route state | No unsupported grade or accessibility claim |
| PLA054-ENTRY-01 | Lookout arrival/turning pad, T0 | Stable clear arrival space | Enter/leave | No bottleneck at ridge |
| PLA054-PLATFORM-01 | Safe viewing ground, T0 | Stable set-back surface; engineering review if structure needed | Stand/look | No edge exposure or unsafe camera |
| PLA054-EDGE-01 | Ridge setback/barrier, T0 | Visible safe boundary and matching collision | None | Qualified terrain/edge review |
| PLA054-VIEW-01 | Inward panorama camera anchor, T2 | Bounded view volume toward valley | User-controlled orientation | Show coherent valley landmarks, no restricted/private reveal |
| PLA054-SEAT-01 | Primary solo seat, T2 | Safe placement with view and clear exit | Sit/stand/leave | No route obstruction |
| PLA054-SEAT-02 | Secondary solo/rest seat, T2 | Distinct quiet position | Sit/stand/leave | Not forced to share |
| PLA054-ACCESS-01 | Accessible rest/view alternative, T2 | Include only where terrain permits; otherwise equivalent accessible lower view/interpretation | Rest/look | Honest accessibility statement |
| PLA054-COMPANION-01 | Optional companion seat/anchor, T2 | Separate personal-space footprint | Invite/accept/present/depart | Voluntary and no overlap |
| PLA054-ORIENT-01 | Valley orientation marker, T2 | Public-facing | Name only approved visible landmarks | No invented geography |
| PLA054-WIND-01 | Wind/foliage ambience, T1 | Environment layer | Bounded wind and canopy response | User sensory controls |
| PLA054-LIGHT-01 | Low-impact path lighting, T1 | Only where night access/ecology permits | Day/night state | No glare or habitat overlighting |
| PLA054-CLOSURE-01 | Trail/lookout closure marker, T2/T5 | Route authority-controlled | Explain closure and alternative | No stranding |
| PLA054-QUIET-01 | Solitude/quiet state, T1 | Ambient system | Low visitor density; no mandatory event | Quiet remains valid baseline |

**Acceptance:** a strong inward-facing valley view, safe approach/return, stable camera and seat anchors, peaceful solitude and optional non-coercive companionship.

## 3. PLA-055 — Ocean Crown Overlook

**Identity:** elevated outward-facing ocean panorama on the coastal shoulder. It is distinct from PLA-049 Headland Viewpoint, PLA-046 Main Public Beach, PLA-039 Harbour Public Quay and the harbour cargo/terminal zones.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA055-APPROACH-01 | Coastal upland approach, T0 | Public route separated from harbour operations and sensitive habitat | Route state | Safe route and return validated |
| PLA055-ENTRY-01 | Arrival/turning pad, T0 | Stable, wind-aware arrival zone | Enter/leave | No narrow exposed bottleneck |
| PLA055-PLATFORM-01 | Ocean-facing viewing surface, T0 | Stable landward setback | Stand/look | No unreviewed cliff structure |
| PLA055-EDGE-01 | Coastal edge setback/barrier, T0 | Visible safe boundary and matching collision | None | Geotechnical/coastal safety review |
| PLA055-VIEW-01 | Ocean panorama camera anchor, T2 | Bounded outward-facing view | User-controlled orientation | Ocean horizon, not harbour operational reveal |
| PLA055-SEAT-01 | Primary ocean-view seat, T2 | Safe, stable, clear route | Sit/stand/leave | Rest without forced interaction |
| PLA055-SEAT-02 | Sheltered secondary seat/nook, T2 | Include only if wind/terrain/engineering permit | Sit/stand/leave | No exposed unsafe structure |
| PLA055-ACCESS-01 | Accessible view/rest alternative, T2 | Route or equivalent lower viewpoint/interpretation | Rest/look | Honest access limitation |
| PLA055-COMPANION-01 | Optional companion anchor, T2 | Distinct seat/personal-space position | Invite/accept/present/depart | Voluntary; no guilt or repeated prompt |
| PLA055-ORIENT-01 | Ocean/coast orientation marker, T2 | Public-facing | Identify only approved visible geography | No invented headlands/islands |
| PLA055-SURF-01 | Distant surf ambience, T1 | Environment layer | Bounded distant surf/wind | User-controlled sound |
| PLA055-WEATHER-01 | Cloud/wind atmosphere, T1 | Environment layer | Coherent world weather state | Not a real-world hazard forecast |
| PLA055-LIGHT-01 | Low-impact path lighting, T1 | Only if night route/ecology approved | Day/night state | Avoid habitat/glare impact |
| PLA055-CLOSURE-01 | Coastal route/lookout closure marker, T2/T5 | Route authority-controlled | Explain closure and alternative | No unsafe route invitation |
| PLA055-QUIET-01 | Solitude/quiet state, T1 | Ambient system | Low visitor density | No event/crowd requirement |

**Acceptance:** broad ocean-facing horizon, safe coastal approach and return, clear distinction from the headland/beach/harbour, quiet rest and optional companion presence.

## 4. Shared camera, seating and companion state

### 4.1 Camera
- Camera anchors assist orientation but never seize control for long or force a cinematic view.
- User camera control remains available; transitions are bounded and reversible.
- No camera clipping through terrain, barriers or private/restricted areas.
- Distant landscape LOD must preserve horizon and major silhouette continuity.

### 4.2 Seating and personal space
- Every seat has stable footprint, collision proxy, sit/stand animation anchor, camera target, companion offset and clear exit path.
- Seats do not overlap, float, clip through terrain or obstruct accessible circulation.
- A seat may be absent from the final design if safe geometry cannot be achieved; do not force a decorative seat into an unsafe edge.

### 4.3 Companion lifecycle
Use the shared states: AVAILABLE, INVITED, ACCEPTED, TRAVELLING, PRESENT, DECLINED, UNAVAILABLE, DEPARTING and INTERRUPTED. State is authoritative and persisted safely. A decline or unavailable state returns to solo ambience without penalty. A companion's schedule, privacy and travel route remain valid. Never teleport a companion or show them at multiple places.

### 4.4 Environment and sound
Wind, cloud, foliage and distant surf follow the same coherent world environment model. Audio can be muted; meaningful information has text alternatives. Reduced motion/effects preserve the view and interaction. No ambient event or wildlife is fabricated for constant engagement.

## 5. Cross-place distinctions

- PLA-014 Lower Woodland Lookout remains a woodland-edge rest/view location, not a highridge substitute.
- PLA-049 Headland Viewpoint remains a route-linked coastal viewpoint, not a duplicate of the dedicated Ocean Crown quiet rest destination.
- PLA-046 Main Public Beach remains land-based coastal recreation.
- PLA-039 Harbour Public Quay remains public waterfront adjacent to operations, not an ocean solitude viewpoint.
- PLA-054 looks inward over the valley; PLA-055 looks outward to the ocean.

## 6. Validation before production

- [ ] Validate ridge/coastal terrain, edge setbacks and safe return routes with qualified review.
- [ ] Survey final view cones, horizon, major landscape silhouettes and camera collision.
- [ ] Validate accessible route or equivalent lower viewpoint/interpretation for each.
- [ ] Confirm seats, companion offsets, personal space and exit paths against final geometry.
- [ ] Reconcile RTE-21/RTE-22 route state, closures, ecology and maintenance.
- [ ] Confirm night access, lighting and habitat effects.
- [ ] Test wind/surf audio, reduced motion/effects, LOD and Android performance.
- [ ] Confirm companion lifecycle, schedule, refusal, interruption and no-teleport behaviour.
- [ ] Assign final transforms, collision, asset provenance/licences and product-owner approval.

**Readiness:** two scenic-place inventories are drafted. They remain leisure-only proposals, not terrain-surveyed, accessibility-certified, engineered, implemented or approved.
