# Emerald Valley — Learner-Selectable Resident Place-Slot Inventory

**Status:** First-pass product/UX and simulation contract; candidate slots only, not final cast canon or implementation approval.  
**Date:** 9 December 2026  
**Purpose:** Define where and how a learner may choose an eligible core resident for optional social presence, an activity, or a companion visit—without changing that resident's home, job, specialist duties, story role, relationships, privacy or schedule.  
**Authority:** Subordinate to the Resident Place and Household Assignment Register, Proposed Core Cast and Household Coverage, Resident Daily Routines and Presence Windows, Route Segment and Access-Class Register, Canonical Place Register, Complete Learner Experience Journey and Living Calendar and Place Operations Masterplan.

## 1. Product rule

The learner may choose which eligible core resident is associated with a supported place slot and may change that choice later. The default candidate pool is EV-CORE-01 through EV-CORE-10. The final cast remains proposed; this inventory does not canonize any resident, name, household, occupation or relationship.

The choice is a **social-presence/visit overlay**, not a reassignment. It never changes a resident's:
- canonical home or household;
- occupation, fixed work, specialist responsibility or access permission;
- authored relationships, biography, skills, knowledge or memories;
- story-critical or mandatory curriculum assignment;
- schedule, personal commitments, rest or privacy boundaries.

Cassidy is separately governed and is not included in the general resident picker. A Cassidy appearance is authored through her own availability, invitation and story rules.

## 2. Slot vocabulary

| Slot class | Learner-facing meaning | Runtime contract |
|---|---|---|
| OPEN-SOCIAL | Choose a resident for an optional visit or conversation in a public place | Resident travels through a permitted public route and appears only when schedule/access allows |
| COMPANION-LEISURE | Invite a resident to accompany a walk, sit, view or quiet visit | No lesson, reward, attendance or relationship penalty; quiet solo use remains equally valid |
| ACTIVITY-PARTNER | Invite a resident to an authored optional activity | Activity is genuinely available, accessible and appropriate to that resident's authored interests/skills; no compulsory role reassignment |
| EVENT-GUEST | Select or invite a resident for a public event window | Event capacity, time, route and resident availability are checked; missed events have recovery versions |
| INVITED-VISITOR | Invite a resident to a learner-owned or private-by-invitation space | Explicit invitation, privacy and visitor permissions; never implies ownership or household membership |
| PUBLIC-ZONE-ONLY | A slot exists only in a clearly bounded public portion of a larger facility | No access to private homes, staff rooms, student areas, clinical zones, tracks, cargo, tools or back-of-house |
| NO-GENERAL-SLOT | No general learner-selected resident slot | The place remains explorable or operational through its authored design; no forced character presence |

A place may support more than one slot class, but each slot has a single clear purpose and access boundary.

## 3. Global availability and conflict rules

1. A resident may occupy only one physical location at a time. No duplicate copies, parallel conversations or remote presence are allowed.
2. A learner selection requests a visit; it does not teleport a resident or cancel their work, rest, travel, private time or story commitment.
3. The system checks schedule window, route reachability, travel-time feasibility, access class, event/service state, weather/closure state and any authored story conflict before confirming.
4. If unavailable, show a truthful reason at an appropriate level (busy, resting, elsewhere, route closed, invitation required) and a useful next available window where known. Do not fabricate exact arrival times before travel-time validation.
5. A resident may decline or be unavailable without guilt, relationship loss, repeated nagging or lost curriculum content.
6. General OPEN-SOCIAL and COMPANION-LEISURE slots accept the full eligible core pool by default unless a documented, authored conflict makes a particular pairing impossible. Do not hard-code role stereotypes as permanent exclusions.
7. ACTIVITY-PARTNER slots may apply activity-specific compatibility, but the learner can still visit the place without selecting a partner.
8. A slot is not a staff assignment. A selected resident does not operate a shop, teach a class, provide medical care, run transport, supervise children, maintain a habitat or enter a restricted work zone.
9. Every active slot must have a clear cancel/change action. The resident then resumes their authored routine through a plausible route/state transition.
10. A resident's presence does not authorize access to another resident's private information or memories.
11. No slot may block essential learning, navigation, basic services, safety information or accessibility alternatives.
12. The learner must be able to enjoy every leisure destination alone. Companion presence is optional, not the definition of a successful visit.

## 4. Place-by-place slot inventory

The entries below define candidate learner-facing slots and their boundaries. They do not assign named residents or approve exact operating hours.

| Place ID | Place | Candidate slot(s) | Boundary / rule | Readiness |
|---|---|---|---|---|
| PLA-001 | Village Green / Community Square | OPEN-SOCIAL; EVENT-GUEST | Keep through-routes clear; event capacity and quiet states remain valid | Candidate |
| PLA-002 | Café | OPEN-SOCIAL; ACTIVITY-PARTNER (optional ordering/table conversation) | Public customer area only; resident is a visitor, not substitute staff | Candidate |
| PLA-003 | Market Court / Market Street | OPEN-SOCIAL; EVENT-GUEST | Public browsing lanes; vendor work/stock areas remain controlled | Candidate |
| PLA-004 | Bakery / food counter | OPEN-SOCIAL; ACTIVITY-PARTNER (public counter interaction) | Customer frontage only; no unsupervised production-kitchen or food-safety role | Candidate |
| PLA-005 | General shop | OPEN-SOCIAL; ACTIVITY-PARTNER (optional shopping scenario) | Public retail floor only; no stockroom, cash-handling or staffing reassignment | Candidate |
| PLA-006 | Community room / notice point | OPEN-SOCIAL; EVENT-GUEST; ACTIVITY-PARTNER | Booked public sessions only; private notices, records and restricted storage remain inaccessible | Candidate |
| PLA-007 | Old lane courtyard | OPEN-SOCIAL by invitation; COMPANION-LEISURE | Semi-private threshold; only when the courtyard access is explicitly public or invited | Conditional |
| PLA-008 | Brookside bridge and landing | COMPANION-LEISURE | Public crossing only; flood/closure state overrides invitation | Candidate |
| PLA-009 | Brookside local green | OPEN-SOCIAL; COMPANION-LEISURE; ACTIVITY-PARTNER | Ordinary public green; no permanent attendant implied | Candidate |
| PLA-010 | Brookside shop-home cluster | OPEN-SOCIAL; ACTIVITY-PARTNER | Public shop frontage only; home and storage remain private | Conditional |
| PLA-011 | Brookside stream path | COMPANION-LEISURE | Designated path only; no bank/water access beyond validated safe boundaries | Candidate |
| PLA-012 | Highland Edge homes | NO-GENERAL-SLOT; OPEN-SOCIAL on public street only | Homes and private gardens are not selectable destinations; doorstep visit requires invitation | Conditional |
| PLA-013 | Highland Edge trailhead | OPEN-SOCIAL; COMPANION-LEISURE | Meet at public trailhead; route difficulty, weather and closure must be visible | Candidate |
| PLA-014 | Lower woodland lookout | COMPANION-LEISURE | Safe designated viewing area only; no habitat intrusion | Candidate |
| PLA-015 | Cassidy's home enclave | NO-GENERAL-SLOT | Cassidy's private/story-governed domain; no general resident picker or public shortcut | Protected |
| PLA-016 | Cassidy's garden / approach | NO-GENERAL-SLOT | Invitation/story-controlled; no general social assignment | Protected |
| PLA-017 | West residential lane cluster A | OPEN-SOCIAL on public street only | No access to private homes, yards or windows; visits require invitation | Conditional |
| PLA-018 | West residential lane cluster B | OPEN-SOCIAL on public street only | No access to private homes, yards or windows; visits require invitation | Conditional |
| PLA-019 | Shared residential green | OPEN-SOCIAL; COMPANION-LEISURE | Respect household privacy and any semi-public access hours | Candidate |
| PLA-020 | Learner plot pocket A | INVITED-VISITOR; COMPANION-LEISURE | Learner-owned plot only after ownership/visit permissions exist; optional and non-gating | Conditional |
| PLA-021 | Learner plot pocket B | INVITED-VISITOR; COMPANION-LEISURE | Same ownership and invitation rules; no mandatory resident household assignment | Conditional |
| PLA-022 | Learner plot pocket C | INVITED-VISITOR; COMPANION-LEISURE | Same ownership and invitation rules; no mandatory resident household assignment | Conditional |
| PLA-023 | Garden/orchard lanes | OPEN-SOCIAL; COMPANION-LEISURE | Public lanes only; private gardens and working plots remain bounded | Candidate |
| PLA-024 | Community orchard | OPEN-SOCIAL; COMPANION-LEISURE; ACTIVITY-PARTNER (seasonal observation) | Public visitor paths; no compulsory chores or access to restricted tools/storage | Conditional |
| PLA-025 | Nursery / greenhouse cluster | OPEN-SOCIAL; ACTIVITY-PARTNER (visitor learning/demo window) | Public visitor route and approved demonstration area only; growing/storage work zones restricted | Conditional |
| PLA-026 | Garden sanctuary | COMPANION-LEISURE | Quiet and solo use remain first-class; protect habitat and private maintenance areas | Candidate |
| PLA-027 | Library | OPEN-SOCIAL; ACTIVITY-PARTNER (optional reading/study) | Public reading areas only; staff/archive records remain restricted | Candidate |
| PLA-028 | Museum / local archive | OPEN-SOCIAL; ACTIVITY-PARTNER (public exhibit visit) | Public galleries only; collections storage and private records remain restricted | Candidate |
| PLA-029 | Theatre / community performance venue | OPEN-SOCIAL; EVENT-GUEST; ACTIVITY-PARTNER | Audience/public rehearsal activity only when scheduled; backstage remains restricted | Conditional |
| PLA-030 | Art/music/creative studio | OPEN-SOCIAL; ACTIVITY-PARTNER | Public/open-studio or booked session only; private works and equipment access governed | Conditional |
| PLA-031 | Makers' workshop / repair place | ACTIVITY-PARTNER (public demonstration) | Designated safe public area only; no unrestricted tools, workshop floor or staff duties | Conditional |
| PLA-032 | Riverwalk main landing | OPEN-SOCIAL; COMPANION-LEISURE; ACTIVITY-PARTNER (optional outdoor game) | Public landing only; water-edge/flood closure and accessible route rules apply | Candidate |
| PLA-033 | Riverwalk bridge | COMPANION-LEISURE | Public crossing only; no attendant role implied | Candidate |
| PLA-034 | Riverside outdoor activity lawn | OPEN-SOCIAL; ACTIVITY-PARTNER; EVENT-GUEST | Public lawn; capacity, noise, flood and accessible alternatives must be authored | Candidate |
| PLA-035 | Station forecourt | OPEN-SOCIAL; COMPANION-LEISURE | Public forecourt; keep passenger circulation and emergency access clear | Candidate |
| PLA-036 | Railway station | OPEN-SOCIAL; ACTIVITY-PARTNER (travel/wayfinding scenario) | Public passenger concourse and designated passenger areas only; never tracks, control rooms or service yard | Conditional |
| PLA-037 | Bus/road interchange | OPEN-SOCIAL; ACTIVITY-PARTNER (passenger wayfinding) | Public passenger areas only; keep vehicle lanes and operational controls restricted | Conditional |
| PLA-038 | Transport service yard | NO-GENERAL-SLOT | Restricted operations and vehicle movement; no learner-selected resident visit | Protected |
| PLA-039 | Harbour public quay | OPEN-SOCIAL; COMPANION-LEISURE | Public promenade only; preserve cargo and boarding boundaries | Candidate |
| PLA-040 | Passenger terminal / ship boarding | OPEN-SOCIAL; ACTIVITY-PARTNER (passenger journey) | Controlled passenger areas only; no cargo or ship-operation access | Conditional |
| PLA-041 | Working docks / cargo zone | NO-GENERAL-SLOT | Restricted working waterfront; public bypass remains separate | Protected |
| PLA-042 | Harbour workshop / stores | NO-GENERAL-SLOT | Restricted staff/operational area; no general visit slot | Protected |
| PLA-043 | Estuary public viewpoint | COMPANION-LEISURE | Designated public viewpoint only; tide/habitat/edge closure states govern | Candidate |
| PLA-044 | Coastal approach trailhead | OPEN-SOCIAL; COMPANION-LEISURE | Public trailhead; terrain, weather and route closures apply | Candidate |
| PLA-045 | Beach arrival / orientation point | OPEN-SOCIAL; COMPANION-LEISURE | Public arrival/orientation area; safety information remains authoritative and non-AI-generated | Candidate |
| PLA-046 | Main public beach | OPEN-SOCIAL; COMPANION-LEISURE; EVENT-GUEST | Public dry-land areas unless water activities are separately validated; no implied lifeguard or swimming permission | Conditional |
| PLA-047 | Quiet shoreline | COMPANION-LEISURE | Low-impact designated access only; quiet solitude is valid; no unsupported water-use claims | Candidate |
| PLA-048 | Coastal nature area | COMPANION-LEISURE | Designated public route only; seasonal habitat closure overrides slot | Conditional |
| PLA-049 | Headland viewpoint | COMPANION-LEISURE | Safe viewing platform/zone only; edge/weather closure overrides slot | Conditional |
| PLA-050 | Coastal rest/shelter point | OPEN-SOCIAL; COMPANION-LEISURE | Public rest area; only facilities actually authored may be represented as available | Candidate |
| PLA-051 | Emerald Valley Community School | EVENT-GUEST; ACTIVITY-PARTNER (approved public/community programme only) | No unsupervised access to students, classrooms, staff areas or safeguarding-sensitive spaces; age policy and safeguarding review first | Restricted review |
| PLA-052 | Emerald Valley General Hospital | OPEN-SOCIAL in public reception only | No clinical areas, patient records, treatment, diagnosis or medical-advice role; hospital is not a simulated medical service | Restricted review |
| PLA-053 | Emerald Valley Mall | OPEN-SOCIAL; COMPANION-LEISURE; ACTIVITY-PARTNER (public retail scenario) | Public concourse/retail areas only; no loading, waste, security or staff-only access | Conditional |
| PLA-054 | Highridge Valley Overlook | COMPANION-LEISURE | Designated safe viewing area only; inward valley view; no learning objective | Candidate |
| PLA-055 | Ocean Crown Overlook | COMPANION-LEISURE | Designated safe ocean-facing viewing area only; distinct from headland, harbour and beach | Candidate |
| PLA-056 | Emerald Valley Cinema and Personal Theatre | OPEN-SOCIAL; EVENT-GUEST; ACTIVITY-PARTNER (optional authored programme) | Public lobby/auditorium only; private Personal Theatre remains single-user/local and never exposes learner media to residents | Conditional |

## 5. Learner-facing interaction and discoverability

Do not expose a dense 56-place configuration menu during onboarding. Introduce the capability naturally and progressively:

- First discovery: Cassidy demonstrates one simple optional invitation in a safe public place, then explicitly says the learner can choose a familiar resident at supported places later. The learner can decline and continue alone.
- World map/place card: supported destinations show a small, consistent "Invite someone" affordance with an accessible text label; unsupported/restricted places do not show a misleading control.
- At the destination: a contextual prompt may appear only when appropriate—never as a repeated interruption. The learner can open the resident picker manually.
- Resident picker: show only eligible core residents, their availability in plain language, and the reason for any restriction. Do not show private schedule details.
- Confirmation: state that the resident will come if available and may need time to travel. Never imply instant teleportation.
- After visit: the resident returns to their own routine; the learner may change the slot or continue alone.

The UI must also offer an accessible list alternative to any 3D/map affordance, keyboard/switch/controller navigation where supported, captions and reduced-motion behavior.

## 6. Minimum validation tests

- [ ] All 56 PLA IDs occur exactly once in this inventory.
- [ ] Cassidy and protected operational/private areas cannot appear as general slots.
- [ ] Every selectable place has a public/invited access boundary and route.
- [ ] All 10 core IDs can be selected in general slots by default, absent a documented conflict.
- [ ] A resident cannot be present at two places simultaneously.
- [ ] A visit cannot override home, work, specialist, story, rest or privacy commitments.
- [ ] A resident cannot cross cargo, service-yard, clinical, student, staff or private-home boundaries.
- [ ] Unavailable/closed/weather-limited states are honest and recoverable.
- [ ] Every place remains usable without a selected companion.
- [ ] No optional slot creates mastery evidence, points, attendance pressure or relationship decay by default.
- [ ] Learner can cancel/change the selection and recover from interruption or app exit.
- [ ] No resident is silently assigned as service staff or safety professional.

## 7. Open dependencies

- Final core cast and all character profiles remain unapproved.
- Exact household/home assignments remain unresolved, including EV-CORE-02 versus EV-CORE-03 for EV-HH-02.
- The complete list of learner-selectable slots must be reviewed against final place access, resident schedules and route feasibility.
- Exact slot capacity, visit duration, travel-time calculation, time acceleration and world-clock conventions remain open.
- School age/safeguarding design and hospital scope require specialist review before any slot is activated.
- Public event capacity, cinema programme/rights and beach/coastal safety are not validated by this inventory.
- This inventory does not authorize engine implementation, character production, assets or release scope.

## 8. Completion status

This document closes the **first-pass inventory authoring gap** for learner-selectable resident presence across PLA-001–PLA-056. It does not close route/schedule feasibility, final cast canon, household assignments, access validation or implementation evidence. Treat every row as a candidate slot definition pending cross-register validation and product-owner approval.
