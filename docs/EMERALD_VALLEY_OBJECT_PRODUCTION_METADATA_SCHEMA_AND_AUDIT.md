# Emerald Valley — Object Production Metadata Schema and Audit

**Status:** Schema proposal and gap audit v0.1 — not approved for implementation  
**Scope:** Canonical metadata required to turn the 658 semantic object proposals across the 13 place inventory batches into reviewable, replaceable, testable production object records.  
**Authority:** Complements the Interactive Objects and Physical Environment Blueprint, Object and Physical Environment Coverage Matrix, canonical place register, place dossiers, route/access register and individual detailed inventory batches.

---

## 1. Audit finding

The latest re-fetch of all 13 inventory batches finds **658 unique semantic object IDs** (up from the previously reported 651), with all 56 candidate PLA parent-place prefixes represented and no duplicate IDs detected. Batch counts: 01=62, 02=72, 03=52, 04=55, 05=37, 06=68, 07=44, 08=56, 09=47, 10=32, 11=77, 12=29, 13=27.

However, the inventory tables currently use a compact five-column planning format:

1. Proposed object ID.
2. Family / interaction tier.
3. Access and physical contract.
4. Interaction/state contract.
5. Acceptance focus.

This is valuable design coverage, but it is **not yet the complete production metadata schema**. Many requirements are described in prose, but they are not consistently stored as individually queryable, validated fields. A row-shape or ID scan cannot prove the collision profile, asset provenance, persistence policy, state owner, LOD or accessibility alternative is complete.

**Conclusion:** 658 semantic object proposals are inventoried; zero should be treated as production-ready solely on the strength of those tables. This is a known specification gap, not a reason to delete or discard any object proposal.

## 2. Canonical object record

Every object instance that advances to production authoring must have a record containing the following fields. A field may be explicitly not applicable, but it must not be silently omitted.

| Field | Required meaning | Validation rule |
|---|---|---|
| `object_id` | Stable semantic identifier | Unique; immutable after approval or migrated explicitly |
| `parent_place_id` | Canonical PLA owner | Must resolve to exactly one place in the 56-place register |
| `object_family` | Architectural, furniture, natural, prop, transport, signage, media, etc. | Controlled vocabulary; family-specific rules |
| `interaction_tier` | T0–T5 interaction class | Must match authored capability and test evidence |
| `access_class` | Public, private, staff, restricted, habitat, passenger, etc. | Must agree with route/place access register |
| `collision_profile` | Walkable, solid, trigger, soft, non-colliding, dynamic, none | Must match visible geometry and mobility needs |
| `interaction_anchor` | Stable interaction point/volume and approach direction | Must be reachable from an approved route and not overlap unsafe space |
| `state_owner` | Domain/system authoritative for state | Exactly one owner; no competing writes |
| `state_contract` | States, transitions, guards, cancel/failure behaviour | All transitions and invalid states defined |
| `animation_profile` | Animation/state presentation reference | Optional only with explicit N/A reason |
| `audio_profile` | Sound/voice/ambience reference and captions | Optional only with explicit N/A reason |
| `persistence_policy` | Ephemeral, session, learner, world, scheduled or authored-static | Scope and reset/recovery behaviour explicit |
| `environment_response` | Time/weather/season/water/occupancy response | Only approved environmental variables; safe fallback defined |
| `lod_profile` | Detail/streaming/occlusion policy | Interaction and collision identity preserved across LOD |
| `accessibility_alternative` | Non-spatial or alternative input/output path | Must exist where interaction is not independently accessible |
| `asset_key` | Semantic asset slot independent of filename/vendor | Stable and replaceable; placeholder is allowed |
| `asset_provenance` | Creator/source, licence, permitted use, attribution, restrictions | Rights evidence recorded before distribution |
| `safety_constraints` | Hazards, exclusion zones, supervision or engineering dependency | Relevant domain review identified; no unsupported safety claim |
| `acceptance_tests` | Observable pass/fail tests | Test IDs and evidence attached before release |
| `record_status` | Proposed, authored, reviewed, tested, approved, deprecated | Status changes require provenance and reviewer |
| `schema_version` | Record format version | Explicit migration policy |

### 2.1 Unknown and not-applicable values

- **Unknown** means work remains; it is not a passing value.
- **Not applicable** requires a reason and reviewer where the field is normally required.
- **Pending external validation** means an engineer, accessibility specialist, ecologist, safety reviewer or rights owner must review it.
- Do not insert invented dimensions, asset sources, licence claims, service behaviour or safety ratings to make a record appear complete.

## 3. Field-level enum and consistency rules

### 3.1 Interaction tiers

Use the shared T0–T5 definitions from the physical environment blueprint. A tier must describe what the learner can actually do, not how visually prominent an object is. A decorative object must not claim a functional interaction.

### 3.2 Access class

Access is contextual and can differ across an object's sub-parts. A public counter may have a staff-only work surface behind it; a passenger terminal may contain controlled boarding gates; a beach path may pass a habitat boundary. If one object crosses access classes, split it into separate semantic records or explicitly define sub-object access zones.

### 3.3 Collision and accessibility

- Collision must agree with visible geometry at every quality tier.
- Walkable surfaces, edges, steps, slopes, doors, seat clearances and turning spaces require physical dimensions from validated blockout.
- A camera-only view is not proof of accessible interaction.
- Provide map/list/select alternatives where free spatial navigation is not sufficient.
- No object may silently block a required route or safe exit.

### 3.4 State and persistence

Every stateful object has one authoritative owner. Presentation can display state but cannot independently invent or persist it. Idempotent commands, versioning, cancellation, offline behaviour and recovery are defined by the owning domain. Decorative motion is not a durable state change.

### 3.5 Asset provenance

Every distributed asset must have an exact source, creator, licence/version, attribution requirement, allowed commercial use, modification permission, redistribution rule, and any model/texture/audio dependencies recorded. “Free”, “open source”, “GitHub hosted” or “downloadable” alone is not a licence assessment.

## 4. Required production record template

Use this template when a semantic proposal is promoted for production authoring:

```yaml
schema_version: 1
object_id: PLA000-EXAMPLE-01
parent_place_id: PLA-000
object_family: unknown
interaction_tier: unknown
access_class: unknown
collision_profile: unknown
interaction_anchor:
  status: pending
  reference: null
state_owner: unknown
state_contract:
  states: []
  transitions: []
  cancel_behavior: unknown
  failure_behavior: unknown
animation_profile: null
audio_profile: null
persistence_policy: unknown
environment_response: []
lod_profile: unknown
accessibility_alternative:
  status: pending
  description: null
asset_key: null
asset_provenance:
  creator: null
  source: null
  licence: unknown
  attribution: null
  commercial_use: unknown
  modification: unknown
safety_constraints: []
acceptance_tests: []
record_status: proposed
reviewers: []
evidence: []
```

The example ID is a schema placeholder only; it is not a new Emerald Valley object and must never be added to the canonical inventory.

## 5. Promotion gates

| Gate | Minimum evidence | Allowed status |
|---|---|---|
| G0 — Semantic proposal | Stable ID, parent place, purpose, family and interaction intent | Proposed |
| G1 — Design contract | Access, interaction tier, state owner, collision intent, privacy/safety boundary | Designed |
| G2 — Spatial blockout | Transform, dimensions, collision, approach/clearance, camera and route fit | Blockout reviewed |
| G3 — Content and rights | Asset key, provenance/licence, animation/audio references, localization | Content cleared |
| G4 — Accessibility and safety | Alternative interaction, route/egress, sensory and relevant expert review | Reviewed |
| G5 — Device validation | Android performance, memory, thermal, LOD, interaction and recovery tests | Device tested |
| G6 — Release approval | Acceptance evidence, owner approval, migration and rollback | Approved |

An object cannot skip a gate because it is low-detail or decorative. A genuinely simple T0 object may have fewer tests, but the reason and applicable checks must be explicit.

## 6. Batch-wide audit status

| Batch | Coverage role | Current finding |
|---|---|---|
| 01 | Village core and Brookside | Semantic inventory exists; production metadata incomplete |
| 02 | Highland, woodland and residential lanes | Semantic inventory exists; production metadata incomplete |
| 03 | Garden, orchard and sanctuary | Semantic inventory exists; production metadata incomplete |
| 04 | Culture and creative quarter | Semantic inventory exists; production metadata incomplete |
| 05 | Riverside and riverwalk | Semantic inventory exists; production metadata incomplete |
| 06 | Transport and harbour operations | Semantic inventory exists; production metadata incomplete |
| 07 | Coastal landscapes and rest points | Semantic inventory exists; production metadata incomplete |
| 08 | School, hospital and mall | Semantic inventory exists; production metadata incomplete |
| 09 | Estuary and public beach access | Semantic inventory exists; production metadata incomplete |
| 10 | Rail station and forecourt | Semantic inventory exists; production metadata incomplete |
| 11 | Local services, library and learner plots | Semantic inventory exists; production metadata incomplete |
| 12 | Scenic overlooks | Semantic inventory exists; production metadata incomplete |
| 13 | Cinema and personal theatre | Semantic inventory exists; production metadata incomplete |

The 658 records must be migrated/expanded in controlled batches after the schema and controlled vocabularies are approved. Do not mechanically fill missing values with guesses.

## 7. Cross-system validation requirements

For every object record, automated checks should verify:
- parent PLA exists and is not retired;
- object ID is unique;
- interaction tier is supported by its state contract;
- access class agrees with place and route boundaries;
- collision and interaction anchors do not violate protected/private/restricted zones;
- state owner is unique and the command/event contract is idempotent;
- persistence scope is consistent with learner/world ownership;
- environment dependencies reference approved simulation variables;
- LOD preserves collision, interaction and accessibility identity;
- asset provenance is complete before release;
- acceptance tests cover success, cancellation, failure, interruption and recovery where applicable.

Manual reviews remain necessary for geometry, accessibility, cultural/ecological appropriateness, safety, visual quality and licence interpretation.

## 8. Work required next

1. Approve the schema and controlled vocabularies.
2. Select a representative sample from each batch and validate the schema against real object families.
3. Refine the schema where the sample exposes missing fields or unnecessary complexity.
4. Expand all 658 records in batch order without changing semantic IDs.
5. Re-run uniqueness, parent-place, access, state-owner and schema completeness scans.
6. Attach actual blockout, asset, rights, accessibility, device and acceptance evidence.
7. Keep production approval blocked until required evidence exists.

**Current verdict:** semantic coverage is complete at the ID/parent-place level; production object metadata and validation are not complete. This is a transparent open gate, not a completed production audit.
