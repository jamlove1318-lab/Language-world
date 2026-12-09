# Emerald Valley — Detailed Object Inventory, Batch 08: School, Hospital and Mall

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-051 Emerald Valley Community School; PLA-052 Emerald Valley General Hospital; PLA-053 Emerald Valley Mall.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volume 7; Resident/Place Assignment Register; Living Calendar; Route Access Register; Interactive Objects and Physical Environment Blueprint; learning, accessibility and privacy requirements.  
**Boundary:** logical object IDs and contracts only. No final staffing, school age/term policy, medical service capacity, diagnosis/treatment, tenant roster, prices, fire/clinical engineering or safety certification is claimed.

## 1. Shared contract

Every production object requires a stable ID, parent place ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence, environment response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static; T1 ambient/state; T2 explicit inspect/use; T3 bounded optional activity; T4 separately authored/assessed curriculum; T5 staff/restricted. Public-service access, safety, privacy, sanitation and accessibility are baseline obligations, never learner-purchased upgrades. Passive visits are not mastery evidence.

## 2. PLA-051 — Emerald Valley Community School

**Identity:** a human-scale community school with public/community-facing areas and protected student/staff zones. It is not a mandatory language-learning hub, and the learner is not presumed to be an enrolled student.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA051-FORECOURT-01 | Public arrival forecourt, T0/T2 | Public approach, safe waiting and clear circulation | Enter/leave, approved public notices | Does not imply access to active campus |
| PLA051-GATE-01 | Controlled campus gate, T5/T2 | Role/schedule-controlled threshold; collision matches state | Public open-day vs school-day access state | No gate bypass or confusing public access |
| PLA051-ENTRY-01 | Main entrance, T2 | Public reception side and controlled interior threshold | Enter approved reception only | Clear, accessible entrance |
| PLA051-RECEPTION-01 | Reception counter, T2/T5 | Public-facing counter; staff side restricted | Read approved visitor guidance; no student record lookup | No private student/visitor data |
| PLA051-CLASSROOM-01 | Classroom set, T5/T2 | Student/staff-only during school operation; public access only on specifically approved open event | Classroom state and authored non-identifiable activity | No unsupervised access or identifiable student records |
| PLA051-HALL-01 | Assembly/multipurpose hall, T2/T3/T5 | Public only during approved community events; otherwise controlled | Event setup/open/closed/reset | Events optional and recoverable |
| PLA051-RESOURCE-01 | Learning resource/reading corner, T5/T2 | School-controlled; distinct from public PLA-027 Library | Access follows school schedule and safeguarding | No duplication of library public-service role |
| PLA051-STAFF-01 | Staff preparation/work room, T5 | Staff-only door and opaque interior | Staff operation state | No learner access |
| PLA051-PLAY-01 | Outdoor play/activity yard, T5/T2 | Supervised student zone; public use only under approved community event | Bounded, non-identifiable activity cohorts | No child-directed unsupervised interaction |
| PLA051-COURT-01 | Activity/sports court, T5/T2 | Scheduled/supervised access; safe boundary | Optional authored activity | No forced physical performance |
| PLA051-COVER-01 | Covered walkway, T0 | Campus circulation, accessible surface | Weather state | No blocked routes |
| PLA051-WAIT-01 | Pickup/drop-off and family waiting zone, T0/T2 | Vehicle and pedestrian flows separated | Approved arrival/departure state | No unsafe vehicle-pedestrian crossing |
| PLA051-SANITARY-01 | Sanitary facility threshold, T5 | Private, controlled; no interior interaction or camera access | Facility availability only if authored | Privacy and dignity |
| PLA051-FIRSTAID-01 | First-aid point, T5 | Staff-controlled | Service presence only if approved | No medical procedure interaction |
| PLA051-QUIET-01 | Quiet/support room, T5 | Private and access-controlled | No learner access by default | No sensitive counselling content |
| PLA051-INFO-01 | Public notice/display board, T2 | Public-facing, approved content only | Show public events/notices | No real student names, attendance or private schedules |
| PLA051-EXIT-01 | Emergency egress route, T0/T2 | Unobstructed, professionally reviewed | Clear route information | Egress and safeguarding review |

**School operation contract:** school-day, arrival, lessons, break, supervised activity, after-school/community event, maintenance and closure are candidate states. Exact age range, terms, uniform, language of instruction, cultural practices and staffing require approval and research. Child characters, if ever added, need separate safeguarding and age-appropriate design approval; no direct messaging or unsupervised private interactions.

## 3. PLA-052 — Emerald Valley General Hospital

**Identity:** community general hospital serving a wider rural/coastal catchment. Public wayfinding and waiting can be explorable; clinical care, patient information and treatment remain private/restricted. It is not a medical minigame or source of real medical advice.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA052-ENTRY-01 | Public main entrance, T2 | Accessible public threshold | Enter/exit | Calm, legible approach |
| PLA052-RECEPTION-01 | Public reception, T2/T5 | Public counter and staff-only desk side | Approved general wayfinding only | No patient identity or record access |
| PLA052-DIRECTORY-01 | Department directory, T2 | Public, readable and accessible | Show approved service/department names | One authoritative service directory |
| PLA052-WAIT-01 | Public waiting area, T0/T2 | Seating, mobility-device space, clear route | Sit/leave and general information | No identifiable patient dialogue |
| PLA052-OUTPATIENT-01 | Outpatient corridor/threshold, T5/T2 | Public circulation only where approved; consultation rooms restricted | Clinic state, no consultation simulation | No diagnosis or treatment advice |
| PLA052-CONSULT-01 | Consultation room, T5 | Closed/restricted; no camera entry | Clinical state abstracted only | No patient/clinical records |
| PLA052-EMERGENCY-01 | Emergency entrance, T5/T2 | Controlled clinical threshold; public-facing wayfinding outside | Emergency service state only if authored | No graphic or sensational emergency spectacle |
| PLA052-AMBULANCE-01 | Ambulance approach/bay, T5 | Dedicated vehicle route separated from pedestrian arrival | Bounded arrival/departure states | Qualified access/traffic review |
| PLA052-WARD-01 | Inpatient ward threshold, T5 | Restricted | No public room access | Patient privacy and dignity |
| PLA052-DIAGNOSTIC-01 | Imaging/lab zone, T5 | Restricted clinical/technical zone | Service state only | No diagnostic result or procedure interaction |
| PLA052-PHARMACY-01 | Pharmacy counter, T2/T5 | Public service side only if scope approved; medication storage restricted | General wayfinding/service availability | No medication advice, dispensing simulation or dosage claims |
| PLA052-REHAB-01 | Rehabilitation space, T5/T2 | Only approved public/community programme access | Optional reviewed awareness activity | No individualized treatment instruction |
| PLA052-GARDEN-01 | Public healing garden, T2 | Public non-clinical area with accessible route | Rest/observe | No compulsory wellness task |
| PLA052-QUIET-01 | Family/quiet room threshold, T5 | Private access; no inspection | None | No sensitive conversations |
| PLA052-RECORDS-01 | Records/diagnostic storage, T5 | Fully restricted and opaque | No interaction | No generated personal health data |
| PLA052-STAFF-01 | Staff-only circulation/room, T5 | Restricted | Staff state only | No learner access |
| PLA052-SERVICE-01 | Delivery/waste/service route, T5 | Separate from public entrance and ambulance route | Operations state | No public/service conflict |
| PLA052-INFO-01 | Public health information display, T2 | Public-facing | Display expert-reviewed general information only | Not diagnosis, treatment or emergency substitute |
| PLA052-EXIT-01 | Public/emergency egress, T0/T2 | Unobstructed, reviewed | Clear route guidance | Qualified egress/accessibility review |

**Hospital truth and dignity:** candidate states include routine service, outpatient activity, quieter interval, authored emergency response, maintenance and temporary service limitation. No named patients, diagnoses, medical histories, test results, private conversations or random crisis scenes. The learner cannot diagnose, administer medication, perform procedures or override clinicians. Any real-world safety guidance requires expert review and localization.

## 4. PLA-053 — Emerald Valley Mall

**Identity:** proportionate indoor shopping destination with an atrium, curated fictional/licensed tenants, food court, public amenities and a coherent circulation loop. It complements rather than replaces Market Court (PLA-003) and General Shop (PLA-005).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA053-FORECOURT-01 | Public mall approach, T0/T2 | Connects existing streets/transport; pedestrian-first | Enter/leave | No car-dominated superblock |
| PLA053-ENTRY-01 | Main public entrance, T2 | Accessible threshold and clear exit | Enter/exit | Door/collision state consistency |
| PLA053-ATRIUM-01 | Central atrium, T0/T1 | Public circulation and view anchor | Seasonal display/environment state | No crowd wall or blocked sightline |
| PLA053-DIRECTORY-01 | Floor/tenant directory, T2 | Public, readable and accessible | Search approved tenants/amenities | One authoritative tenant and opening-state source |
| PLA053-CIRCULATION-01 | Public circulation loop, T0 | Clear routes, accessible floor transitions | Navigation | No dead-end or service route crossover |
| PLA053-SHOPFRONT-01 | Tenant frontage family, T0/T2 | Public side only; tenant interior depth individually scoped | Browse and enter when open | Fictional/licensed tenant identity only |
| PLA053-TENANT-01 | Selected tenant interior, T2/T3 | Public customer zone; stockroom/back office restricted | Browse/optional fictional transaction | No invented stock, price or policy |
| PLA053-FOODCOURT-01 | Shared dining zone, T2 | Public seating and clear circulation | Sit/leave; optional menu browsing | Distinct from bakery/café service operations |
| PLA053-FOODPREP-01 | Food preparation/back counter, T5 | Staff-only | Operations state | No learner handling of commercial equipment |
| PLA053-SEAT-01 | Public seating, T2 | Stable accessible approach and clear route | Sit/leave | No purchase required to sit |
| PLA053-AMENITY-01 | Public amenities directory, T2 | Public information; facility interiors private as appropriate | Show verified amenity availability | No false facility claims |
| PLA053-QUIET-01 | Quiet/sensory break area, T2 | Public, low-stimulation and easy to leave | Rest | No spend or social interaction requirement |
| PLA053-LIFT-01 | Lift/vertical circulation, T2 | Accessible public route; mechanical details abstracted | Floor navigation state | Step-free access is baseline |
| PLA053-STAIR-01 | Public stairs/escalator, T0/T2 | Include escalator only if safety/maintenance design supports it | Navigation state | Never sole accessible route |
| PLA053-EVENT-01 | Seasonal display/event footprint, T2/T3 | Defined public area without blocking circulation | Optional calendar event | Missed event recoverable; no scarcity pressure |
| PLA053-LOADING-01 | Loading/service entrance, T5 | Separate from public arrival | Delivery window state | No public/cargo conflict |
| PLA053-STOCK-01 | Tenant stockroom, T5 | Staff-only | Tenant operations state | No learner access |
| PLA053-SECURITY-01 | Security/management point, T5/T2 | Public information side; restricted back office | Approved assistance only | No surveillance-like learner interaction |
| PLA053-WASTE-01 | Waste/service zone, T5 | Back-of-house, separated | Maintenance state | No public access or route conflict |
| PLA053-EXIT-01 | Emergency exit/egress system, T0/T2 | Clear, professionally reviewed | Route guidance | Fire/crowd/egress review |

**Mall commerce contract:** tenant mix and brands must be fictional or licensed. Tenant hours, stock, prices, promotions and policies are authoritative authored data, never generated improvisation. If fictional purchases exist, show currency, total and confirmation clearly, separate from real money, with transparent reversal/refund rules. No artificial scarcity, timed pressure or real-money ambiguity. Essential learning never requires purchase or a mall visit.

## 5. Cross-place integration and safeguards

### 5.1 Distinct public-service identities
- School: community education institution; not a second public library or mandatory language classroom.
- Hospital: general-care public service; not a clinic reskin, medical game or diagnosis tool.
- Mall: indoor tenant-based retail destination; not Market Court, General Shop or a giant city megastructure.

### 5.2 Access, safeguarding and privacy
School student/staff zones, hospital clinical/patient/records zones and mall loading/security/tenant back-of-house remain restricted. Visible presence does not grant interaction permission. Signs, doors, collision, maps and dialogue must agree. No child private messaging, patient records, medical histories or surveillance-like interactions.

### 5.3 Resident and staffing truth
These places create supporting-role obligations, not automatic jobs for Cassidy or the ten proposed core residents. Staff rosters, shifts and qualifications require separate approval. Residents may visit only according to their authored routines; optional social-presence slots never override specialist duties or privacy.

### 5.4 Calendar and state ownership
School calendar, hospital service states and mall tenant directory/opening states must be authoritative and versioned. No generated dialogue invents term dates, department capability, patient status, tenant prices, stock or promotions. Temporary closure must communicate a valid alternative where required access is affected.

### 5.5 Learning and leisure integrity
Optional language activities require explicit objective, learner action, valid evidence and accessible alternatives. Ordinary visits, shopping, public-service wayfinding, school observation and hospital garden rest are not automatic mastery evidence. Essential curriculum remains available independent of place hours, purchases or events.

### 5.6 Android presentation
Use distant architectural silhouettes, controlled public interiors, small non-identifiable crowds and selected near-field tenant/classroom/public-service detail. Avoid simulating identifiable students or patients. Keep directories legible, support captions/sound-off/reduced motion, and profile atrium lighting, transparent shopfronts, crowd density and interior transitions on Android.

## 6. Validation before production

- [ ] Approve school age range, safeguarding, curriculum/cultural model, term calendar and staff roles.
- [ ] Review hospital scope, service capacity, emergency access and all medical/public-information content with qualified experts.
- [ ] Approve mall tenant mix, fictional/licensed brands, commerce model, opening states and refund/undo policy.
- [ ] Survey all three footprints, access routes, service/vehicle flows, accessible circulation and egress.
- [ ] Confirm staff/public/student/patient/tenant boundaries and privacy state.
- [ ] Reconcile supporting-role roster, shifts, events and resident routines.
- [ ] Assign final transforms, collision proxies, interaction volumes and authoritative state schemas.
- [ ] Source/licence architecture, signage, tenant and environment assets.
- [ ] Test accessible navigation, captions, sound-off, sensory options, crowd density and Android performance.
- [ ] Obtain product-owner approval before implementation.

**Readiness:** three additional place inventories are drafted. The school, hospital and mall are not staffed, operationally validated, medically/educationally approved, engineered, implemented or release-ready.
