# Emerald Valley — Canonical Place Dossiers, Volume 9: Cinema and Personal Theatre



> **Spatial-dimension authority (9 Dec 2026):** Metric placement, site envelopes, building footprints/heights, landscape extents/elevations, water dimensions and route widths/lengths are governed by the [Dimensioned World Layout and Placement Specification](EMERALD_VALLEY_DIMENSIONED_WORLD_LAYOUT_AND_PLACEMENT_SPEC.md). This dossier remains authoritative for cinema behavior and interaction design; older statements that exact physical dimensions/scale are still wholly open are superseded. Dimensions are authored design values, not survey or tested runtime geometry.

**Status:** Working candidate dossier; not approved for implementation.  
**Coverage:** PLA-056 Emerald Valley Cinema and Personal Theatre.  
**Dependencies:** Canonical Place Register, Complete Place and Landmark Masterplan, Relative Coordinate Atlas, RTE-23 Route Segment Register, Cinema and Personal Theatre Blueprint, Batch 13 Object Inventory, Visual Identity, UX and Accessibility, Technical Architecture, Privacy/Synchronization, Audio/Voice and World Simulation.

## 1. PLA-056 — Emerald Valley Cinema and Personal Theatre

**Candidate anchor:** (755,480), Learning and Culture Quarter. Provisional relative coordinate only; final placement requires map/route/footprint review.

### 1.1 Identity and purpose

A dedicated cinema for authored film screenings and private personal video playback. It adds a different cultural experience from live theatre, museum/archive, creative studio and mall.

**Do not conflate:**
- PLA-029 Theatre: live performance, rehearsal, stage, audience and backstage.
- PLA-028 Museum/Local Archive: curated exhibits, provenance and historical interpretation.
- PLA-030 Art/Music/Creative Studio: making and private creative work.
- PLA-053 Mall: indoor retail and public amenities.
- PLA-056 Cinema: film exhibition and private local video playback.

### 1.2 Spatial character

The exterior should read immediately as a cinema without becoming a generic oversized entertainment complex. Proposed sequence:
1. Distinct street frontage, marquee/signage and poster cases.
2. Public entrance and foyer with programme display and optional quiet seating.
3. Public circulation to screening rooms.
4. One main auditorium and one smaller personal screening room as candidates; final number/scale is open.
5. Integrated accessible seating and companion spaces.
6. Clearly separated projection/control booth, staff room, storage and service access.
7. Legible exit/egress paths, aisle lighting and emergency information.

Architecture, façade, materials, signage, auditorium dimensions, capacity and interior visual references remain open for design review.

### 1.3 Daily life and operations

The venue may host authored, rights-cleared screenings, occasional film events and ordinary visitor activity. A fictional programme board must use approved schedule data; do not invent showtimes, capacity or staffing. The cinema can be quiet or closed without becoming an empty failure state.

No permanent crowd, forced queue, compulsory ticket purchase, concession purchase, daily attendance or reward loop. Optional concessions are atmosphere/role-play only unless a transparent economy is separately approved.

### 1.4 Personal theatre mode

A visitor may select a video from their own device and watch it privately in a cinema-style room. The initial design is single-device, single-user, local playback. It does not imply that Cassidy, residents or other learners can see the video.

The Android system picker grants access to a user-selected item; the application should not scan the gallery or request broad library permission for the core path. The selected URI is session-scoped by default. Personal media is not uploaded, shared, transcribed, analysed, used for learning assessment, added to resident memory or sent to analytics. Any temporary buffer must be bounded and cleared.

The player provides pause, resume, seek where supported, volume/mute, captions where supported, screen-fit options, explicit stop/exit and safe interruption recovery. Unsupported codec, revoked access, moved file, provider delay, low memory or playback failure must be explained without destructive conversion or upload.

### 1.5 Access and privacy

- Public: entrance, foyer, approved screening rooms, public toilets/amenities only if separately specified.
- Restricted: projection booth, staff room, storage, technical controls and service route.
- Private media is visible only to the learner's local player; never to public world screens, residents, remote users or social feeds.
- No capture, recording, clipping, remote relay, watch-party or broadcast in initial scope.
- Authored screenings require ownership/licensing, age/suitability, caption, localization and review records.

### 1.6 Learning and leisure

Visiting the cinema and watching personal videos are leisure, not evidence of language mastery. Optional authored language/culture screenings may have a separately labelled study companion activity; attendance or passive viewing does not silently count as assessment.

### 1.7 Environment and presentation

Use acoustic transitions from street to foyer to auditorium. House lights may dim during playback, but aisle/exit visibility and safe movement remain legible. Avoid strobe effects, flashing posters, excessive audio and sudden high-volume playback. Respect reduced motion, captions, volume, pause and quiet waiting.

### 1.8 Objects and interactions

See Batch 13 for proposed semantic object IDs covering entry, poster case, foyer, programme display, desk, optional concession, seating, screening rooms, projection surface, local player, picker, URI session, captions, audio, fit controls, exit, booth, staff, emergency egress, lighting, acoustics, accessible route, quiet nook and closure state.

### 1.9 Routes and neighbourhood relationships

RTE-23 is the candidate public pedestrian approach from the culture-quarter street network. It must not pass through theatre backstage, museum restricted archive, studio work areas, private homes or mall loading. The cinema should be walkable from adjacent cultural destinations without forcing a route through a controlled interior.

### 1.10 Open validation

- Final siting and adjacency; route width, grades, crossings and accessibility.
- Architecture, auditorium count, room scale, capacity and interior design.
- Fire/egress, emergency lighting, acoustics, sensory and accessibility review.
- Operating schedule, staff roles and authored screening catalogue.
- Film/media rights, age/suitability policy and localization.
- Android picker/URI lifecycle, codecs, playback engine, captions, audio focus, rotation, interruption, device memory, thermal and battery tests.
- Privacy verification that personal media bytes and metadata never leave the device in private mode.
- Product-owner approval of release scope.

**Dossier conclusion:** PLA-056 is a useful candidate addition. It is not yet an approved final place, engineered building, licensed cinema programme or tested media-player feature.




## 2. Cinema design family — three public room identities plus private theatre

PLA-056 is one cinema destination with three proposed public auditorium identities, not three separate cinema place anchors:

1. **Classic Screen:** welcoming community auditorium with conventional wide-screen presentation, comfortable standard seating, warm architectural character and clear sightlines.
2. **Grand Screen:** original large-format auditorium with a panoramic screen, immersive but controlled sound, larger room volume and a strong sense of scale. It is not an IMAX-branded or certified format.
3. **Premiere Lounge:** smaller boutique auditorium with recliners/lounge seating, generous personal space, refined materials and quiet premium ambience. It must not copy INOX or another cinema chain's trade dress, logos or brand identity.

A separate **Private Personal Theatre** mode allows local personal-video playback in an isolated single-user room/session. It is not a fourth public screening auditorium and is not connected to public programme or resident memory.

All room counts, dimensions, capacities, screen ratios, acoustics, seating plans, fire/egress and accessibility remain open. The three concepts may be staged; do not assume all require full implementation in the first release.
