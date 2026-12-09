# Emerald Valley — Detailed Object Inventory, Batch 11: Local Services, Library and Learner Plots

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-004 Bakery; PLA-005 General Shop; PLA-006 Community Room/Notice Point; PLA-020 Learner Plot Pocket A; PLA-021 Learner Plot Pocket B; PLA-022 Learner Plot Pocket C; PLA-027 Library.  
**Authority:** Canonical Place Register; Canonical Place Dossiers Volumes 1–3; Residential and Housing Masterplan; Household/Resident registers; Services and Occupations Matrix; Living Calendar; Interactive Objects and Physical Environment Blueprint.  
**Boundary:** logical object IDs and behaviour contracts only. No final menu, stock, prices, opening hours, plot count/allocation, economy, build catalogue, library lending system, content rights or production implementation is approved.

## 1. Shared contract

Every production object requires stable ID, parent PLA ID, semantic asset key, family, interaction tier, access class, collision profile, interaction anchor, authoritative state owner, animation/audio profile, persistence, environment response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

**Tier shorthand:** T0 static; T1 ambient/state; T2 explicit inspect/use; T3 bounded optional activity; T4 separately authored and assessed curriculum; T5 staff/restricted. Everyday visits, browsing, reading for pleasure, decorating and casual conversation are not automatic mastery evidence. Basic services and essential learning cannot depend on points, purchases, property ownership or chores.

## 2. PLA-004 — Bakery / Food Counter

**Identity:** specialist neighbourhood bakery with visible craft identity and takeaway counter; distinct from the sit-down café (PLA-002), market (PLA-003) and general shop (PLA-005).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA004-FRONT-01 | Street frontage/signage, T0/T2 | Public approach; signage readable at phone scale | Orientation | Clear bakery identity |
| PLA004-ENTRY-01 | Customer entrance, T2 | Public threshold and door collision | Enter/exit/open state | Queue never blocks route |
| PLA004-DISPLAY-01 | Product display counter, T2 | Customer side public; staff side restricted | Browse only approved catalogue | No invented menu or stock |
| PLA004-ORDER-01 | Service counter, T2 | Accessible customer approach | Request/confirm authored item | No invented prices or availability |
| PLA004-CUSTOMER-01 | Customer circulation/standing area, T0 | Clear, non-forced queue path | Visit/leave | Accessible turning |
| PLA004-PREP-01 | Visible preparation zone, T1/T5 | Staff-only behind safe threshold | Bounded craft animation | No learner handling equipment |
| PLA004-EQUIP-01 | Bakery equipment family, T5 | Restricted collision and access | Staff-only state | No unsafe food-preparation interaction |
| PLA004-STOCK-01 | Ingredient/product storage, T5 | Staff-only | Stock state from authored catalogue | No invented ingredient/allergen data |
| PLA004-DELIVERY-01 | Delivery/waste access, T5 | Service route separated from public entry | Scheduled service state | No route conflict |
| PLA004-SEAT-01 | Limited optional seat, T2 | Only if role remains distinct from café | Sit/leave | No forced hospitality duplication |
| PLA004-LIGHT-01 | Display/interior lighting, T1 | Visual state | Day/open state | No glare |
| PLA004-INFO-01 | Product label/menu, T2 | Public-facing | Show reviewed name/description/price only if approved | Ingredient/allergen claims require verification |

**Service truth:** preparation, open service, quieter/restock, closing and maintenance are candidate states. Resident dialogue may not invent hours, stock, ingredients, allergen safety, price, dietary claims or food safety. If data is unknown, the system must say so or avoid the claim.

## 3. PLA-005 — General Shop

**Identity:** compact everyday convenience retailer with a curated essentials range; not a supermarket, market stall, souvenir store or universal catalogue.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA005-FRONT-01 | Street frontage/window display, T0/T2 | Public approach | Orientation | Local convenience identity |
| PLA005-ENTRY-01 | Customer entrance, T2 | Public threshold | Enter/exit/open state | No door/collision mismatch |
| PLA005-AISLE-01 | Sales-floor aisle set, T0 | Clear accessible aisles and turning | Browse | No dead ends or blocked mobility |
| PLA005-SHELF-01 | Product shelving, T2 | Public-facing shelves | Browse authored catalogue | No unapproved regulated/unsafe stock |
| PLA005-COUNTER-01 | Checkout/service counter, T2 | Accessible public side; staff side restricted | Fictional transaction only if economy approved | Transparent total/confirmation |
| PLA005-CATALOGUE-01 | Item availability state, T1/T2 | Logical object | Authored stock state | No generated promises of stock |
| PLA005-STOCK-01 | Stockroom/receiving, T5 | Staff-only | Replenishment state | No learner access |
| PLA005-DELIVERY-01 | Delivery/service access, T5 | Separate from public circulation | Approved delivery state | No pedestrian conflict |
| PLA005-NOTICE-01 | Shop-specific service notice, T2 | Public-facing | Display shop information only | Does not replace PLA-006 civic notices |
| PLA005-SECURITY-01 | Staff/security records, T5 | Restricted/opaque | No public interaction | No surveillance-style learner mechanic |
| PLA005-EXIT-01 | Public exit, T0/T2 | Clear accessible route | Exit | No obstruction |

**Commerce truth:** browsing may work without economy. If purchases are enabled, currency, cost, confirmation, persistence and cancellation/return rules must be explicit. No real-money ambiguity, artificial scarcity, timed pressure or curriculum gate.

## 4. PLA-006 — Community Room / Notice Point

**Identity:** modest indoor civic room for small gatherings, clubs, information sessions and community coordination; not a commercial venue, classroom replacement or endless quest board.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA006-ENTRY-01 | Public entrance, T2 | Accessible threshold | Enter/exit | Public access distinct from event booking |
| PLA006-FOYER-01 | Notice foyer, T0/T2 | Public even when room is booked/closed | Read current public notices | Notices remain accessible |
| PLA006-NOTICE-01 | Curated notice board, T2 | Public-facing | Show finite, authored notices | Every notice has owner/source, version and expiry |
| PLA006-ROOM-01 | Flexible community room, T2/T3 | Public during approved open/session state | Attend, observe, leave | No mandatory attendance |
| PLA006-TABLE-01 | Movable tables, T2 | Collision/clearance follows layout state | Arrange only in approved event setup | Clear accessible circulation |
| PLA006-SEAT-01 | Stackable/flexible seating, T2 | Safe stored/active state | Sit/leave | No blocking exit |
| PLA006-AV-01 | Presentation/audio equipment, T5/T2 | Organizer-controlled | Captions/transcripts for public session | No audio-only essential information |
| PLA006-STORE-01 | Organizer storage, T5 | Staff/authorized organizer only | Setup state | No learner access to keys/private records |
| PLA006-EXIT-01 | Emergency exit/egress, T0 | Unobstructed | Exit route | Qualified egress review |
| PLA006-EVENT-01 | Session/event state record, T1/T2 | Authoritative calendar | Setup, open, active, close, cancelled | Missed events recoverable |
| PLA006-MODERATION-01 | Learner notice submission/moderation, T5/T2 | Not enabled until policy exists | Explicit submission/approval/withdrawal | Privacy, deletion and abuse controls |

**Notice governance:** each notice needs source/owner, publication status, validity window/expiry, audience, accessibility and moderation policy. The board is not a feed of personal resident details or endless tasks. Closed/booked room never hides essential public notices.

## 5. PLA-020 — Learner Plot Pocket A

**Identity:** candidate persistent owner-controlled development pocket. Public approach remains public; plot interior is owner-controlled. It is separate from resident homes and Cassidy's home.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA020-APPROACH-01 | Public approach path, T0 | Remains continuous and public | Route state | No private driveway blocking neighbours |
| PLA020-BOUNDARY-01 | Plot boundary, T0/T2 | Clear owner/public edge; collision matches | Inspect boundary | No overlap with homes/ecology/routes |
| PLA020-GATE-01 | Owner entry, T2 | Owner-controlled plot threshold | Enter/exit | No accidental access to adjacent property |
| PLA020-BUILDABLE-01 | Buildable envelope, T0/T2 | Authored placement volume | Preview valid placement zones | No building outside approved bounds |
| PLA020-FOUNDATION-01 | Foundation/terrain fit, T0/T3 | Conforms to slope and plot rules | Preview/confirm | No floating, clipping or unsafe terrain cut |
| PLA020-PLACEMENT-01 | Object placement anchor, T3 | Grid/snap and collision constraints | Preview, rotate, confirm/cancel | Touch-friendly precision |
| PLA020-DECOR-01 | Cosmetic object family, T2/T3 | Owner plot only | Place/move/remove | Optional; no curriculum benefit assumed |
| PLA020-UNDO-01 | Undo/recovery control, T2 | UI/system object | Revert eligible changes | Clear recovery semantics |
| PLA020-PERSIST-01 | Versioned plot state, T1/T5 | Durable owner-specific data | Save/recover after interruption | No loss on absence or update failure |
| PLA020-SERVICE-01 | Utilities/service boundary, T5 | Only approved service connections | State from property system | No invented utility capability |

## 6. PLA-021 — Learner Plot Pocket B

**Identity:** second candidate plot pocket, not automatically a copy or guaranteed second owned property. Final purpose may be alternative starting location, separate neighbourhood option, later optional plot or merged/deferred anchor.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA021-APPROACH-01 | Public approach path, T0 | Public route continuity | Route state | No access through private gardens |
| PLA021-BOUNDARY-01 | Plot/cluster boundary, T0/T2 | Clear owner/public separation | Inspect candidate bounds | No displacement of homes/habitat |
| PLA021-TERRAIN-01 | Terrain/plot profile, T0 | Surveyed final terrain required | Preview available buildable surface | Distinct terrain and view from Pocket A |
| PLA021-ALLOCATION-01 | Plot allocation record, T5 | Account/owner-bound state | Allocation only after approved policy | No assumption of multiple properties |
| PLA021-BUILDABLE-01 | Buildable envelope, T0/T2 | Approved plot-specific bounds | Preview | No generic copy of A geometry |
| PLA021-PLACEMENT-01 | Placement anchor family, T3 | Collision/clearance and neighbour setbacks | Preview/confirm/cancel | No blocked public path |
| PLA021-UNDO-01 | Undo/recovery, T2 | UI/system | Revert eligible changes | Same recovery guarantee as A |
| PLA021-PERSIST-01 | Persistent plot state, T1/T5 | Owner-specific durable data | Save/load | No absence loss |
| PLA021-DEFER-01 | Deferred/merged anchor state, T5 | Hidden/non-interactive if not released | No false ownership promise | Honest UI and map |

## 7. PLA-022 — Learner Plot Pocket C

**Identity:** third candidate plot location, pending proof that three pockets improve choice without fragmenting the residential fabric. The learner is not assumed to own all pockets.

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA022-APPROACH-01 | Public approach path, T0 | Connects to approved public street | Route state | No private garden traversal |
| PLA022-BOUNDARY-01 | Plot boundary, T0/T2 | Owner/public edge | Inspect boundary | No household or ecology conflict |
| PLA022-TERRAIN-01 | Terrain profile, T0 | Final map/terrain survey required | Preview plot suitability | Brookside/residential context verified |
| PLA022-ALLOCATION-01 | Plot allocation record, T5 | Owner-bound and policy-controlled | Allocate only after portfolio decision | No multiple-property pressure |
| PLA022-BUILDABLE-01 | Buildable envelope, T0/T2 | Plot-specific | Preview allowed zones | No route/utility/ecology conflict |
| PLA022-PLACEMENT-01 | Placement anchor family, T3 | Safe snap/collision constraints | Preview/confirm/cancel | Android touch tolerance |
| PLA022-UNDO-01 | Undo/recovery, T2 | UI/system | Revert eligible changes | Consistent property system |
| PLA022-PERSIST-01 | Persistent plot state, T1/T5 | Durable owner-specific data | Save/load/recover | No loss on absence |
| PLA022-PORTFOLIO-01 | A/B/C portfolio decision, T5 | Product configuration | Select one or more anchors only after approval | No assumption of all-three ownership |

**Property system invariant across A/B/C:** no plot is required for belonging, learning, resident relationships, Cassidy's story, basic services or world exploration. Empty/undeveloped land is a valid choice. No daily upkeep, absence decay, forced construction, artificial scarcity or manipulative timer. Any cost/effect must be previewed before confirmation and reversible where feasible. Missing assets or save failure must restore a valid previous state.

## 8. PLA-027 — Library

**Identity:** public reading, listening, discovery and civic knowledge venue; calm and welcoming, not a compulsory classroom. Distinct from community room (PLA-006), museum (PLA-028) and school resource room (PLA-051).

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA027-ENTRY-01 | Public entrance/orientation, T2 | Accessible threshold | Enter/exit | Clear opening/closed state |
| PLA027-DESK-01 | Welcome/service desk, T2/T5 | Public approach; staff side restricted | Ask for help finding public content | No invented staff authority |
| PLA027-SHELF-01 | General reading shelves, T2 | Public browsing paths | Browse curated catalogue | Distinguish authored content from background books |
| PLA027-BOOK-01 | Fully authored reading item, T2/T4 | Public content item with rights metadata | Read with adjustable text | Source, author, language variety, level and version |
| PLA027-BACKGROUND-01 | Representative shelf stock, T0 | Visual-only | No false open/read affordance | Honest depth cues |
| PLA027-QUIET-01 | Quiet reading area, T2 | Separated from group zone | Sit/read/leave | Low-stimulation use |
| PLA027-MEDIA-01 | Listening/media station, T2 | Public, optional audio | Play/pause/stop with transcript/captions | Sound-off alternative |
| PLA027-TABLE-01 | Flexible reading/group table, T2/T3 | Accessible approach | Optional group session | No forced participation |
| PLA027-FAMILY-01 | Family/children zone, T2/T5 | Include only after audience/safeguarding decision | Bounded approved activity | No assumed age profile or child messaging |
| PLA027-STAFF-01 | Staff work area, T5 | Staff-only | Operational state | No learner access |
| PLA027-ARCHIVE-01 | Archive/records storage, T5 | Restricted/private | No public interaction | No private resident records |
| PLA027-CATALOGUE-01 | Curated collection catalogue, T2 | Public discovery layer | Search approved entries | No fabricated titles or citations |
| PLA027-NOTE-01 | Learner-owned note/phrase archive, T2/T5 | Private by default | Save/delete/export under approved retention policy | No resident browsing by default |
| PLA027-EVENT-01 | Reading/story session state, T1/T2 | Calendar-owned | Open/active/closed/cancelled | Missed events recoverable |
| PLA027-ACCESS-01 | Reading accessibility controls, T2 | UI/content layer | Font size, spacing, contrast, captions/audio | Accessible alternatives baseline |

**Content integrity:** interactive texts/audio require source/author, rights, language variety, level, version and accessibility metadata. Generated text must not be presented as a published book or cited source. Reading history and notes are private personal data with clear retention/export/deletion policy. Lending/returns are not shown unless a real library system is designed.

## 9. Cross-place integration

### 9.1 Local service distinctions
Bakery craft and takeaway service, general shop convenience retail and community room civic coordination remain separate. Public notices at PLA-006 have a finite, moderated, sourced lifecycle. No business data is invented by resident dialogue.

### 9.2 Learner property and village fabric
Plot pockets are candidate parent anchors, not a final promise of three simultaneous properties or a fixed plot count. Final A/B/C decision must compare terrain, neighbourhood fit, public route, utility feasibility, ecology, visual diversity and Android asset budget. No resident home, Cassidy's private home, public building or habitat is displaced.

### 9.3 Library and learning architecture
Library content supports optional reading/listening and explicitly linked curriculum tasks. Library attendance is not proficiency evidence. The ordered curriculum remains available outside library hours and without paid/upgrade access.

### 9.4 Android and persistence
Use bounded shop interiors, small catalogues, curated library content, simple room layout states and semantic buildable assets. Property save records are versioned and recoverable; large decorations stream by distance. Text rendering, shelves, display glass and plot placement are profiled on target Android devices.

## 10. Validation before production

- [ ] Approve bakery menu/cultural direction and verified ingredient/allergen information policy.
- [ ] Approve general-shop catalogue, regulated-product exclusions, economy and transaction rules.
- [ ] Approve community-room notice moderation, privacy, expiry and event ownership.
- [ ] Decide whether PLA-020/021/022 are multiple neighbourhoods, alternatives, later options or merged/deferred anchors.
- [ ] Define plot allocation, build catalogue, cost/effect, undo, persistence, service/utility and anti-pressure rules.
- [ ] Approve library collection, rights, content tiers, lending model, staff and personal archive retention.
- [ ] Reconcile residents/households, routes, service operations and place schedules.
- [ ] Survey footprints, public access, accessible circulation and staff-only zones.
- [ ] Assign final transforms/collision, interaction anchors, asset provenance/licences and Android budgets.
- [ ] Product-owner approval before implementation.

**Readiness:** seven additional place inventories are drafted. No menu, stock, economy, plot portfolio, library collection, staffing, assets, final geometry or implementation is approved.
