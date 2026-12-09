# Emerald Valley — Detailed Object Inventory, Batch 13: Cinema and Personal Theatre

**Status:** semantic object inventory proposal; not implementation-approved.  
**Coverage:** PLA-056 Emerald Valley Cinema and Personal Theatre.  
**Authority:** Canonical Place Register; Cinema and Personal Theatre Blueprint; Complete Place and Landmark Masterplan; Route Segment and Access-Class Register; Interactive Objects and Physical Environment Blueprint; UX and Accessibility; Technical Architecture; Privacy specification.  
**Boundary:** logical IDs and behaviour contracts only. No final footprint, architecture, capacity, asset, fire approval, playback engine or Android compatibility is claimed.

## 1. Shared contract

The cinema is a separate place from PLA-029 community performance theatre. Public lobby/foyer and approved screening rooms are visitor spaces; projection/control, staff, storage and service areas are restricted. The venue is optional leisure/culture and never a learning, purchase, collection, attendance or progression gate.

Personal media is selected explicitly by the learner and played locally. No upload, cloud copy, sharing, AI analysis, analytics of content/metadata, resident memory or learning assessment is permitted by default.

All production objects require stable ID, parent place ID, semantic asset key, family, interaction tier, access class, collision profile, interaction/state contract, state owner, animation/audio profile, persistence, environmental response, LOD class, accessibility alternative, asset provenance/licence and acceptance tests.

## 2. PLA-056 — Emerald Valley Cinema and Personal Theatre

| Proposed object ID | Family / tier | Access and physical contract | Interaction/state contract | Acceptance focus |
|---|---|---|---|---|
| PLA056-ENTRY-01 | Street entrance, T0 | Public approach; clear threshold | Enter/leave | Legible entrance, no street blockage |
| PLA056-POSTER-01 | Programme poster case, T2 | Public-facing; approved authored art only | Read current fictional programme | Rights/provenance, readable text |
| PLA056-FOYER-01 | Foyer circulation, T0 | Public; accessible clear path | Navigate/arrive | No bottleneck |
| PLA056-INFO-01 | Programme information display, T2 | Public | Browse approved screenings | No invented showtimes/capacity |
| PLA056-BOXOFFICE-01 | Reception/entry desk, T2 | Public side only | Ask/read; no mandatory purchase | Staff side restricted |
| PLA056-CONCESSION-01 | Optional concession counter, T2/T3 | Public customer side; service side restricted | Optional fictional interaction | Never a playback gate |
| PLA056-SEATING-01 | Foyer seating, T2 | Public rest seats | Sit/stand/leave | Accessible companion spaces |
| PLA056-SCREEN-01 | Main screening room, T0 | Controlled visitor access; clear aisle and exits | Enter/exit room | Egress and capacity review |
| PLA056-SCREEN-02 | Small screening/personal room, T0 | Private session; no public view into playback | Enter/exit room | Single-user privacy |
| PLA056-SEAT-01 | Auditorium seat set, T2 | Collision and spacing by approved layout | Sit/stand | Accessible seat mix |
| PLA056-SEAT-02 | Accessible seating/companion anchors, T2 | Integrated accessible locations | Sit/transfer/companion | Turning, transfer and companion space |
| PLA056-SCREEN-03 | Projection surface, T1/T2 | Room-owned display surface | Render selected screening | No public exposure of private media |
| PLA056-PLAYER-01 | Local playback controller, T3 | Private session only | Select/pause/seek/resume/stop | Explicit user action, local-only |
| PLA056-PICKER-01 | System media picker trigger, T3 | Invokes platform picker; no gallery scan | User selects one item | No broad permission request |
| PLA056-URI-01 | Selected content URI session, T3 | Ephemeral least-privilege access | Open/read selected item only | Revocation and cleanup |
| PLA056-CAPTIONS-01 | Caption/subtitle controls, T2 | Private player controls | Enable/disable/select where supported | Clear accessible controls |
| PLA056-AUDIO-01 | Audio/volume control, T2 | Device/session controls | Volume/mute/audio focus | Safe defaults and audio focus |
| PLA056-FIT-01 | Screen fit/display mode, T2 | Private player controls | Fit/fill/original where supported | No forced crop |
| PLA056-EXIT-01 | Playback exit control, T2 | Always reachable | Stop and return to room/foyer | Reliable state recovery |
| PLA056-BOOTH-01 | Projection/control booth, T0 | Staff-only; not visitor navigation | Authorized venue operation | Restricted boundary |
| PLA056-STAFF-01 | Staff/service room, T0 | Staff-only | Operational state only | No public shortcut |
| PLA056-EXIT-02 | Emergency exit/wayfinding, T0/T2 | Clear egress; engineering review | Emergency guidance | No blocked exits or dark-route hazards |
| PLA056-LIGHT-01 | House/aisle lighting, T1 | Room-controlled; egress remains visible | Pre-show/during/exit state | No strobe; safe egress |
| PLA056-ACOUSTIC-01 | Acoustic treatment, T0 | Fixed environment | Room sound response | No excessive audio claim |
| PLA056-ACCESS-01 | Accessible route/door/turning zones, T0 | Continuous accessible path subject to review | Navigate | Measured access, not assumed |
| PLA056-QUIET-01 | Quiet waiting nook, T2 | Public foyer | Rest without screening | No pressure to watch |
| PLA056-CLOSURE-01 | Venue closure/maintenance marker, T2 | Public approach | Explain closure and alternatives | No stranding |

## 3. State and privacy rules

- Personal video state is session-scoped; no content, thumbnail, transcript, title, file path or metadata enters world canon, resident memory, learning records or analytics.
- A selected URI is a capability, not a general media-library grant. Release it when the session ends unless the user explicitly chooses a separately explained persistent-access feature.
- Temporary buffering is bounded and cleared. Never silently make a durable copy.
- Residents and other learners cannot see or react to private playback.
- No recording, capture, screenshot export, clip extraction, multi-user stream or remote relay is included.
- Authored cinema content has its own rights and suitability records; local personal playback does not imply public-performance rights.

## 4. Access, collision and performance

- Public path: entrance → foyer → selected screening room; staff route is separate.
- Screening-room collision includes seats, aisle clearance, door swing and accessible turning spaces.
- Dark-room lighting must preserve readable exits and collision-safe movement.
- The screen is a bounded rendering surface; do not render video on world-facing public screens.
- While playback is active, suspend unnecessary high-cost world simulation and preserve a recoverable world state.
- Use an Android-tested video surface/decoder path; avoid rendering every video frame through the 3D scene graph if a native surface is more efficient.
- Define fallback for unsupported codecs, HDR, subtitles, large files, revoked URI, cloud provider delay, app backgrounding and low memory.
- Keep world ambience ducked or muted during playback according to user controls; restore it safely on exit.

## 5. Acceptance checks

- PLA-056 is not conflated with PLA-029.
- Public and staff-only circulation is enforced.
- No personal media is uploaded, shared, analysed, remembered or assessed.
- Picker is invoked only after user action; only selected media is accessed.
- No broad gallery scan or unnecessary permission prompt.
- Player failure, interruption, revocation and exit recover safely.
- Captions, audio, orientation, controls, aisle/exit lighting and accessible circulation are tested.
- No ticket, concession, points, property, attendance or lesson gates access.
- All dimensions, object quantities, transforms, licences, egress and device performance remain open until reviewed.

**Readiness:** proposed object inventory only; no geometry, safety, rights or device certification.



## 6. Distinct auditorium object families

The object inventory must support three different room identities under PLA-056 without duplicating venue-level operations:

| Room family | Distinct object families | Interaction/state notes |
|---|---|---|
| Classic Screen | Standard screen frame, comfortable seat rows, aisle markers, wall acoustic panels, warm house lights | Public programme state; seat/aisle collision; caption and accessible seating support |
| Grand Screen | Large panoramic screen frame, deep auditorium volume, immersive audio zones, acoustic wall/ceiling treatment, stepped seating/aisle lighting | Large-format presentation state; controlled audio intensity; no unverified projection/certification claims |
| Premiere Lounge | Recliner/lounge seating, side tables where safe, low-glare lighting, refined acoustic treatment, wider personal-space layout | Boutique room state; recliner interaction only if physically validated; no purchase/service gate |
| Private Personal Theatre | Private room marker, local player surface, session controls, captions, URI session, exit/cleanup state | Single-user local playback; private from residents/public programme; no upload, sharing or analytics |

Shared venue systems (foyer, programme, ticket/entry state if later approved, staff circulation, maintenance, fire/egress, accessibility signage) remain single canonical systems. Do not clone them per auditorium without a real operational need.

Every room must have its own seat/aisle/exit collision layout and accessibility review. The inventory remains semantic; exact counts, transforms, dimensions, capacity, material, asset provenance and acoustic performance are not yet approved.
