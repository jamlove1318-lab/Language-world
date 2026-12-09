# Emerald Valley — Resident, Place and Household Assignment Register

**Status:** First-pass assignment-readiness ledger; no named resident, household, job or schedule is approved by this register  
**Scope:** Convert the 50 canonical place anchors into explicit resident/household assignment obligations, preventing arbitrary staffing, duplicate roles, impossible schedules and privacy/access conflicts.  
**Authorities:** Canonical Place Register for place IDs and names; Resident Roster and Household Masterplan for identity/household rules; Resident-to-Place Coverage Plan for relationship types; Route Segment and Access-Class Register for movement permissions; Living Calendar for routine and operating-state rules.  
**Production gate:** Planning only. No character, household, voice, model, rig, animation or implementation approval.

## 1. Purpose and governing decisions

The place catalogue now has first-pass dossiers for all 50 PLA anchors. The next missing layer is not simply “put a resident in every building”. It is to determine which places need:
- A resident's **home** or household relationship.
- A **fixed operational role** or staffed service.
- A **specialist responsibility** with controlled access.
- A **regular but non-employment** relationship.
- An optional **social-presence** slot selected by the learner.
- A **visitor/event** presence.
- No named recurring resident at all.

A place may be alive through household activity, ambient population, scheduled deliveries, staged work or authored environmental activity without assigning a core character to it. A service may be open while its usual specialist is absent if the service design supports that state. A resident's presence does not imply ownership or unrestricted access.

**Important:** all resident IDs, canonical names, household IDs and schedules remain unassigned until the core cast and service model are authored. This register deliberately records role needs, not invented people.

## 2. Relationship and assignment classes

| Class | Meaning | Learner control |
|---|---|---|
| HOME | Resident's canonical home/household relationship | Never assigned by the learner |
| FIXED-WORK | Approved occupation or operational duty | Never changed by social-presence picker |
| SPECIALIST | Approved skill/responsibility, often in a controlled zone | Never changed by social-presence picker |
| REGULAR | Authored repeated use of a public place, hobby or routine | Not a job or ownership |
| SOCIAL | Authored resident-to-resident or community relationship | May inform compatible optional visits |
| STORY | Authored story-specific presence or access | Governed by story state and consent/permission rules |
| OPTIONAL-SOCIAL-SLOT | Learner-selected optional companion/social presence at an eligible place | Reversible, schedule- and access-aware |
| VISITOR | Time-bounded visitor/event participant | Never silently becomes a resident |
| AMBIENT | Lightweight background presence | No invented persistent biography |
| NONE | No named recurring resident is required | Place still receives believable environmental/operational life |

The learner-selected slot is an overlay on an existing resident identity. It cannot change HOME, FIXED-WORK, SPECIALIST, household membership, relationships, story canon, knowledge or routine commitments.

## 3. Readiness states

- **UNASSIGNED:** no named resident or household is selected.
- **ROLE-NEEDED:** a place appears to require a human role, but whether it is a dedicated recurring character, a team, rotating staff or automated operation is undecided.
- **HOUSEHOLD-NEEDED:** the residential fabric needs a household-coverage decision; no occupants are invented.
- **PRIVATE-CANON:** personal domain governed by a separate character bible or private ownership.
- **OPTIONAL-OWNER:** learner-owned place; no village resident ownership is implied.
- **AMBIENT-ONLY-CANDIDATE:** background activity may be sufficient; no named resident is currently required.
- **RESTRICTED-ROLE-NEEDED:** controlled operational role may be required, with no public access implied.
- **REVIEW:** role, access, schedule, route or scope needs a cross-document decision.

These states describe the authoring task, not a judgment that a place is empty in the final world.

## 4. Initial 50-place assignment-readiness matrix (PLA-001–050)

| Place ID | Canonical place | Candidate relationship obligations | Current assignment state | Main unresolved check |
|---|---|---|---|---|
| PLA-001 | Village Green / Community Square | REGULAR, SOCIAL, VISITOR; civic event coordination only if justified | ROLE-NEEDED | Who coordinates events/notices; avoid one permanent host and constant crowd |
| PLA-002 | Café | FIXED-WORK or team; REGULAR, SOCIAL; customer AMBIENT | ROLE-NEEDED | Operator/staff coverage, service shifts, preparation and rest |
| PLA-003 | Market Court / Market Street | Vendor FIXED-WORK; REGULAR; visitor/customer AMBIENT | ROLE-NEEDED | Number and type of vendors; avoid assigning one resident to every stall |
| PLA-004 | Bakery / food counter | Food-maker FIXED-WORK; optional counter support | ROLE-NEEDED | Production vs counter staffing; opening/preparation windows; allergen and stock truth |
| PLA-005 | General shop | Retail FIXED-WORK or rotating team | ROLE-NEEDED | Whether dedicated owner/operator is needed; stock/delivery operations |
| PLA-006 | Community room / notice point | Civic coordination FIXED-WORK or shared responsibility; event VISITOR | ROLE-NEEDED | Notice stewardship, event access and privacy; avoid duplicating square/library roles |
| PLA-007 | Old lane courtyard | HOME links for nearby households; SOCIAL/REGULAR | HOUSEHOLD-NEEDED | Which homes actually front the shared courtyard; resident privacy and invitation |
| PLA-008 | Brookside bridge and landing | REGULAR/route; AMBIENT crossing life | AMBIENT-ONLY-CANDIDATE | No permanent bridge attendant required unless a story/service need emerges |
| PLA-009 | Brookside local green | HOME-adjacent SOCIAL/REGULAR; AMBIENT | HOUSEHOLD-NEEDED | Neighbourhood households and ordinary use, not a staffed venue |
| PLA-010 | Brookside shop-home cluster | HOME plus FIXED-WORK for live/work occupants; customer AMBIENT | ROLE-NEEDED | Which frontage is a real service; separate home and public/shop access |
| PLA-011 | Brookside stream path | REGULAR; nature interest optional; AMBIENT | AMBIENT-ONLY-CANDIDATE | Do not invent a ranger; environmental stewardship role requires evidence |
| PLA-012 | Highland Edge homes | HOME/household assignments; REGULAR | HOUSEHOLD-NEEDED | Number and type of households; terrain-aware route feasibility |
| PLA-013 | Highland Edge trailhead | REGULAR/visitor; trail steward only if justified | AMBIENT-ONLY-CANDIDATE | Trail information source, closure state and whether a named steward is necessary |
| PLA-014 | Lower woodland lookout | REGULAR; AMBIENT | AMBIENT-ONLY-CANDIDATE | No permanent lookout attendant; ecology and trail access govern presence |
| PLA-015 | Cassidy's home enclave | HOME/STORY relationships only under Cassidy canon | PRIVATE-CANON | Cassidy Character Bible controls identity, privacy, access and schedule |
| PLA-016 | Cassidy's garden / approach | STORY/PRIVATE; Cassidy's own routine | PRIVATE-CANON | Invitation threshold; never a public shortcut or learner-owned garden |
| PLA-017 | West residential lane cluster A | HOME/household; neighbour SOCIAL/REGULAR | HOUSEHOLD-NEEDED | Distinct households and street life without repetitive housing templates |
| PLA-018 | West residential lane cluster B | HOME/household; neighbour SOCIAL/REGULAR | HOUSEHOLD-NEEDED | Distinct household coverage and connection to shared green |
| PLA-019 | Shared residential green | SOCIAL/REGULAR; ambient household use | HOUSEHOLD-NEEDED | Which nearby households use it; avoid event-only life |
| PLA-020 | Learner plot pocket A | Learner-owned property only; optional invited VISITOR | OPTIONAL-OWNER | Allocation, access and build rules; no mandatory resident/job assignment |
| PLA-021 | Learner plot pocket B | Learner-owned property only; optional invited VISITOR | OPTIONAL-OWNER | Allocation, access and build rules; no mandatory resident/job assignment |
| PLA-022 | Learner plot pocket C | Learner-owned property only; optional invited VISITOR | OPTIONAL-OWNER | Allocation, access and build rules; no mandatory resident/job assignment |
| PLA-023 | Garden/orchard lanes | HOME/household; REGULAR; some productive work if authored | HOUSEHOLD-NEEDED | Separate ordinary residential life from orchard/nursery employment |
| PLA-024 | Community orchard | FIXED-WORK/shared stewardship only if needed; REGULAR/VISITOR | ROLE-NEEDED | Seasonal work team vs community participation; no compulsory learner chores |
| PLA-025 | Nursery / greenhouse cluster | Horticulture FIXED-WORK/SPECIALIST; visitor access bounded | ROLE-NEEDED | Specialist coverage, restricted growing/storage zones and opening states |
| PLA-026 | Garden sanctuary | Steward role only if operationally justified; SOCIAL/REGULAR | AMBIENT-ONLY-CANDIDATE | Quiet visitor access vs habitat/maintenance access; no assumed full-time attendant |
| PLA-027 | Library | Librarian/curator FIXED-WORK or shared team; REGULAR | ROLE-NEEDED | Staffing model, quiet hours, learning access independent of staff presence |
| PLA-028 | Museum / local archive | Curatorial FIXED-WORK or scheduled host; VISITOR | ROLE-NEEDED | Archive provenance/privacy and staffing; no invented historical facts |
| PLA-029 | Theatre / community performance venue | Production/venue FIXED-WORK as needed; performers VISITOR/REGULAR | ROLE-NEEDED | Separate venue operation from event cast; schedule/capacity and backstage access |
| PLA-030 | Art/music/creative studio | Studio host or maker FIXED-WORK only if needed; REGULAR | ROLE-NEEDED | Open studio vs booked sessions; equipment and privacy boundaries |
| PLA-031 | Makers' workshop / repair place | Maker/repair SPECIALIST and FIXED-WORK; controlled areas | RESTRICTED-ROLE-NEEDED | Safe public viewing vs workshop floor, tools, materials and staff access |
| PLA-032 | Riverwalk main landing | REGULAR/SOCIAL/AMBIENT; optional outdoor activity host | AMBIENT-ONLY-CANDIDATE | Public-space activity without permanent staffing; water-edge safety states |
| PLA-033 | Riverwalk bridge | REGULAR/route; AMBIENT crossing life | AMBIENT-ONLY-CANDIDATE | No attendant assumed; bridge access and flood closure |
| PLA-034 | Riverside outdoor activity lawn | VISITOR/event; optional activity host | AMBIENT-ONLY-CANDIDATE | Activity capacity, event schedule and weather; never compulsory attendance |
| PLA-035 | Station forecourt | Passenger-support FIXED-WORK may be needed; traveller VISITOR | ROLE-NEEDED | Distinguish station staff from ambient travellers and service state |
| PLA-036 | Railway station | Rail operations/passenger-support SPECIALIST/FIXED-WORK; staff access | ROLE-NEEDED | Minimum credible operating team, shifts, track/staff boundary and train timetable |
| PLA-037 | Bus/road interchange | Transport/passenger-support FIXED-WORK or automated information | ROLE-NEEDED | Is it staffed, automated or mixed; vehicle/pedestrian interface |
| PLA-038 | Transport service yard | Maintenance/dispatch SPECIALIST; STAFF/RESTRICTED | RESTRICTED-ROLE-NEEDED | Staff roles, service access, safe perimeter; no public traversal |
| PLA-039 | Harbour public quay | Harbour-facing public activity; operational staff only where necessary | ROLE-NEEDED | Public quay vs operational edge; no cargo shortcut or invented service |
| PLA-040 | Passenger terminal / ship boarding | Passenger operations SPECIALIST/FIXED-WORK; traveller VISITOR | ROLE-NEEDED | Boarding authority, shift cover, terminal states and passenger/cargo separation |
| PLA-041 | Working docks / cargo zone | Dock/cargo SPECIALIST/FIXED-WORK; restricted team | RESTRICTED-ROLE-NEEDED | Operational staffing and safety; learner never traverses as public |
| PLA-042 | Harbour workshop / stores | Maintenance SPECIALIST/FIXED-WORK; staff-only | RESTRICTED-ROLE-NEEDED | Workshop team, inventory provenance and controlled access |
| PLA-043 | Estuary public viewpoint | REGULAR/AMBIENT; interpretation role only if justified | AMBIENT-ONLY-CANDIDATE | No permanent guide assumed; ecological interpretation must be accurate |
| PLA-044 | Coastal approach trailhead | REGULAR/VISITOR; trail stewardship only if justified | AMBIENT-ONLY-CANDIDATE | Route status, weather notice and safe return without invented attendant |
| PLA-045 | Beach arrival / orientation point | Visitor orientation/seasonal support if justified; AMBIENT | ROLE-NEEDED | Safety information owner, seasonal service state and truthful facilities |
| PLA-046 | Main public beach | REGULAR/VISITOR/AMBIENT; lifeguard only if world safety design requires it | REVIEW | Beach safety model, seasonality, supervision claims and environmental conditions |
| PLA-047 | Quiet shoreline | REGULAR/AMBIENT; no default attendant | AMBIENT-ONLY-CANDIDATE | Safe designated access and habitat boundaries |
| PLA-048 | Coastal nature area | Ecology steward SPECIALIST only if justified; visitor on designated path | REVIEW | Conservation model, access limits and whether named stewardship exists |
| PLA-049 | Headland viewpoint | REGULAR/AMBIENT; no default attendant | AMBIENT-ONLY-CANDIDATE | Trail safety, weather and rescue assumptions; no unsupported staffed facility |
| PLA-050 | Coastal rest/shelter point | Maintenance role may be shared; REGULAR/AMBIENT | REVIEW | Whether it is staffed or unattended; maintenance ownership and truthful amenities |

**Interpretation:** The matrix intentionally does not assign any resident ID or canonical name. It distinguishes places that plausibly need a role from places that can remain naturally populated without a named attendant.

## 5. Household assignment rules

1. A home anchor may contain one or more households only when the residential dossier supports that arrangement.
2. One household may use shared outdoor space, but shared space does not merge household identity or private knowledge.
3. Shop-home residents receive separate HOME and FIXED-WORK relationships with explicit public/private boundaries.
4. A household can have residents whose main identity is not a public-facing occupation.
5. Household diversity is authored from character needs and believable community context, never inferred from appearance, job or culture.
6. Cassidy's home is not part of the general learner household system.
7. Learner-owned plots are not assigned village residents by default.
8. Ambient homes remain unoccupied by named characters unless an approved identity dossier is created.

## 6. Staffing and role assignment rules

For each ROLE-NEEDED or RESTRICTED-ROLE-NEEDED place, choose one of:
- One named recurring operator, if the workload and opening pattern are credible.
- A small authored team with shift coverage, if a single person would be overused.
- Rotating/occasional staff, if the service is intermittent.
- A bounded automated operation, if human staffing adds no meaningful world value.
- A shared role across compatible venues, only if travel and simultaneous service demands remain feasible.

Do not assign one core resident to every central service. Do not turn every service operator into a language tutor. Do not make a character simultaneously staff a café, bakery and market stall merely because the locations are nearby.

## 7. Schedule feasibility contract

Every approved recurring resident assignment must include:
- Stable resident ID and canonical identity record.
- Household ID and home place ID, or a documented non-residential/visitor status.
- Fixed-work and specialist assignments, if any.
- Regular/social/story place relationships.
- Route segment sequence between routine anchors.
- Travel-time band derived only after route geometry and movement assumptions are reviewed.
- Work/rest/personal-time windows and transition buffers.
- Place opening/operating state dependency.
- Private, staff and restricted access permissions.
- Fallback state if a route closes or a place is unavailable.
- Conflict test for simultaneous scenes and learner-selected social-presence slots.

A schedule is a set of plausible routine windows, not a minute-by-minute surveillance record. Off-screen simulation should use bounded state transitions.

## 8. Learner-selected core resident place assignments and social-presence slots

The learner should be able to choose which eligible core resident is associated with each explicitly supported, learner-selectable place slot, and change that choice later. This is broader than inviting a companion to follow the learner: a resident may be selected to visit, spend time or appear socially at a supported place. The Character Design and Personality Bible owns the detailed slot taxonomy and compatibility contract.

The placement system must remain separate from permanent job, home and canon authoring:
- Only core residents are candidates by default; Cassidy remains fixed and outside the freely assignable pool.
- Each place exposes only explicitly marked learner-selectable slots. Slot types may include general social presence, optional companion, regular visitor or activity partner; specialist, operational, story-critical and curriculum-critical roles remain protected.
- **Default freedom rule:** a general social-presence or optional-companion slot should accept any core resident unless a specific authored conflict makes the pairing impossible. Do not impose specialist-job compatibility on a purely social slot.
- A selected resident does not inherit the place's previous occupant's job, skills, memories, relationships or authority. Their canonical occupation, home, personality, relationships and history remain unchanged.
- A resident may be unavailable due to work, rest, story, travel, privacy or another commitment; the interface must not guilt the learner.
- Selection respects feasible travel, place access, privacy, safety, schedule and simultaneous-location conflicts. It never teleports a character through restricted areas or overrides protected commitments.
- The exact number and types of selectable slots remain open until the place portfolio and cast are reconciled.
- Choices are reversible; resetting a slot restores its authored default without changing the resident's identity or relationships.

## 9. Route and access dependencies

Use the Route Segment and Access-Class Register as the movement permission authority. In particular:
- Do not route a public resident/learner path through PLA-038, PLA-041 or PLA-042 restricted operations.
- Do not expose Cassidy's PLA-015/016 private domain as a public route.
- Do not route residents through private home interiors or learner-owned plots.
- Passenger operations at PLA-036 and PLA-040 must remain distinct from staff/service/cargo movement.
- Habitat-sensitive PLA-026 and PLA-048 require designated path and ecology decisions before assigning routine foot traffic.
- Any resident with a controlled workplace may hold an authorized role permission; that permission is not inherited by the learner.

## 10. Work order and next authoring sequence

1. Decide which ROLE-NEEDED services are genuinely staffed in the first Emerald Valley release.
2. Build the minimum role portfolio across food/commerce, civic/culture, growing/craft and transport/harbour without over-assigning characters.
3. Design the core resident cast from narrative, household, interest and community needs—not by filling every row.
4. Assign stable resident IDs and draft canonical dossiers.
5. Build households and home assignments across all neighbourhoods, including residents with no public-facing jobs.
6. Link each resident's HOME, FIXED-WORK, SPECIALIST, REGULAR, SOCIAL and STORY relationships.
7. Test each route chain and schedule for permission, travel, overlap, rest and closure recovery.
8. Define optional social-presence slots only after the fixed assignments are stable.
9. Review the learner's ability to rename core residents without changing identity or canon.
10. Reconcile all records with the 50 place dossiers, operations calendar, learning sequence and Android simulation tiers.

## 11. Open decisions

- Which service anchors are included in the first release and which are later world content.
- Which services need a named recurring operator, team, rotating staff or automated operation.
- Final core/supporting resident counts and identities.
- Household count, compositions and home-place assignments.
- Exact staffing windows, place operating hours and seasonal changes.
- Whether PLA-046 requires a staffed safety service and what that means in this fictional world.
- Whether PLA-048 has a named ecology steward or designated-path-only visitor model.
- Which public places expose optional social-presence slots.
- Exact simultaneous slot count and compatibility rules.
- Route geometry, travel times and accessibility evidence.

## 12. Acceptance criteria

- All 53 candidate places have an explicit assignment obligation or a justified no-named-resident state.
- No resident is invented merely to staff a building or fill a household.
- Every core resident has a stable ID, canonical identity, home/living arrangement, relationships, routine and knowledge boundaries.
- Every fixed job and specialist responsibility has a plausible operating model and access permission.
- Household, workplace and social presence remain distinct.
- No schedule requires impossible travel, simultaneous presence or unauthorized route traversal.
- Learner-selected presence slots cannot alter canonical role or continuity.
- Cassidy and learner-owned plots remain outside the general resident-assignment system.
- Essential learning and public services do not depend on optional property, social slots or resident availability.

**Historical conclusion at this checkpoint:** all 53 candidate place anchors (the original 50 plus PLA-051–053) had a first-pass resident/household assignment obligation. This was extended to 56 candidate anchors in section 12. Zero named resident or household assignments are approved by this register. This is deliberate: the cast must be designed as a believable community rather than generated to fill a staffing spreadsheet.

## 13. Related documents

- [Canonical Place Register](EMERALD_VALLEY_CANONICAL_PLACE_REGISTER.md)
- [Resident Roster and Household Masterplan](EMERALD_VALLEY_RESIDENT_ROSTER_AND_HOUSEHOLD_MASTERPLAN.md)
- [Resident-to-Place Coverage Plan](EMERALD_VALLEY_RESIDENT_TO_PLACE_COVERAGE_PLAN.md)
- [Services, Occupations and Daily Activity Matrix](EMERALD_VALLEY_SERVICES_OCCUPATIONS_AND_DAILY_ACTIVITY_MATRIX.md)
- [Character Design and Personality Bible](EMERALD_VALLEY_CHARACTER_DESIGN_AND_PERSONALITY_BIBLE.md)
- [Living Calendar and Place Operations Masterplan](EMERALD_VALLEY_LIVING_CALENDAR_AND_PLACE_OPERATIONS_MASTERPLAN.md)
- [Route Segment and Access-Class Register](EMERALD_VALLEY_ROUTE_SEGMENT_AND_ACCESS_CLASS_REGISTER.md)
- [50 Place / 16 Landscape Integration Reconciliation Register](EMERALD_VALLEY_50_PLACE_16_LANDSCAPE_INTEGRATION_RECONCILIATION.md)


## 14. Supplemental assignment obligations — PLA-051–053

The three new institutions add assignment obligations without authorizing named cast members or silently changing existing core-resident roles.

| Place ID | Place | Required assignment classes | Staffing/ownership obligation | Protected boundaries |
|---|---|---|---|---|
| PLA-051 | Community School | FIXED-WORK, SPECIALIST, VISITOR, AMBIENT, NONE | School leadership, teachers, administration, support/facilities and safeguarding coverage; named recurring staff only after approval | Student, classroom, staff, records, counselling and service areas |
| PLA-052 | General Hospital | FIXED-WORK, SPECIALIST, VISITOR, AMBIENT, NONE | Clinical leadership, clinicians, nursing, diagnostics, pharmacy, reception, support and ambulance coverage according to approved service scope | Patient privacy, clinical, records, medication, staff and emergency zones |
| PLA-053 | Mall | FIXED-WORK, SPECIALIST, REGULAR, VISITOR, AMBIENT, NONE | Mall management, tenant operators, facilities, cleaning, security and loading/service coverage | Tenant back-of-house, loading, waste, plant, staff and security zones |

No existing core resident is automatically assigned as a teacher, student, clinician, patient, nurse, hospital administrator, mall manager, shopkeeper or security worker. Residents may visit public areas only where their approved identity, schedule, interests and route permissions support it.

New route dependencies:
- RTE-18: safe public school arrival and controlled pickup/drop-off.
- RTE-19: hospital public access and dedicated ambulance/service access.
- RTE-20: mall public pedestrian/transit frontage and separate loading/service access.

At this historical checkpoint, the assignment register covered **53 candidate place anchors** (the original 50 plus three additions). Section 15 adds the later PLA-054–056 obligations. The supporting-role portfolio, resident count, exact staffing, operating hours, service scope and schedules remain open. This is an assignment obligation, not a staffing roster or approval.




## 15. Supplemental assignment obligation — PLA-054–056

The working place portfolio's later additions PLA-054 Highridge Valley Overlook, PLA-055 Ocean Crown Overlook and PLA-056 Cinema and Personal Theatre are covered here. PLA-051–053 remain covered in section 14; they are intentionally not duplicated in this supplemental table.

| Place | Assignment obligation | Staffing / autonomy boundary |
|---|---|---|
| PLA-054 Highridge Valley Overlook | No permanent named attendant required | Ambient visitors optional; companions only by voluntary invitation |
| PLA-055 Ocean Crown Overlook | No permanent named attendant required | Quiet solitude is baseline; no crowd or scheduled companion requirement |
| PLA-056 Cinema and Personal Theatre | Venue operation/programme coverage only if authored screening service is active | No permanent core resident assignment required; personal playback is private and must not be observed or remembered by residents |

Do not create extra named residents merely to fill every service shift. Supporting staff may remain background/non-core roles until cast and release scope are approved. PLA-054/055 remain leisure-only. PLA-056 personal media remains private local session data, outside resident knowledge and memory.

**Current assignment coverage target:** 56 candidate PLA anchors, each with an explicit assignment obligation or justified no-named-resident state. This is not an approved staffing roster.
