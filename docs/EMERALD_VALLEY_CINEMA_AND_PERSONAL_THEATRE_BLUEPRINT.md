# Emerald Valley — Cinema and Personal Theatre Blueprint

**Status:** Proposed product addition; not approved for implementation.  
**Place:** PLA-056 — Emerald Valley Cinema and Personal Theatre  
**Neighbourhood:** Learning and Culture Quarter (candidate; exact siting remains subject to spatial review).  
**Purpose:** A distinct cinema venue for authored screenings and private, user-selected personal video playback.

## 1. Why this place exists

PLA-029 is the community performance theatre: live performances, rehearsals, stage events and audience participation. It is not a cinema. Emerald Valley therefore gains a separate cinema with a clear film-going identity, controlled screening rooms, foyer and accessible circulation.

The cinema is a leisure and culture destination. It must not become a compulsory lesson location, a progression gate, a paid power-up, or a reason to keep users watching longer than they want.

## 2. Experience model

A visitor may:
- Enter the foyer, inspect the current fictional programme and choose an available screening.
- Attend an authored, rights-cleared in-world film or short-film event when scheduled.
- Enter a quiet personal screening room and select a video from their own device.
- Pause, resume, seek, adjust volume, captions and display fit, or leave at any time.
- Use the venue as a calm social/cultural place even when no screening is active.

The cinema should feel like a real place: street frontage, poster cases, ticket/entry threshold, foyer, concession counter if approved, corridors, screening rooms, acoustic transitions, emergency exits, accessible seating and back-of-house projection/control spaces.

No real-money purchase, premium currency, learner points or ownership requirement should block basic access to the personal theatre. If fictional concessions or tickets exist, they are optional decoration/role-play only and never required for playback.

## 3. Personal video playback — privacy-first contract

**Default:** playback is local on the device from a file explicitly selected by the learner. The app must not upload, copy to a cloud library, publish, share, analyse, train on, or transmit the video by default.

- Prefer Android Photo Picker for explicit video selection where supported; use Storage Access Framework (ACTION_OPEN_DOCUMENT) as a compatibility/provider fallback where appropriate. Request only the chosen item; do not request broad video-library permission for the core flow. Prefer local-only selection for the initial release. If a provider returns a cloud-backed item, do not fetch it remotely by default; explain the local-only limitation and let the learner choose a locally available file.
- Treat the returned content URI as a user-granted capability. Keep access only as long as needed; persistent access is optional and must be separately explained and user-controlled.
- Do not scan the gallery, enumerate unrelated files, infer personal interests, create thumbnails for unselected files, or send file names, paths, metadata, thumbnails or content to analytics/AI.
- Prefer streaming from the selected URI without making a second persistent copy. Any temporary cache must be bounded, app-private, securely cleared on exit/session completion, and documented.
- The player must clearly distinguish local personal playback from authored in-world cinema content.
- No default screen recording, capture, clip extraction, public display, multi-user broadcast, watch-party sharing or upload.
- If the user later chooses an explicit sharing/export feature, it requires a separate consent flow, rights/safety review, recipient controls and an independent specification. It is not part of this proposal.

## 4. Compatibility and failure behaviour

- Support common Android-decodable video/audio/container combinations based on actual device testing; do not promise every codec, subtitle format, HDR profile, resolution or frame rate.
- Probe playback capability without uploading media. If unsupported, show a plain explanation and offer a safe exit; do not silently transcode or upload.
- Respect device orientation and app-level orientation policy. Cinema presentation may offer a landscape full-screen player, while world navigation remains governed by the broader UX/orientation specification.
- Provide pause/resume, seek where supported, volume, captions/subtitles where supported, audio-language selection where available, screen-fit modes, playback progress and explicit stop/exit.
- Handle interrupted permission, moved/deleted source file, revoked URI access, low storage, audio focus loss, app backgrounding, incoming calls, thermal throttling and process recreation.
- Avoid autoplay with sound. A new screening starts only after a clear user action.
- Provide a persistent, obvious exit back to the world. Exiting playback must return the learner safely to the cinema room or foyer without losing world navigation state.

## 5. Screening rooms and social boundaries

Initial scope is **private single-device playback**. Do not imply that other learners, residents or remote users can see a personal video. In-world residents must not comment on, summarize, identify, remember or react to the private video.

Future shared screenings would require a separate opt-in design: every participant must knowingly join, understand what is shared, be able to leave, and have controls for visibility, moderation, age suitability, rights and privacy. No automatic public screening of a user's local video.

Authored cinema programme content must have documented ownership/licensing, age/suitability classification, captions, audio description where feasible, localization and review. The cinema cannot assume a public-performance licence for commercial films.

## 6. Place identity and operations

- PLA-056 is separate from PLA-029 Theatre, PLA-028 Museum, PLA-030 Creative Studio and PLA-053 Mall.
- Foyer and public lobby are visitor areas; projection booth, storage, staff rooms and technical control areas are restricted.
- Public circulation, accessible seating, companion seating, wheelchair turning space, clear exit routes and emergency egress require architectural and accessibility review.
- Film posters and programme boards are authored content with rights/provenance; no scraped posters or unlicensed film branding.
- Opening times, showtimes and capacity are generated only from an approved fictional operating schedule; no real-world claims.
- No compulsory queue, ticket purchase, concession purchase, collection, daily attendance or streak.

## 7. Learning boundary

Cinema may host optional language/culture films with captions, audio, short discussion prompts or a separately chosen study activity. Those are explicitly authored learning experiences and must be labelled as such. Merely watching a film, hearing background dialogue or visiting the cinema does not count as demonstrated language mastery. Personal videos are not learning evidence and must never be analysed for assessment.

## 8. Accessibility and safety

Provide captions/subtitles controls, volume and mute, high-contrast readable programme text, reduced-motion presentation, non-flashing transitions, accessible seating, clear aisle/exit lighting, safe audio defaults and a no-screen/quiet waiting option. Avoid strobe effects and excessive sound pressure. Cinema room darkness must not hide collision boundaries or emergency egress.

## 9. Android implementation research gates

Before implementation, test:
- System media picker / ACTION_OPEN_DOCUMENT or appropriate platform picker behaviour across supported Android versions and providers.
- URI permission lifetime, revocation and process-death recovery.
- Playback engine support for content URIs, adaptive buffering, subtitles, audio focus, rotation and background/foreground transitions.
- Representative low-, mid- and high-tier Android devices for decode, memory, thermal and battery behaviour.
- Large files, variable frame rate, corrupted files, unsupported codecs, cloud-backed provider delays and removable storage.
- Privacy instrumentation proving no media bytes or metadata leave the device during private playback.
- App-store policy and legal review for personal media, authored programme rights and age/suitability.

No engine or playback library is selected by this document.

## 10. Acceptance criteria

1. PLA-056 is visibly and functionally distinct from PLA-029.
2. Learner can enter and leave without a lesson, purchase, reward or attendance requirement.
3. Learner explicitly selects a personal video through a system picker; no broad media-library access is requested for the core path.
4. Private playback remains on-device; no upload, AI analysis, analytics payload, public display or sharing occurs.
5. Unsupported media and revoked access fail safely with understandable messaging.
6. Playback controls, captions where supported, orientation, audio focus, pause/resume and exit work on tested devices.
7. Cinema circulation, seating, exits, staff-only boundaries and accessibility pass review.
8. Authored screenings have rights, suitability, caption and localization records.
9. Personal media is never treated as learning evidence or resident memory.
10. No implementation begins until this proposal is reviewed and explicitly approved.

## 11. Open decisions

- Final siting and relationship to PLA-029, PLA-028, PLA-030 and PLA-053.
- Number and scale of screening rooms; first-release depth versus background facade.
- Whether the first release includes authored screenings, personal playback, or both.
- Minimum Android version/device capability and chosen playback technology.
- Supported codecs/subtitles and fallback policy.
- Whether any future shared-screening mode is worth the privacy, rights and moderation complexity.
- Audience/age policy and content classification.
- Final architectural, accessibility, fire/egress and operational review.

**Decision recommendation:** approve PLA-056 as a candidate place and approve private, local-only personal playback as a design direction for technical proof—not as an implementation commitment.

## 12. Platform references

- [Android Photo Picker and shared media guidance](https://developer.android.com/training/data-storage/shared/media)
- [Android documents and files / Storage Access Framework](https://developer.android.com/training/data-storage/shared/documents-files)
- [Android Storage Access Framework provider guide](https://developer.android.com/guide/topics/providers/document-provider)

These references inform the least-privilege design direction; actual picker availability, API behaviour and playback support must be verified on the target Android versions/devices.




## 13. Three distinct cinema experiences — proposed design direction

**Design principle:** Emerald Valley should have one coherent cinema destination (PLA-056), not three competing cinema buildings scattered around a village. Inside that destination, provide three recognizably different screening experiences. The concepts below are original design directions, not copies of branded cinema chains or trademarked auditorium formats.

### 13.1 Classic Screen — community cinema

- Warm, welcoming, familiar village cinema character.
- Conventional wide screen, comfortable standard seating, clear sightlines and intimate scale.
- A little nostalgia in the foyer and auditorium detailing, without making the venue look old, neglected or low quality.
- Best for everyday authored screenings, community film nights and accessible first-time visits.
- Calm, legible lighting and a clear aisle/exit layout.

### 13.2 Grand Screen — large-format cinematic room

- The largest public auditorium in the complex, with a much larger panoramic screen and carefully designed immersive sound.
- Strong sense of scale and visual impact, with deep but comfortable seating rows and clear sightlines.
- Use restrained architectural drama: high ceiling, acoustic wall treatment, concealed technical infrastructure and a striking entrance.
- This is an *original large-format experience*, not an IMAX-branded room and not a claim of IMAX certification, screen ratio, projection specification or sound certification.
- Visual and audio intensity must have a lower-stimulation alternative; no compulsory strobe, flashing, excessive bass or motion effects.

### 13.3 Premiere Lounge — boutique premium room

- Smaller, quieter and more intimate than the Grand Screen.
- Premium recliners or generous lounge seating, wider personal space, warm indirect lighting and refined materials.
- A more relaxed, comfortable viewing experience rather than simply a larger screen.
- May include optional service ambience, but no required food, drink, upgrade purchase or premium currency.
- Avoid copying any real cinema chain's interior identity, logo, naming or trade dress.

### 13.4 Private Personal Theatre — separate privacy-controlled mode

The learner's own videos should play in a private single-user room/session, not in a public auditorium. This protects the learner's content from being visible to residents or other learners and avoids confusing private playback with a licensed public screening.

- Private screen and room state are isolated from public programme state.
- Only the learner-selected local file is opened, using the privacy contract in section 3.
- No resident enters, comments, remembers, records or observes the selected content.
- Personal playback does not create a public performance, upload or watch party.
- The private room can borrow the warm design language of the Premiere Lounge while remaining clearly private.

### 13.5 Layout, capacity and phased delivery

Treat the three public auditorium styles as room concepts within PLA-056. Final auditorium count, room dimensions, seat count, capacity, screen dimensions, projection method, audio design, circulation, acoustic separation and construction footprint remain open pending spatial and technical validation.

Recommended delivery sequence:
1. Approve the overall cinema architecture and foyer.
2. Prototype one auditorium with representative Android/mobile performance and world-navigation transitions.
3. Add the Classic Screen and Private Personal Theatre baseline.
4. Add Grand Screen and Premiere Lounge only after performance, accessibility, operations and asset budgets are proven.

Do not build three fully staffed or fully simulated cinema venues. Reuse venue operations and programme systems while giving each room its own authored identity and state.

### 13.6 Acceptance criteria for differentiated designs

- A learner can identify the three public room types by architecture, seating, lighting, acoustics and scale even without reading a label.
- Classic Screen feels welcoming and comfortable, not cheap or unfinished.
- Grand Screen feels genuinely large-format without unsupported brand/certification claims.
- Premiere Lounge feels intimate and premium without purchase gates or exclusionary progression.
- Personal Theatre is visually distinct as private and never exposes local video on a public screen.
- All rooms preserve accessible circulation, wheelchair/companion seating options, captions where available, readable exits and sensory alternatives.
- The three concepts share a coherent Emerald Valley architectural identity while remaining visibly different.
