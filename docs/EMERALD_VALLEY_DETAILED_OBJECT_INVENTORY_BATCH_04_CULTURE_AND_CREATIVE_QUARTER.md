# Emerald Valley — Detailed Object Inventory, Batch 04: Culture and Creative Quarter

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-028 Museum / Local Archive; PLA-029 Theatre / Community Performance Venue; PLA-030 Art/Music/Creative Studio; PLA-031 Makers' Workshop / Repair Place.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volume 4; Learning and Culture plans; Living Calendar and Place Operations; resident/household and relationship registers; route access-class register; Interactive Objects and Physical Environment Blueprint.  
**Boundary:** stable logical object IDs and behavioural contracts only. No final building footprint, capacity, staffing, performance catalogue, media toolset, repair service, asset licence or safety certification is claimed.

## 1. Shared inventory contract

Every production object instance must carry a stable object ID, parent PLA ID, semantic asset key, object family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence policy, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static/non-interactive; T1 ambient state/animation; T2 explicit inspect/use interaction; T3 bounded activity; T4 curriculum activity only when separately authored and assessed; T5 staff/performer/operations/restricted.

No object makes a visit, event, purchase, creative output, repair or collection a mandatory curriculum gate. Passive attendance is not mastery evidence. Accessibility, baseline safety, captions/labels and essential learning alternatives are not paid upgrades.

## 2. PLA-028 — Museum / Local Archive

**Identity:** a modest village museum that interprets curated local stories and collections. It complements the library (PLA-027), rather than duplicating quiet study or reference services.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA028-ENTRY-01 | Public entrance and threshold, T2 | Public entry with clear accessible approach; door collision matches state | Enter/exit and truthful opening state | Clear wayfinding and no inaccessible threshold |
| PLA028-FOYER-01 | Orientation foyer, T0/T2 | Public circulation; reception furniture does not narrow route | Read approved orientation and current exhibit list | No invented event/open status |
| PLA028-EXHIBIT-CASE-01 | Display case family, T0/T2 | Public side only; robust collision/occlusion; originals remain protected | Inspect approved exhibit record | Display text has provenance, owner, version and canon status |
| PLA028-EXHIBIT-01 | Exhibit object/presentation, T2 | Public exhibit boundary; no implied handling unless explicit | Show curated object, caption and optional audio/transcript | No fabricated provenance or private resident property |
| PLA028-LABEL-01 | Exhibit label/caption, T2 | Readable public-facing placement | Scalable text, transcript and reviewed translation | Text legible on phone; accessible alternatives |
| PLA028-MAP-01 | Local map/timeline display, T2 | Public-facing, no claim of exhaustive history | Present only approved geography and chronology | Distinguish canon facts from interpretation |
| PLA028-AUDIO-01 | Listening point, T2 | Optional audio zone with seat/standing access | Play/pause/stop; captions/transcript; sound-off path | No autoplay dependency or inaccessible audio-only content |
| PLA028-SEAT-01 | Inspection/rest seating, T2 | Public seating outside circulation; varied positions | Sit/leave | Accessible approach and companion spacing |
| PLA028-READ-01 | Quiet inspection/reading table, T2 | Public use; clear knee/approach space | Inspect approved public materials | Does not turn archive originals into unrestricted props |
| PLA028-STAFF-01 | Curatorial desk, T5/T2 | Public counter front; staff work zone behind boundary | Public enquiry uses approved response data | No AI-invented curator authority |
| PLA028-ARCHIVE-01 | Archive storage door and shelving, T5 | Restricted, opaque where required; collision/access gate | Staff-only state | No private letters or records visible by default |
| PLA028-CONSERVE-01 | Conservation/work area, T5 | Staff-only, bounded work surface | Operations state only | No learner handling of originals or conservation chemicals |
| PLA028-ROTATE-01 | Temporary exhibit mount, T1/T2 | Public zone, modular presentation | Change only via approved exhibit version and calendar | Missed rotations have recap/alternative where essential |
| PLA028-EXIT-01 | Exit and emergency wayfinding, T0/T2 | Legible and unobstructed | Navigation only | Final egress and safety plan require qualified review |

**Collection governance:** every exhibit record must classify content as established canon, consented resident contribution, labelled interpretation/dramatization or moderated learner-created work. AI may help explain only approved records; it cannot author a new official fact, resident biography, private memory or provenance.

## 3. PLA-029 — Theatre / Community Performance Venue

**Identity:** a community-scale venue for authored plays, music, storytelling and public gatherings. It is distinct from the creative studio (making/rehearsal) and community room (flexible civic meetings).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA029-ENTRY-01 | Public entrance, T2 | Public foyer approach; door state matches event/opening schedule | Enter/exit; truthful doors-open state | No crowd blocking or false event availability |
| PLA029-FOYER-01 | Foyer and orientation, T0/T2 | Public circulation and queue zones; accessible turning | Read programme, seating and access information | Event data comes from canonical calendar |
| PLA029-BOX-01 | Ticket/info counter or check-in point, T2 | Public counter; transaction only if approved policy exists | Explain entry/access; no invented ticket purchase | Free/paid policy remains undecided until approved |
| PLA029-PROGRAMME-01 | Programme/poster display, T2 | Public-facing | Show approved title, language, suitability, duration and accessibility | No fabricated cast, time or rights |
| PLA029-AUDIENCE-01 | Audience seating bank, T0/T2 | Stable seat collision and clear aisle; inclusive seating choices | Select seat/sit/leave where supported | Capacity and egress await qualified safety review |
| PLA029-ACCESS-SEAT-01 | Flexible accessible seating position, T2 | Integrated choices across audience area, not segregated by default | Reserve/select only under approved access model | Companion and mobility-device space |
| PLA029-STAGE-01 | Performance stage, T0/T3 | Performer-only during event; audience boundary clear | Event-controlled performance state | Stage transitions and blocking authored |
| PLA029-BACKSTAGE-01 | Backstage door/zone, T5 | Restricted performer/staff access | Access state follows cast/crew permissions | No public shortcut backstage |
| PLA029-DRESS-01 | Dressing/green room, T5 | Private performer area | State controlled by authorised event crew | No unconsented resident likeness/private activity |
| PLA029-TECH-01 | Lighting/sound control, T5 | Staff-only booth/control zone | Approved show cues only | No user-accessible hazardous controls |
| PLA029-CAPTION-01 | Caption/subtitle display, T1/T2 | Visible from audience positions | Synced authored captions | Captions not obstructed by stage FX |
| PLA029-AUDDESC-01 | Audio-description/transcript channel, T2 | Optional audience channel | User-controlled audio/text alternatives | Sound-off and hearing-access alternatives |
| PLA029-EVENT-01 | Event state record, T1/T3 | Logical system object | Setup, doors-open, performance, exit, reset, cancelled states | One canonical schedule; missed content recoverable |
| PLA029-CROWD-01 | Bounded audience presentation, T1 | Instanced/low-cost crowd positions; no collision crowd wall | Event occupancy visual only | Never simulate an always-full venue |
| PLA029-EXIT-01 | Exit/egress markers, T0/T2 | Unobstructed; route authority owns validity | Clear audience exit after show | Safety review before production |

**Event and rights contract:** every performance requires approved title, language, content suitability, cast/voice permissions, duration, accessibility provisions and replay/recap policy where story or learning matters. No resident is automatically a performer. Respect script, music, likeness and voice rights. Missed events cause no guilt, loss or irreversible essential progression.

## 4. PLA-030 — Art / Music / Creative Studio

**Identity:** flexible shared workspace for supported forms of creative expression. The catalogue label does not promise every art form or professional-grade audio/art tools at launch.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA030-ENTRY-01 | Public studio entrance, T2 | Accessible public threshold | Enter/exit and truthful open state | No locked essential learning |
| PLA030-WORKTABLE-01 | Adaptable worktable, T2/T3 | Clear approach, seated/standing use and accessible height variants | Start/stop a supported creative session | Work surface not treated as a generic quest station |
| PLA030-SEAT-01 | Studio seating/stool, T0/T2 | Stable placement; clear circulation | Sit/leave | No obstructed paths |
| PLA030-MATERIAL-01 | Approved low-risk material set, T2/T3 | Public/supervised access only as approved | Select from bounded supported catalogue | No unsupported toxicity/allergy/safety claims |
| PLA030-TOOL-01 | Creative tool set, T2/T3/T5 | Tiered access; restricted tools stay behind staff boundary | Only explicitly supported safe actions | No implied real-world safe handling |
| PLA030-CANVAS-01 | Drawing/visual workspace, T3 | Touch target and work area remain legible | Create/edit with undo and save/recovery | Scope and performance tested on Android |
| PLA030-MUSIC-01 | Optional music-making station, T3 | Include only if media scope supports it; acoustically separated | Bounded original sound-making controls | Do not imply playback of existing copyrighted songs |
| PLA030-ACOUSTIC-01 | Acoustic divider/treatment, T0/T1 | Physical zone boundary; no route obstruction | Sound-zone state | Quiet creative work and neighbours protected |
| PLA030-DISPLAY-01 | Rotating display wall/shelf, T2 | Public display only for consented works | Inspect/display approved work | Creator controls visibility and withdrawal |
| PLA030-PRIVATE-01 | Private work storage, T5/T2 | Private by default; access controlled | Save/retrieve own work | No automatic sharing or resident access |
| PLA030-CAPTURE-01 | Digital capture/export station, T2 | Use only if actual app capability exists | Save/export/delete with explicit confirmation | Do not promise unsupported export formats |
| PLA030-INSTRUCTION-01 | Workshop brief/instruction board, T2 | Public, optional | Display authored creative brief | Language objective separate from artistic quality |
| PLA030-SOUND-01 | Room ambience/audio zone, T1 | User-controlled sound | Bounded ambience and quiet mode | No repeated loud loops or mandatory audio |

**Ownership contract:** creations are private unless the learner explicitly chooses sharing. Any resident work needs its own consent record. Provide save/recovery and deletion controls before inviting meaningful creation. Assess language only when a separate language task measures it; never score artistic quality as language proficiency.

## 5. PLA-031 — Makers' Workshop / Repair Place

**Identity:** practical place for bounded making, maintenance and repair demonstrations. It is not a hazardous factory, universal upgrade station or source of real-world repair guarantees.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA031-ENTRY-01 | Public entrance, T2 | Public threshold and clear approach | Enter/exit | No access through service doors |
| PLA031-CONSULT-01 | Public consultation counter, T2 | Public side separated from staff work zone | Describe a fictional item/problem and receive approved service scope | No invented diagnosis or repair guarantee |
| PLA031-DEMO-01 | Demonstration bay, T2/T3 | Public observation boundary; supervised interaction only | Watch/participate in authored safe simulation | Clear observer vs participant state |
| PLA031-BENCH-01 | Supervised workbench, T3 | Stable collision; accessible work-height option | Bounded simulated task | No hazardous real-world instruction |
| PLA031-TOOL-01 | Tool family, T5/T3 | Restricted or supervised access according to reviewed task | Tool action exists only in approved task definition | No unsupervised dangerous equipment |
| PLA031-MATERIAL-01 | Approved material bins, T2/T3/T5 | Public demo subset vs staff-only stock | Select only safe authored materials | No invented chemical/material properties |
| PLA031-STORAGE-01 | Locked tool/material storage, T5 | Staff-only; opaque where required | Operations-controlled access | No learner rummaging or collecting |
| PLA031-VENT-01 | Ventilation/dust-control system, T1/T5 | Building system; no interaction by default | Environmental/operations state | Qualified design review; no safety certification implied |
| PLA031-PPE-01 | Protective equipment display, T2/T5 | Staff-issued/supervised; not decorative costume props | Show approved task-specific requirements | No false assurance that equipment makes any task safe |
| PLA031-SIGN-01 | Safety/service scope signage, T2 | Public and work-zone signs; readable | Display reviewed rules and service limits | Accurate, consistent, accessible instructions |
| PLA031-REPAIR-01 | Repair-state presentation, T1/T3 | Logical object attached to an authored fictional item | Explicit states: received, assessed (scripted), in progress, completed, not serviceable | No claim of real-world electrical/structural safety |
| PLA031-QUEUE-01 | Waiting/collection point, T0/T2 | Public waiting area outside work aisle | Display only confirmed status | No fabricated completion time |
| PLA031-EXIT-01 | Public exit/clear aisle, T0 | Unobstructed circulation | Navigation only | Access and emergency egress review |

**Safety contract:** AI cannot invent a repair diagnosis, claim an item is safe, or provide hazardous step-by-step real-world instructions. A fictional repair task must be bounded, authored, reversible where appropriate and explicitly distinguished from real-world advice.

## 6. Cross-place district integration

### 6.1 Public, staff and private boundaries
- Museum display areas are public; archive originals and conservation storage are restricted.
- Theatre audience/foyer are public; backstage, dressing and control spaces are restricted.
- Creative studio access is shared but creations are private by default; public display requires consent.
- Makers' workshop separates consultation/observation, supervised participation and restricted tool/storage zones.
- Signs, doors and collision must agree with the canonical access and route authority.

### 6.2 Distinct venue identities
- Library (PLA-027): reading, reference and study.
- Museum (PLA-028): curated local memory and interpretation.
- Theatre (PLA-029): audience performance and authored events.
- Creative studio (PLA-030): experimentation and expression.
- Makers' workshop (PLA-031): practical making, repair and bounded demonstrations.
No venue should become a duplicate of another or a generic lesson/quest dispenser.

### 6.3 Calendar and resident continuity
All venues read one canonical world clock and authored event calendar. Setup, open, active, close, maintenance and cancellation states must be explicit. Off-screen activity resolves through bounded state changes; no permanent crowds or always-on resident attendants. Specialist duties and optional social-presence slots remain separate. Residents retain privacy, off-duty time and the right not to perform.

### 6.4 Learning integrity and event fairness
Optional focused learning requires a named objective, target language/variety, learner action, valid evidence, feedback and accessible alternative. Posters, exhibits, performances, creative play and passive observation are not mastery evidence. Essential curriculum must have repeatable access independent of event attendance, purchase or upgrade.

### 6.5 Content, privacy and rights
- Museum records need provenance, curator, version, canon classification and consent.
- Theatre content needs script/music/voice/likeness permissions and suitability review.
- Creative works need explicit ownership, visibility and deletion rules.
- Workshop advice must remain within reviewed fictional tasks.
- Generative dialogue may use approved public information only; it cannot invent canon, private resident facts, service status, rights or safety guarantees.

### 6.6 Android presentation
Use tiered detail: district silhouettes at distance; recognizable entries and limited people on approach; selected interiors and close props only at interaction range; bounded crowd states for events. Prefer instanced audience presentation, readable text, captions/transcripts, sound controls, reduced motion and low-cost interaction states. Measure transparent exhibit cases, stage lighting, crowd rendering, studio media and tool animation on target Android devices.

## 7. Validation before production

- [ ] Reconcile all IDs with Volume 4 dossiers and the canonical place register.
- [ ] Approve founding museum collection, provenance and resident/learner consent model.
- [ ] Approve theatre event catalogue, cast/voice/music/script rights and replay policy.
- [ ] Decide supported creative media and implement save/recovery/privacy controls before creation features.
- [ ] Approve workshop service scope, tool/material safety and staff-only zones.
- [ ] Confirm resident specialist assignments against routines and social-presence rules.
- [ ] Survey building footprints, public/service routes, noise adjacency, accessible circulation and egress.
- [ ] Assign final transforms, dimensions, collision proxies and interaction volumes.
- [ ] Attach asset provenance/licences and approved audio/animation sources.
- [ ] Test captions, transcripts, sound-off, reduced motion, crowd limits and Android performance.
- [ ] Obtain qualified safety/accessibility review where required and product-owner approval.

**Readiness:** four additional place inventories are drafted. This does not mean the venues, objects, content, assets, safety systems or interactions are implemented or approved.
