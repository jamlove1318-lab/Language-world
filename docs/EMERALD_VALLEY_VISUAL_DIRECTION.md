# Emerald Valley Visual Direction and First-Impression Standard
## Draft 0.2 — Initial visual direction accepted

**Status:** The product owner has accepted the overall visual direction and emotional target as the initial baseline. This is not final production art or a locked asset specification. The accompanying generated concept image is a mood and composition reference only; it is not a production asset, exact coordinate rendering, or evidence of an implemented Unity scene.

## 1. Desired first impression

Emerald Valley should make the learner feel that they have arrived somewhere welcoming, beautiful, alive and worth exploring. It should feel like a place to return to, not a level to clear or a lobby to navigate.

The first reveal should communicate three things immediately:
1. **Belonging:** warm, safe, human-scale homes and a welcoming village.
2. **Wonder:** a beautiful valley framed by mountains, forest, water and distant landmarks.
3. **Possibility:** visible paths, places and transport that suggest discoveries beyond the first viewpoint.

The world should invite curiosity without overwhelming the learner with icons, objectives, pop-ups or constant rewards.

## 2. Visual identity

Proposed direction: premium stylized realism with a storybook warmth. Use expressive silhouettes, carefully authored materials, rich but controlled natural colour, appealing architecture, detailed vegetation and cinematic environmental composition. Avoid generic low-poly mobile-game styling, plastic materials, excessive saturation, noisy ornament, or a theme-park arrangement.

The art direction must remain suitable for children, teenagers and adults without looking babyish or aggressively realistic. Character proportions, humour and decorative detail can be expressive, while architecture, lighting and landscape retain believable physical structure.

## 3. Composition and landmark hierarchy

The first panoramic reveal should layer the world:
- **Foreground:** a readable walking path, flowers, grasses, stonework, fencing or a natural overlook that places the learner inside the scene.
- **Middle distance:** Village Square, clustered rooftops, a recognisable civic landmark, river and bridge, gardens and the station.
- **Background:** forested slopes, layered ridges, mountain silhouettes and selected distant environmental features.

The central village should be visually legible but not compressed into one dense cluster. The river should guide the eye through the composition, not divide the settlement. The station should be recognisable from a distance as a gateway to other worlds. Cassidy's Lane should feel intimate and residential rather than like a second commercial centre. The northern lookout should provide a memorable high viewpoint.

Landmarks should be distinctive by silhouette and placement before relying on labels or UI:
- Village Square civic feature.
- Cassidy's Lane signature tree/garden and home approach.
- Village Bridge and the river bend.
- Northern ridge/lookout.
- Station roofline, clock or platform canopy.

## 4. Environmental storytelling and life

Populate the world with small, authored moments that make it feel inhabited:
- Residents tending gardens, carrying goods, reading, chatting or travelling.
- Warm interior lighting visible through windows, without exposing interiors through transparent walls.
- Seasonal planting, varied tree forms, birds, water movement, subtle wind and changing light.
- Distinctive shopfronts and public spaces that communicate their purpose at a glance.
- Benches, noticeboards, lamps, signs and small discoveries placed where they support navigation and story.
- Quiet spaces as well as lively public areas.

Do not fill every empty space with props or activity. Quietness, natural views and uncluttered paths are part of the emotional identity.

## 5. Architecture and physical credibility

Every nearby building that is presented as enterable must be a complete physical structure with a coherent exterior, real doorway, connected interior, solid walls and appropriate collision. No transparent façades, fake doors, flat fronts or x-ray walls.

Distant structures can be simplified 2D/2.5D silhouettes where they are not represented as accessible. Semi-distant structures can use authored 2.5D/3D layering. Anything the learner can approach and explore must resolve into an appropriate physical 3D environment.

Building styles should be coherent within Emerald Valley while allowing individual identity for the bakery, café, library, market, Cassidy's home, learner homes and station. Avoid making every building a copy with a different sign.

## 6. Lighting, colour and atmosphere

Use a welcoming natural daylight baseline for the first reveal: clear readable forms, soft atmospheric depth, appealing foliage, warm material accents and controlled highlights on water. The world should also support distinct morning, afternoon, evening and night moods through the simulation system.

Lighting must preserve navigation readability. Avoid deep shadows hiding paths, intense glare, excessive bloom, or night scenes that make essential routes hard to see. Windows and lamps can create warmth at dusk, while weather and seasons provide variety without undermining visibility or accessibility.

## 7. Camera and landscape presentation

The world is designed for landscape exploration and 360-degree physical navigation. The default play camera is third-person follow with user-controlled orbit; the first panoramic reveal may use a carefully staged elevated camera before handing control to the learner.

The camera should reveal geography and landmarks without becoming a permanently fixed isometric view. Provide sensible camera collision, avoid clipping through buildings and vegetation, and keep the learner's next useful route readable. The landscape UI should remain light and leave the environment as the main attraction.

Structured learning primarily uses portrait presentation, while contextual in-world activities can remain landscape. Orientation changes must preserve world position, camera state, activity state and durable progress.

## 8. First reveal sequence proposal

1. Begin with a cinematic wide view that establishes the mountain-framed valley.
2. Move toward the village, revealing the river, bridge, central square and station in a readable order.
3. Settle into a character-height or slightly elevated third-person view near the learner's arrival path.
4. Let the learner look around before presenting a gentle invitation to meet Cassidy.
5. Keep the interface minimal; do not cover the landscape with a tutorial stack.
6. After the welcome, give the learner freedom to walk, turn around and explore connected paths.

Exact camera timings, arrival point and Cassidy staging remain to be authored in the cinematic blueprint.

## 9. Visual quality and Android constraints

The premium target must be achieved through art direction, composition, lighting, silhouettes, material quality and selective detail—not by making every object high-poly or every leaf dynamic.

Use the existing hybrid tiers:
- Distant: 2D silhouettes and layered 2.5D scenery.
- Semi-distant: 2.5D and selective 3D depth.
- Near and explorable: physical 3D terrain, architecture, characters and interactives.
- Enterable: complete physical 3D interiors and exteriors.

Profile draw calls, overdraw, transparency, shadow cost, vegetation density, texture memory, streaming and thermal behaviour on representative Android devices. The visual target is an aspiration to be validated by physical prototypes; no quality/performance guarantee is implied before testing.

## 10. Reference image status and production handoff

Generated concept images are visual mood references only. They may contain invented decorative elements or layout inaccuracies and must not override the coordinate, terrain, building, character or technical specifications.

Before production art:
- Approve the overall palette, architectural language, vegetation language, lighting and camera identity.
- Reconcile the composition with the reviewed coordinate-based terrain and district layout.
- Produce a greybox screenshot from the actual Unity scene.
- Replace temporary placeholders through semantic asset IDs and the asset handoff standard.
- Review final work for physical correctness, accessibility, cultural fit, Android performance and consistency.

## 11. Approval status and controlled expansion

**Accepted baseline:** The product owner has accepted the generated Emerald Valley concept and has approved its overall look and feeling as the first visual direction: a warm, colourful, premium stylized storybook world with a lively village, river, gardens, surrounding forests and mountains, and a strong sense of discovery.

**Not individually approved:** Every object or decorative feature visible in the concept image. Specific details such as waterfalls, balloons, windmills, exact architecture, building positions, river geometry and terrain must still be reconciled with the geography, coordinate, placement and route specifications. The image does not override those documents.

**Expansion principle:** Build a coherent, polished first village slice, then expand the world in stages. Later improvements may add richer districts, more distinctive architecture, deeper interiors, residents and ambient life, seasonal variation, weather, lighting, environmental storytelling and new distant discoveries. Expansion must preserve visual coherence, physical credibility, accessibility and Android performance.

**Still required:** Artist review, a coordinate-accurate greybox, replaceable production assets, and a representative Android scene prototype. This visual approval does not approve the overall Master Blueprint or authorize application implementation.
