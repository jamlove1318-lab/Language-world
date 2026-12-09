# Emerald Valley — Dimensioned World Layout, Placement and Built-Form Specification

**Version:** 1.0  
**Date:** 9 December 2026  
**Status:** Authored design baseline — dimensions and placement are now specified for the 56-place / 16-landscape / 23-route world. This is a creative production specification, not a land survey, civil-engineering design, safety certification or built/tested game.  
**Authority:** This document converts the existing normalized coordinate atlas into an explicit metric design grid and assigns site envelopes, building footprints, heights, landscape extents, route widths and visual treatment. Stable PLA/GEO/RTE IDs and their existing topology are preserved.  
**Change rule:** Do not add or silently move places. A proposed change must state the affected IDs, reason, route/water/household impact and revised dimensions.

---

## 1. Design decision: the world has a real scale

The previous 0–1000 coordinate plane is retained as the stable authoring reference, but it now has a fixed metric conversion:

- World bounds: **2,000 m east–west × 2,000 m north–south** (4.0 km² planning envelope).
- Coordinate origin: north-west corner (0,0).
- Easting: **X metres = atlas X × 2**.
- Southing: **Y metres = atlas Y × 2**.
- Vertical datum: sea level = **0 m**.
- The converted coordinates identify the centre/approach anchor of a place or landscape zone, not automatically the centre of every building footprint. A site may contain a building offset from its public approach anchor; offsets are listed where required.
- Map presentation: two-axis landscape exploration, pannable/rotatable 360° feeling, streamed spatial cells. Do not load the full 4 km² at full detail simultaneously.
- Recommended streaming cells: **250 m × 250 m**; high-detail active radius **100–140 m** around the learner; medium detail to **350 m**; far terrain/background beyond that. These are initial authoring budgets, not measured device performance.

This scale gives the learner a substantial valley, village, countryside, harbour and beach while keeping the settlement and primary destinations within a coherent walking world. It is a design scale, not a claim about real geography.

## 2. Whole-world geography and terrain dimensions

The world is a sheltered temperate coastal valley. Northern highlands form the skyline; green wooded slopes descend to the village terraces; the freshwater stream becomes a river, then a tidal estuary and protected harbour; the estuary opens to the sea. The public beach is on a separate sheltered bay shoreline beyond the village, never inside the cargo/ship channel.

### 2.1 Macro-landscape specification (all 16 GEO anchors)

All extents below are authored landscape envelopes. Coordinates are metric anchor positions derived from the atlas. Elevations are metres above sea level; local slopes vary inside each envelope.

| ID | Landscape and anchor (m E, m S) | Site extent / principal dimensions | Elevation / terrain form | Appearance and design treatment |
|---|---|---|---|---|
| GEO-01 | Northern Highland Ridge (1000,110) | Ridge envelope **1,100 m long × 280 m wide**; 3 principal summits; highest summit approx. **+340 m** | +220 to +340 m; rugged ridgeline, rounded shoulders and rock outcrops | Dominant layered green ridge with exposed pale stone crowns, dark conifer pockets, wind-shaped grass, distant atmospheric blue. Never a flat wall or repeated cone peaks. |
| GEO-02 | Western Upland Shoulder (440,240) | **520 × 430 m** | +170 to +270 m; wooded shoulder descending southwest | Dense mixed woodland, broken rock shelves, ferny gullies and trail clearings; visually frames Cassidy/Highland Edge. |
| GEO-03 | Eastern Upland Shoulder (1580,260) | **520 × 420 m** | +150 to +250 m; forest-to-garden transition | Softer rounded slopes, woodland edge, orchard-facing clearings and layered tree silhouettes. |
| GEO-04 | Upper Watershed Source (820,340) | Catchment envelope **300 × 240 m**; spring head and upper stream | +190 to +245 m | Several small spring outlets converge into one clear stream; wet stone, moss, roots and a narrow waterfall/step sequence. |
| GEO-05 | Upper Woodland Clearing (1120,380) | Clearing **110 × 85 m** inside a **300 × 260 m** woodland pocket | +155 to +190 m | Sunlit glade, meadow grasses, tall trees around the edge, a simple rest log/stone and no large building. |
| GEO-06 | Garden Plateau (1440,520) | Plateau **360 × 260 m** | +95 to +145 m; gentle terraces | Orchard rows, nursery edge, retaining stone walls, water channels, garden lanes and planted transitions. |
| GEO-07 | Western Lower Slope (360,720) | **420 × 330 m** | +65 to +135 m; mixed slope | Woodland thins into homes, gardens and stone retaining edges; Cassidy's enclave remains private and screened. |
| GEO-08 | Central Village Terrace (1000,960) | Main buildable terrace **480 × 360 m** | +42 to +72 m; gentle 1–4% local grades | Dense mixed-use village core with varied roofscape, square, narrow lanes, planted courts and a visible highland backdrop. |
| GEO-09 | Eastern Culture Terrace (1520,940) | **380 × 300 m** | +45 to +75 m | Cultural buildings grouped around a walkable public street, planted courts and small forecourts; not a monumental campus. |
| GEO-10 | Brookside Water Corridor (600,910) | Green-blue corridor **520 m long × 55 m average width** | +28 to +48 m | Freshwater stream, 8–14 m channel, planted banks, footpath and small bridge; houses set back from flood edge. |
| GEO-11 | Riverwalk Reach (1280,1300) | **560 m long × 90 m average corridor width** | +12 to +28 m | River widens to 18–28 m; stone/earth banks, reed pockets, riverside walk and occasional landing steps. |
| GEO-12 | Lower Estuary Bend (860,1580) | **460 m long × 150 m average wet corridor width** | +0 to +12 m | River widens to 45–90 m, with tidal mud/reed edges, brackish water and broad bends. No abrupt freshwater-to-sea cut. |
| GEO-13 | Navigable Harbour Basin (600,1700) | Protected basin **360 × 250 m**; navigation channel **35–55 m wide**, maintained depth **4.5–6 m** | Sea level; quay decks +2.5 to +4 m | Deep protected water, stone/engineered quay, fenders, mooring posts, passenger edge and physically separated cargo edge. |
| GEO-14 | Coastal Transition (1380,1600) | **360 × 240 m** | +2 to +35 m | Countryside-to-coast transition with low scrub, meadow, coastal trees and a clear public trail. |
| GEO-15 | Sheltered Public Bay (1640,1800) | Bay envelope **620 m along shore × 360 m offshore** | Sea level; nearshore depth gradually increases | Teal-to-deep-blue sea, curved sheltered shoreline, readable horizon, gentle swell and separate beach/quiet shore zones. |
| GEO-16 | Eastern Coastal Headland (1900,1520) | Headland envelope **260 × 220 m** | +15 to +95 m | Weathered rock shelves, wind-bent grasses, low shrubs and safe lookout shelves; cliff edges are visibly bounded. |

### 2.2 Terrain profile and slope rules

| Zone | Design elevation | Slope target | Build/use rule |
|---|---:|---:|---|
| Northern ridge crest | +220 to +340 m | Natural 15–45° | Scenic/trail-only; no dense buildings |
| Upland woodland | +150 to +270 m | Natural 8–30° | Trails follow contours; switchbacks on steep sections |
| Garden plateau | +95 to +145 m | 1–8% terraces | Orchard, nursery and garden structures |
| Highland Edge | +65 to +135 m | 3–12% streets | Stepped/terraced homes; accessible lower route |
| Central village | +42 to +72 m | Primary public paths ≤5% | Main civic/commercial construction |
| Brookside | +28 to +48 m | 1–5% path grades | Stream setbacks; no building in channel/flood bench |
| Riverwalk | +12 to +28 m | 1–4% | Riverside public path and raised flood-aware structures |
| Lower estuary | +0 to +12 m | 0–3% | Wetland/setback and quay only where engineered |
| Harbour/sea | 0 m | N/A | Water depth and tidal changes represented separately |
| Beach | +0 to +5 m | 1–6% foreshore | Sand, dune/vegetation buffer; no required water entry |

These are game-world design values. If real-world civil engineering or environmental accuracy is ever required, a qualified survey and engineering process must replace them.

### 2.3 Water dimensions

| Water feature | Width / depth | Course and character |
|---|---|---|
| Upper spring rills | 0.5–1.5 m wide; 0.1–0.4 m deep | Several small outlets merge at GEO-04 |
| Upper stream | 3–6 m wide; 0.4–1.2 m deep | Clear, stony, fast in narrow sections |
| Brookside stream | 8–14 m wide; 0.8–1.8 m deep | Slow bends, shallow visible margins, bridge at PLA-008 |
| Village/lower river | 18–28 m wide; 1.5–3 m deep | Wider freshwater channel, PLA-032 landing and PLA-033 bridge |
| Lower estuary | 45–90 m wide; 2–5 m deep | Brackish/tidal transition, reed/mud banks |
| Navigable harbour channel | 35–55 m wide; 4.5–6 m maintained depth | Supports small passenger/cargo vessels; vessel length 20–35 m |
| Sheltered bay | 300–620 m bay-scale | Gentle nearshore shelf, moderate swell, visible offshore horizon |
| Main beach foreshore | 240 m shoreline length; 55–75 m usable width | Broad sand arc; accessible firm-surface arrival and boardwalk |

The upper stream is never navigable by large ships. Ships use only the lower estuary and protected harbour. The beach lies outside the working harbour and cargo perimeter.

## 3. Five neighbourhoods: exact placement and settlement grain

The neighbourhoods are overlapping identities, not rectangular zones.

1. **Old Village / Centre Lanes** — around (1000, 960 m). Dense mixed-use core, square, café, market, bakery, general shop, community room and homes above/behind shops. Main lane widths 4.5–6.5 m; square approx. 70 × 60 m.
2. **Brookside** — around (600, 910 m). Streamside homes and local green; 4–5.5 m lanes, 2.2–3 m paths, 8–14 m water corridor.
3. **Garden and Orchard Lanes** — around (1360, 730 m). Residential lanes interwoven with orchard, nursery and sanctuary; lanes 4–5 m, garden paths 1.8–2.5 m.
4. **Highland Edge** — around (360, 600 m). Terraced homes and trailhead at the foot of the western/upland slopes; contour-following lanes, retaining walls and a safe lower route.
5. **Station and Harbour Quarter** — station around (980,1570 m), harbour around (600,1700 m). Railway, road/bus interchange, passenger terminal, public quay and restricted working port; passenger and cargo circulation remain separate.

Residential fabric must be continuous enough to make the village feel inhabited. Use compact attached/semi-attached homes, small detached homes, courtyard homes, shop-homes and worker/craft homes. Do not create repeated bungalow rows, giant lawns, gated compounds or empty space between every building.

## 4. Complete 56-place schedule — location, dimensions and appearance

**Dimension convention:** Building footprint is length × width at ground level. Height is approximate roof/ridge height above local ground. Site envelope includes yard, approach and landscape clearance. For a natural/open-air place, the dimensions describe its designed site envelope, not a building. Metric coordinates are converted from the existing atlas; the named anchor remains stable.

| ID / place | Anchor (m E, m S) | Site envelope / footprint | Height / floors | Visual identity and physical design |
|---|---:|---|---|---|
| PLA-001 Village Green / Community Square | (1000,1000) | Square **70 × 60 m** | Open air | Irregular paved/planted square; central low fountain or sculptural well, mature shade tree, market/event power points, stone seating and clear 4 m accessible crossing routes. |
| PLA-002 Café | (910,940) | Site **30 × 24 m**; building **18 × 14 m** | 8.5 m / 2 floors | Signature corner café, warm plaster/stone base, timber shopfront, deep awning, upper-floor home, outdoor terrace and visible lit windows. Interior: counter, 8–10 tables, small kitchen, accessible circulation. |
| PLA-003 Market Court / Market Street | (1130,920) | Market court **55 × 35 m** | Stall canopies 3.5 m | Paved court opening into a short market street; 8–12 modular stalls at 3 × 3 m, shade canopies, produce crates, clear central route and delivery edge. |
| PLA-004 Bakery / Food Counter | (890,1070) | Site **22 × 18 m**; building **12 × 10 m** | 7.5 m / 2 floors | Narrow artisan bakery, warm brick/stone oven wall, painted timber door, display window and upper residence; compact service counter and bake room. |
| PLA-005 General Shop | (1110,1090) | Site **24 × 20 m**; building **14 × 11 m** | 8 m / 2 floors | Practical village provisions shop with striped awning, deep display window, side delivery door, upper residence and readable shelves/counter. |
| PLA-006 Community Room / Notice Point | (1220,1030) | Site **30 × 24 m**; building **20 × 14 m** | 7 m / 1–2 floors | Small civic room with covered porch, public notice wall, warm timber doors and multipurpose room; visually modest and welcoming. |
| PLA-007 Old Lane Courtyard | (840,840) | Courtyard **34 × 28 m** | Open air | Enclosed-but-public shared court between older homes; irregular stone paving, climbing plants, shared well/planter, benches and visible private door thresholds. |
| PLA-008 Brookside Bridge and Landing | (570,840) | Site **36 × 22 m**; bridge **24 × 4.5 m** | Deck 1.2 m above normal water | Stone abutments, timber/stone parapets, gentle ramps, widened landing, stream-view bench and visible water clearance. |
| PLA-009 Brookside Local Green | (500,1000) | Green **48 × 38 m** | Open air | Small neighbourhood green with one play lawn, shade trees, low wall, seating and no formal stadium/playground scale. |
| PLA-010 Brookside Shop-Home Cluster | (660,930) | Cluster **85 × 65 m**; 5–7 buildings, typical 8–12 × 7–10 m | 6–9 m / 1–2 floors | Mixed shop-homes, varied narrow façades, upper windows, small yards, practical storage and a small shared lane junction. |
| PLA-011 Brookside Stream Path | (540,1110) | Corridor **260 × 20 m**; path 2.5 m | Open air | Curving waterside walk with stone/earth bank, reeds, stepping views, low rails only at hazards and flood-aware planting setback. |
| PLA-012 Highland Edge Homes | (670,600) | Residential cluster **125 × 90 m**; 8–12 homes, typical footprint 9 × 11 m | 6–9 m / 1–2 floors | Contour-following compact homes, stone retaining bases, varied gables, slate/shingle roofs, balconies and small planted terraces. |
| PLA-013 Highland Edge Trailhead | (780,490) | Arrival area **32 × 24 m** | Sign/structure 3 m | Timber-and-stone trail shelter, route board, water point, bike stand, clear grade/difficulty signs and accessible lower route. |
| PLA-014 Lower Woodland Lookout | (360,500) | Lookout **38 × 28 m** | Open air | Timber deck/stone terrace at a forest opening; valley-facing bench, safe guard edge and framed view through trees. |
| PLA-015 Cassidy's Home Enclave | (360,660) | Private site **65 × 55 m**; house **19 × 15 m** | 9 m / 2 floors | Distinctive secluded home with layered stone/plaster, deep roof, private porch, garden, warm windows and authored personal details. No public through-route; invitation-controlled interior. |
| PLA-016 Cassidy's Garden / Approach | (410,600) | Garden **72 × 55 m**; path 2 m | Open air | Curved private approach, planted threshold, small sitting place, flowering beds and quiet transition to Cassidy's door; no public shortcut. |
| PLA-017 West Residential Lane Cluster A | (290,1080) | Cluster **145 × 100 m**; 10–14 homes, typical 8–12 × 7–10 m | 6–9 m / 1–2 floors | Older mixed homes, attached pairs, small detached homes, front steps, hedges, laundry, varied roofs and a gently bending lane. |
| PLA-018 West Residential Lane Cluster B | (460,1250) | Cluster **155 × 110 m**; 10–16 homes, typical 8–12 × 7–10 m | 6–9 m / 1–2 floors | More open residential fabric with courtyard pairs, worker homes, garden sheds, small shared paths and varied frontage rhythm. |
| PLA-019 Shared Residential Green | (360,1170) | Green **55 × 42 m** | Open air | Shared lawn and shaded seating, modest play corner, low hedge edges and direct step-free links to surrounding homes. |
| PLA-020 Learner Plot Pocket A | (190,1300) | Pocket **105 × 75 m**; 6 plots approx. 18 × 22 m each | Build limit 9 m / 2 floors | Small plots woven into west-lane fabric; learner home footprints are configurable within plot setbacks; shared lane and planting, no gated estate. |
| PLA-021 Learner Plot Pocket B | (500,1420) | Pocket **120 × 85 m**; 7 plots approx. 18 × 24 m | Build limit 9 m / 2 floors | Terraced/clustered plots following gentle terrain; varied buildable orientation, shared green strip and pedestrian access. |
| PLA-022 Learner Plot Pocket C | (650,1200) | Pocket **110 × 80 m**; 6 plots approx. 18 × 22 m | Build limit 9 m / 2 floors | Transitional plots near residential and riverwalk routes; homes face lanes, not service roads or river flood edge. |
| PLA-023 Garden / Orchard Lanes | (1360,730) | Neighbourhood envelope **190 × 125 m**; lane 4.5 m | Homes 6–9 m | Planted residential lanes with 8–12 varied homes, low walls, trellises, garden gates and productive plots between homes. |
| PLA-024 Community Orchard | (1460,630) | Orchard **190 × 150 m** | Trees 3–7 m | Mixed fruit-tree rows and informal meadow paths, small tool shed, harvest point, rainwater collection and seasonal blossom/fruit changes. |
| PLA-025 Nursery / Greenhouse Cluster | (1610,590) | Site **95 × 70 m**; main greenhouse **42 × 18 m**, secondary **24 × 12 m** | 5.5 m | Glass/wood/metal greenhouse cluster, potting shed, plant benches, rain tanks, service yard and shaded propagation area. |
| PLA-026 Garden Sanctuary | (1520,450) | Garden **145 × 120 m** | Open air / pergola 3.5 m | Layered quiet garden: winding paths, water basin, shade pergola, flowering and evergreen zones, seating niches and a clear step-free loop. |
| PLA-027 Library | (1430,860) | Site **48 × 36 m**; building **26 × 20 m** | 10 m / 2 floors | Distinct civic building with stone base, warm plaster, tall reading windows, timber roof structure and a calm courtyard. Interior: welcome desk, reading room, listening nook, children's/family area and study room. |
| PLA-028 Museum / Local Archive | (1610,850) | Site **46 × 34 m**; building **26 × 20 m** | 9 m / 2 floors | Compact cultural building with pale stone, timber screens and carefully lit exhibit windows; public gallery separate from restricted archive/storage. |
| PLA-029 Theatre / Community Performance Venue | (1580,1040) | Site **60 × 48 m**; building **32 × 26 m** | 12 m / 2 floors | Recognizable but village-scaled performance hall; sculpted roofline, foyer glazing, poster wall and warm entrance canopy. Interior: 120–160 seat flexible hall, backstage and accessible exits. |
| PLA-030 Art / Music / Creative Studio | (1400,1070) | Site **38 × 30 m**; building **24 × 18 m** | 8 m / 2 floors | Bright creative studio with large north/east windows, painted timber doors, small outdoor work court and visible art/music activity. |
| PLA-031 Makers' Workshop / Repair Place | (1510,1150) | Site **45 × 36 m**; building **30 × 22 m** | 8 m / 1–2 floors | Robust workshop with stone plinth, timber/metal doors, clerestory windows, covered loading edge, tool wall and safe work zones. |
| PLA-032 Riverwalk Main Landing | (1280,1250) | Public landing **52 × 34 m** | Open air | Broad stepped/rampless riverside terrace with accessible sloped route, benches, mooring/observation edge and river planting. |
| PLA-033 Riverwalk Bridge | (1130,1360) | Site **48 × 18 m**; bridge **42 × 5 m** | Deck clearance per river | Graceful low arch bridge with stone piers, timber/metal rails, clear sightlines and accessible approaches. |
| PLA-034 Riverside Outdoor Activity Lawn | (1420,1380) | Lawn **110 × 80 m** | Open air | Open flexible recreation meadow, small hard-surface game zone, shade trees, seating and no permanent stadium structure. |
| PLA-035 Station Forecourt | (980,1490) | Forecourt **75 × 48 m** | Open air | Clear arrival square with shelter, seating, wayfinding, planted edges, taxi/drop-off separation and direct station sightline. |
| PLA-036 Railway Station | (980,1570) | Site **100 × 55 m**; main building **40 × 16 m** | 12 m / 2 floors | Distinct regional station: long canopy, stone base, timber/steel roof, clock/signage, ticket/waiting hall and platform. Rail corridor is separate from pedestrian public realm. |
| PLA-037 Bus / Road Interchange | (1180,1510) | Site **95 × 70 m** | Canopy 6 m | Compact bus bays, 3–4 berths, sheltered passenger island, turning loop, clear pedestrian crossings and no oversized highway interchange. |
| PLA-038 Transport Service Yard | (1110,1640) | Site **80 × 65 m** | Sheds 7 m | Staff-only service yard with maintenance shed, fleet parking, storage and screened perimeter; public bypass remains outside. |
| PLA-039 Harbour Public Quay | (770,1650) | Waterfront promenade **150 × 28 m**; walk clear width 6 m | Quay +3 m | Public stone quay, mooring views, bollards, seating, maritime lamps and clear barrier between public edge and work operations. |
| PLA-040 Passenger Terminal / Ship Boarding | (670,1730) | Site **65 × 48 m**; building **34 × 24 m** | 12 m / 2 floors | Welcoming coastal terminal with timber/stone exterior, glazed waiting hall, ticket/help counter, passenger queue and controlled gangway connection. |
| PLA-041 Working Docks / Cargo Zone | (470,1750) | Restricted site **180 × 120 m** | Cranes/sheds up to 14 m | Functional working port: cargo apron, storage sheds, bollards, loading equipment and fenced operational boundary; no learner/public traversal through work zone. |
| PLA-042 Harbour Workshop / Stores | (560,1850) | Restricted site **55 × 42 m**; building **28 × 18 m** | 7 m / 1 floor | Practical marine workshop with weathered timber/metal cladding, large doors, tool/store bays and staff-only access. |
| PLA-043 Estuary Public Viewpoint | (930,1570) | View terrace **45 × 32 m** (site centre approx. 20 m west and 50 m south of anchor) | Open air | Public elevated bank terrace with interpretive marker, bench, planted edge and clear view across the widening estuary; separated from station platform/service footprint. |
| PLA-044 Coastal Approach Trailhead | (1380,1570) | Arrival zone **36 × 28 m** | Shelter/sign 3 m | Countryside trail gate with map board, bike stand, low shelter, drinking-water point and coastal planting. |
| PLA-045 Beach Arrival / Orientation Point | (1540,1690) | Arrival plaza **50 × 38 m** | Shelter 4 m | Timber-and-stone beach arrival, safety/wayfinding board, rinse point, accessible mat route and clear view to the beach. |
| PLA-046 Main Public Beach | (1650,1800) | Beach envelope **280 × 170 m**; shoreline arc approx. 240 m; usable width 55–75 m | Sea level to +5 m | Broad sheltered sand beach, gentle shoreline, dunes/grass at rear, accessible arrival, optional lifeguard/safety point and no cargo infrastructure. |
| PLA-047 Quiet Shoreline | (1840,1800) | Shore envelope **190 × 85 m**; shoreline approx. 165 m | Sea level to +8 m | Quieter rocky/sandy coves, low vegetation, fewer facilities, quiet seating and habitat-sensitive access. |
| PLA-048 Coastal Nature Area | (1800,1670) | Habitat reserve **200 × 145 m** | +0 to +18 m | Coastal grass, scrub, bird habitat, boardwalk sections and observation points; no dense construction or loud events. |
| PLA-049 Headland Viewpoint | (1900,1510) | Viewpoint envelope **48 × 36 m** | +35 to +65 m | Trail-facing lookout with robust stone terrace, timber rail, bench and framed view along coastline; distinct from PLA-055. |
| PLA-050 Coastal Rest / Shelter Point | (1470,1750) | Site **22 × 18 m**; shelter **16 × 12 m** | 5 m / 1 floor | Small weather shelter with timber roof, stone seat, wind screen and route marker; no café or service counter. |
| PLA-051 Emerald Valley Community School | (1220,710) | Campus **125 × 95 m**; main block **42 × 30 m** | 12 m / 2–3 floors | Human-scale civic school with courtyard, covered walkway, outdoor learning garden and controlled entry. Public forecourt only; student/staff zones protected. |
| PLA-052 Emerald Valley General Hospital | (780,1110) | Campus **115 × 90 m**; main block **40 × 28 m** | 14 m / 3 floors | Calm civic healthcare building, clear public entrance, sheltered drop-off, separate ambulance/service access, planted quiet court; clinical areas are restricted. |
| PLA-053 Emerald Valley Mall | (1220,1070) | Site **140 × 105 m**; building **60 × 42 m** (building centre offset approx. +100 m east of approach anchor) | 14 m / 2 floors | Village-scale covered market/mall, not a giant city mall: warm stone/plaster, timber roof, daylight atrium, 12–18 small units, food court corner and separate loading yard. |
| PLA-054 Highridge Valley Overlook | (1000,210) | Scenic terrace **52 × 34 m** | +245 to +275 m | Inward-facing ridge panorama with safe stone/wood viewing edge, wind shelter, seating and a clear view to village, river and coast. |
| PLA-055 Ocean Crown Overlook | (1800,1470) | Scenic terrace **52 × 34 m** | +55 to +85 m | Outward-facing ocean panorama, wind-shaped planting, curved bench and low shelter; distinct from PLA-049's trail lookout. |
| PLA-056 Emerald Valley Cinema and Personal Theatre | (1510,960) | Site **62 × 48 m**; building **32 × 22 m** | 11 m / 2 floors | Original village cinema with marquee, poster bays, warm foyer and acoustic transition. Interior: one main 90–120 seat screen plus one small 12–20 seat personal room; staff/projection spaces restricted. |

### 4.1 Residential building module and housing placement

The residential clusters above are site envelopes, not one giant building. Use these controlled home modules:

| Home type | Typical footprint | Floors / ridge height | Lot / garden | Design details |
|---|---:|---|---|---|
| Attached lane home | 7.5 × 9 m | 2 / 7.5–8.5 m | 10 × 18 m plot | Shared party wall, narrow frontage, shutters, stoop, small rear court |
| Semi-detached home | 8.5 × 10 m per unit | 2 / 8–9 m | 13 × 22 m | Paired but individually varied doors/windows/roof details |
| Small detached home | 9 × 11 m | 2 / 8–9 m | 17 × 25 m | Compact garden, porch, side path, no large lawn |
| Courtyard home | 10 × 12 m enclosed wing | 1–2 / 7.5 m | 18 × 22 m | L/U-shaped wings around a 5–7 m private court |
| Shop-home | 8 × 11 m | 2–3 / 9–11 m | 12 × 18 m | Ground-floor shop/workroom, upper residence, separate private stair where needed |
| Worker/craft home | 9 × 12 m | 1–2 / 8 m | 16 × 24 m | Small work yard/shed, storage and practical frontage |
| Larger multi-generation home | 11 × 14 m | 2 / 9.5 m | 20 × 28 m | Still village-scale, layered roof and shared garden; never a mansion |

Every home has a front door, a believable route to the public lane, drainage, roof runoff and a clear public/private threshold. Full interior access is selective; an exterior-only home must still look inhabited. Resident privacy is preserved.

## 5. Streets, paths, bridges and route dimensions

### 5.1 Cross-section standards

| Route class | Clear width | Surface / edge | Gradient target |
|---|---:|---|---|
| Main village shared street | 6–8 m | Stone setts/pavers, drainage channels, raised pedestrian edge where needed | ≤5% preferred |
| Local residential lane | 4–5.5 m | Mixed stone/gravel/paved strip, doorstep thresholds | ≤6% |
| Service/vehicle access | 5.5–6.5 m | Durable paving, turning envelope and separate pedestrian path | ≤6% |
| Pedestrian promenade | 4–6 m | Smooth stone/boardwalk, seating bays outside clear route | ≤5% |
| Neighbourhood footpath | 2.2–3 m | Firm compacted gravel/pavers | ≤5% where accessible |
| Garden/woodland trail | 1.5–2.4 m | Firm earth/gravel, drainage, passing places | 5–12% where labelled |
| High ridge trail | 1.2–2 m | Natural trail, steps/switchbacks only where appropriate | Variable; difficulty signposted |
| Beach access mat/boardwalk | 1.8–2.4 m | Firm accessible route across soft sand | Minimal slope |
| Small bridge | 4–5.5 m deck | Guarded, slip-resistant, visible abutments | Accessible approaches preferred |

For essential routes, provide a step-free alternative where terrain permits. Short steeper trail sections are optional and labelled; no required lesson or service depends on climbing them. Keep clear route widths free of furniture, stalls and props.

### 5.2 Route corridor schedule (23 routes)

Lengths are calculated from the current atlas waypoint polylines using 2 m per normalized unit. Final curved paths may vary by up to approximately 10%; widths are fixed design targets. Route endpoints and access separation remain governed by the atlas.

| Route | Approx. length | Clear width | Surface / grade / design |
|---|---:|---:|---|
| RTE-01 Village heart–Brookside | 470 m | 4.5–6 m | Mixed village lane to stone bridge; ≤5% accessible alignment |
| RTE-02 Brookside–upper watershed | 569 m | 2.2–2.8 m lower path; 1.5–2 m upper trail | Streamside gravel/stone; upper branch 5–12%, lower alternative ≤5% |
| RTE-03 Village–Highland Edge | 521 m | 3.5–5 m | Residential contour lane; ramps/switchbacks, ≤6% primary approach |
| RTE-04 Highland Edge–highlands | 598 m | 1.5–2.2 m | Natural upland trail, labelled difficulty, safe turnaround and lower alternative |
| RTE-05 Village–garden lanes | 594 m | 3–4.5 m | Planted lane and garden path; ≤5% |
| RTE-06 Garden lanes–sanctuary | 198 m | 2.2–3 m | Firm garden path, quiet seating bays; ≤5% |
| RTE-07 Village–culture quarter | 476 m | 4.5–6 m | Main pedestrian/cultural street; continuous step-free spine |
| RTE-08 Village–west homes | 668 m | 3.5–5 m | Residential lanes and pocket green; ≤6% |
| RTE-09 Village–riverwalk | 378 m | 3–4.5 m | Descending public path; accessible graded alternative |
| RTE-10 Riverwalk–lower estuary | 566 m | 3–4 m | Riverside/countryside path; raised/retreating sections near wet ground |
| RTE-11 Village–station/interchange | 693 m | 4.5–6 m pedestrian spine; vehicle access separate | Primary passenger route; crossings and station forecourt clear |
| RTE-12 Station–harbour | 350 m | 4–5.5 m | Passenger promenade/roadside walk; no cargo shortcut |
| RTE-13 Public quay–estuary viewpoint | 179 m | 4–5 m | Waterfront promenade; protected public edge |
| RTE-14 Interchange–coast/beach arrival | 421 m | 3–4 m | Countryside coastal trail, firm surface and rest points |
| RTE-15 Beach shoreline walk | 346 m | 2.5–3.5 m | Boardwalk/firm sand route; alignment may respond to tide |
| RTE-16 Quiet shore–headland | 300 m | 1.5–2.2 m | Coastal trail, safe edge setback, weather closure states |
| RTE-17 Quay–coastal public link | 711 m | 3–4 m | Public bypass route; never crosses cargo work zone |
| RTE-18 Village–community school | 367 m | 3–4.5 m | Safe public approach, controlled school gate and pickup separation |
| RTE-19 Village/station network–hospital | 247 m | 4–5.5 m public; dedicated emergency access | Separate ambulance turning/access lane, no obstruction |
| RTE-20 Village–mall | 231 m | 4.5–6 m | Public pedestrian street; loading/waste access separated |
| RTE-21 Highland trail–Highridge overlook | 356 m | 1.5–2 m | Scenic upland trail, grade-labelled, safe return and lower alternative |
| RTE-22 Coastal trail–Ocean Crown overlook | 432 m | 1.5–2.2 m | Ocean-facing upland trail, cliff setback and weather closure |
| RTE-23 Culture street–cinema | 128 m | 4–5 m | Fully accessible pedestrian approach; no backstage/service crossing |

### 5.3 Bridge and crossing schedule

- PLA-008 Brookside bridge: 24 m span, 4.5 m deck; 1.8 m clear pedestrian path each side where guardrails permit; landing pads 6 × 8 m.
- PLA-033 Riverwalk bridge: 42 m span, 5 m deck; low arch; 2 m clear pedestrian path each side where rail geometry permits.
- Small stream footbridges: 2.2–3 m deck, only on optional trails.
- All bridges require visible guardrails, slip-resistant surface, safe approach, collision and camera clearance; no invisible barriers.

## 6. Building and interior design rules

### 6.1 Shared architecture language

**Chosen direction:** premium stylized cinematic realism with a handcrafted, storybook warmth. It is not generic low-poly, not photorealistic, not a flat mobile diorama and not a copy of a named real village.

The fictional architectural family combines temperate coastal craft traditions without claiming one real-world location:
- Pale warm limestone and weathered local stone at foundations, retaining walls and civic bases.
- Warm ivory, oat, muted sage, sea-glass, soft blue-grey and restrained clay/terracotta plaster.
- Timber lintels, doors, shutters, balconies and visible joinery.
- Slate-blue/charcoal roof tiles, selected warm shingle roofs, varied gables and hips.
- Copper/aged-brass details only as small accents.
- Deep eaves, chimneys, dormers, bay windows, covered porches, shop awnings, flower boxes, low garden walls and planted courtyards.
- Rooflines and footprints vary by age, use and household; no repeated shell recoloured at random.

### 6.2 Palette and materials

| Role | Colour family | Material treatment |
|---|---|---|
| Primary wall | Warm ivory, limestone, oat | Fine plaster/render with subtle hand-finished roughness |
| Secondary wall | Muted sage, sea-glass green, soft blue-grey | Painted mineral plaster / timber |
| Base/plinth | Warm grey, pale honey stone | Rough-cut stone, controlled edge wear |
| Roof | Slate blue, charcoal, muted brown | Layered tile/shingle with readable thickness |
| Timber | Warm chestnut, weathered oak | Satin-matte wood, grain visible at close range |
| Metal | Aged bronze, dark iron | Small hardware, railings, lamps |
| Accent | Restrained terracotta, berry, mustard, flower colours | Doors, signs, pots, fabric and market awnings |
| Nature | Deep evergreen, fern, moss, meadow, blossom | Layered foliage with species/season variation |

### 6.3 Building variation and proportions

- Ordinary home frontage: 6.5–10 m; typical depth 8–13 m; 1–2 floors; ridge 7.5–9.5 m.
- Shop-home frontage: 7–10 m; depth 9–13 m; 2–3 floors; ridge 9–11 m.
- Small public buildings: 18–35 m footprint length; 1–2 floors; 7–10 m.
- Civic/landmark buildings: 35–65 m footprint length; 2–3 floors; 10–14 m.
- Door clear opening: 0.9–1.1 m; main public door pairs 1.8–2.2 m.
- Main public corridor: 1.5 m minimum clear; target 1.8 m.
- Interior room height: homes 2.6–2.9 m; public rooms 3–4.5 m; halls/auditoria 5–9 m.
- Stairs, ramps, windows, doors and furniture must use one consistent human scale and align with collision/navigation.

### 6.4 Interior scope by place

- Tier A anchor venues: full authored interior zones, coherent room adjacency, doors, lighting, furniture and interactions.
- Tier B venues: one focused interior or a small connected set of rooms.
- Tier C homes/places: meaningful exterior interaction; interior only by invitation or story.
- Tier D background homes: exterior-only, lived-in cues, no false interactive doors.
- Tier E landscape places: terrain/path/planting/interaction design, not buildings.

Every explorable interior must have an entrance, exit, accessible circulation, believable furniture clearance, light sources, audio identity and persistent state rules. Do not model entire private homes as public space. Cassidy's home remains invitation/story-controlled.

## 7. Visual treatment of people, vegetation, weather and lighting

### 7.1 Characters

Premium stylized human characters with expressive faces, readable silhouettes, natural body proportions, carefully authored hair and fabric, restrained stylization and high-quality facial animation. Do not use caricature or generic low-poly figures. The same character must retain face, proportions, hair, clothing identity and materials across close and distant representations. Cassidy's approved character bible remains the source of truth for her specific appearance.

### 7.2 Vegetation

Use layered species groups rather than random tree scattering:
- Highlands: mixed evergreen and broadleaf canopy, exposed rock, fern and moss.
- Brookside: alder/willow-like stream trees, reeds, meadow grass and wet-bank planting.
- Village: mature shade trees, climbing plants, window boxes, hedges and small front gardens.
- Orchard: ordered fruit-tree rows with seasonal blossom/fruit states.
- Garden sanctuary: layered flowering beds, clipped/loose shrubs, shade trees and quiet water.
- Coast: salt-tolerant grass, low scrub, coastal flowers and dune vegetation.

Exact species are fictionalized/curated for the chosen temperate maritime climate; do not mix tropical palms, desert plants and alpine species arbitrarily.

### 7.3 Weather, lighting and time

- Daylight: soft coastal sky, readable shadows and warm reflected light.
- Golden hour: warm stone/plaster response, long but soft shadows.
- Night: warm windows, restrained street lamps, moon/sea reflections; navigation remains readable.
- Rain: wet stone/wood, roof runoff, puddles only in authored low points, softer sky and rain sound.
- Fog: layered valley haze, distance fade and safe visibility on essential routes.
- Seasons: spring blossom, summer dense green, autumn warm foliage, winter bare branches and occasional frost; avoid extreme snow assumptions unless later climate review supports it.
- Lighting must not hide entrances, hazards, route edges or text. Provide reduced-motion and visual-intensity settings.

## 8. 360-degree world composition and camera

- Exploration is landscape-first with free two-axis movement and a camera that can pan around the learner; never lock the whole world into a portrait vertical scene.
- Map and overview use the 2 km × 2 km coordinate bounds; playable local scenes stream by region.
- Near field: full 3D buildings, residents, props, collision and interactive interiors.
- Mid field: optimized 3D/2.5D blocks, trees and street activity.
- Far field: layered 2.5D/2D ridge, distant forest, coast and atmospheric sea horizon, with parallax only where it preserves true depth.
- The same landmark must preserve silhouette and position through LOD transitions.
- Keep the village square's highland view, the ridge's inward valley panorama, the harbour's sea view and the beach's open horizon unobstructed.
- Avoid a flat painted backdrop, a single 2D panorama pretending to be explorable space, or a full world rendered at maximum detail.

## 9. Access, privacy, safety and public/private zoning

- Public: square, public paths, market court, café during open hours, library/public foyer, quay promenade, beach and public viewpoints.
- Controlled public: school forecourt, hospital reception, station platforms, passenger terminal and cinema foyer.
- Invitation-only/private: resident homes, Cassidy's home/garden and learner homes.
- Staff-only/restricted: hospital clinical zones, school staff/student areas, mall loading, station service yard, cargo docks, harbour stores/workshop and cinema projection/backstage.
- Provide a public bypass around every restricted zone. Never route pedestrians through cargo or service operations.
- Water edges, cliffs, railways, roads, machinery and work areas need visible boundaries and safe interaction limits.
- Do not imply that all homes are enterable. Resident consent and schedule always govern private visits.

## 10. Placement, adjacency and clearance rules

1. Landscape and water are placed first using GEO envelopes.
2. The 56 PLA anchors are then placed using the metric conversion in section 1.
3. Building footprints fit inside the listed site envelopes; where an anchor is an approach point, use the listed offset (PLA-053) or a clearly recorded local offset.
4. Public routes must preserve the widths in section 5 and connect to entrances/landings without crossing private plots.
5. Maintain at least 3 m clear pedestrian apron in front of primary public entrances; 1.5 m clear around ordinary doors; 2 m service clearance around staff/service doors.
6. Keep residential front doors and private gardens off cargo/service yards.
7. Keep stream/river flood benches free of permanent residential buildings; the listed landscape corridor is not all buildable.
8. Maintain landmark sightlines from square, viewpoints, harbour and beach.
9. Resolve near-neighbour collisions by adjusting the local footprint inside its site envelope, not by deleting or casually relocating a canonical place.
10. Run a geometry overlap/collision pass before exporting production coordinates.

## 11. What this specification closes — and what it does not claim

**Now specified in this design baseline:**
- A 2,000 × 2,000 m metric world envelope and exact conversion from the existing normalized atlas.
- Placement anchors for all 56 PLA places in metric coordinates.
- Site envelopes and building footprints, typical heights/floors and visual identity for all 56 places.
- Extents, elevations and physical character for all 16 GEO landscapes.
- River/stream/estuary/harbour/sea/beach width/depth design ranges.
- Widths, surfaces, gradient classes and waypoint-derived approximate lengths for all 23 routes.
- Residential typologies, building proportions, architecture, material palette, vegetation, lighting, 360° camera/LOD strategy and public/private access rules.

**Not claimed as completed or proven:**
- A surveyed real-world map, civil-engineering design, hydrology model, flood certification or accessibility certification.
- A final terrain mesh, exact spline curves, per-vertex elevations or engine transforms.
- Room-by-room floor plans for every private/background building; the interior depth is explicitly tiered.
- Final cast biographies, household occupant decisions or validated daily travel schedules.
- Actual 3D models, animation, textures, sound, asset licences, or the game itself.
- Android frame rate, memory, thermal, streaming, collision or persistence tests.

The design is now sufficiently dimensioned to create a blockout and visual prototype without inventing the world's scale again. Any implementation must validate the specified geometry and performance on the actual Android target. **Do not describe this document as a built world.**

## 12. Completion checklist

- [x] Metric world envelope and conversion locked as authored design baseline.
- [x] All 16 GEO landscape envelopes, elevation bands and visual identities specified.
- [x] All 56 PLA anchors assigned metric coordinates, site dimensions and visual treatment.
- [x] Residential home modules and learner plot dimensions specified.
- [x] All 23 route lengths estimated from existing waypoint polylines; widths/surfaces/grades specified.
- [x] Stream, river, estuary, harbour, sea and beach dimensions specified.
- [x] Architectural direction, palette, materials, building proportions and interior tiers specified.
- [x] Vegetation, weather, lighting, camera, LOD and access rules specified.
- [ ] Detailed polygon/mesh, spline and collision validation in an actual engine.
- [x] Room programmes, target room areas and adjacency rules for all principal indoor venues and reusable home types.
- [ ] Detailed wall/door/window drawings, furnishing coordinates and collision-ready floor plans.
- [ ] Visual approval through representative 360° renders.
- [ ] Android performance and accessibility testing.


## 4.2 Interior room programmes and adjacency

These are room-level design programmes for every principal indoor venue and the reusable residential types. Room areas are target usable areas; circulation, partitions, structure and service risers are included in the gross building footprint allowance. Final wall thicknesses and door swings are to be resolved in the detailed plan export, but the room functions, relative sizes and adjacency are fixed for the authored design baseline.

### Residential interior prototypes

| Type | Ground floor programme | Upper floor programme | Adjacency and character |
|---|---|---|---|
| Attached lane home (approx. 135 m² gross over 2 floors) | Living/dining 25 m²; kitchen 10 m²; entry/stair 8 m²; WC 3 m²; utility 4 m² | Bedroom 1 14 m²; bedroom 2 10 m²; bathroom 5 m²; landing/storage 7 m² | Front door opens to living space; kitchen connects to small rear court; bedrooms stay private upstairs. |
| Semi-detached home (approx. 165 m² gross) | Living 24 m²; dining 12 m²; kitchen 12 m²; entry/stair 9 m²; WC 3 m²; utility 5 m² | Main bedroom 15 m²; second bedroom 11 m²; flexible room 9 m²; bathroom 6 m²; landing 8 m² | Paired structural module, but mirrored/varied room placement and façade details prevent identical interiors. |
| Small detached home (approx. 185 m² gross) | Living 26 m²; dining 13 m²; kitchen 13 m²; entry/stair 9 m²; WC 3 m²; utility 6 m² | Main bedroom 15 m²; bedroom 11 m²; flexible bedroom/study 9 m²; bathroom 6 m²; landing 9 m² | Porch to entry; kitchen/dining opens to garden; private bedrooms upstairs. |
| Courtyard home (approx. 170 m² gross) | Living/dining 28 m²; kitchen 12 m²; bedroom 12 m²; bathroom 5 m²; entry/service 12 m² | Optional bedroom 14 m²; study 8 m²; storage/bath 8 m² | L/U plan around private 5–7 m courtyard; main living opens inward. |
| Shop-home (approx. 210 m² gross over 2–3 floors) | Shop floor 35–45 m²; stock 8 m²; staff WC 3 m²; private stair/entry 6 m² | Living/dining 22 m²; kitchen 9 m²; bedroom 12 m²; bathroom 5 m²; upper flexible room 9 m² where third floor exists | Public shopfront and private residence stair are separate; no customer access upstairs. |
| Worker/craft home (approx. 175 m² gross) | Living 23 m²; kitchen/dining 18 m²; utility 6 m²; workroom 16 m²; WC 3 m² | Bedroom 14 m²; bedroom/flex 10 m²; bathroom 5 m²; storage/landing 8 m² | Workroom opens to a small yard/shed, not through the private living room. |
| Cassidy's home (approx. 250–285 m² gross) | Entry/mudroom 10 m²; living 32 m²; kitchen 16 m²; dining 14 m²; library/study 22 m²; WC 4 m²; utility 6 m² | Bedroom 18 m²; private sitting/creative room 16 m²; bathroom 8 m²; guest/flex room 12 m²; landing/storage 12 m² | Cassidy's home has a personal rhythm and coherent object history; the library/study is a defining space. Private invitation/story access only. |
| Learner home (initial configurable module, approx. 90–150 m² gross) | Entry 6 m²; living/dining 24 m²; kitchen 10 m²; bathroom 5 m²; utility 4 m²; stair/storage 8 m² | Optional bedroom(s) 12–14 m² each; flex/study 8–10 m²; bathroom 5 m² | Upgradeable layout modules fit within the 18 × 22–24 m plot envelopes and 9 m / 2-floor cap; no essential learning requires ownership. |

### Public, commercial, cultural and service venues

| Place | Ground-floor room programme | Upper / secondary programme | Required adjacency |
|---|---|---|---|
| PLA-002 Café | Dining 72 m²; counter/queue 18 m²; kitchen/prep 32 m²; wash-up 10 m²; accessible WC 6 m²; circulation/stair/service 30 m² | Optional staff/store or small owner residence 65–85 m² | Counter visible from entry; kitchen directly behind counter; dining connects to terrace; public WC off circulation, not through kitchen. |
| PLA-004 Bakery | Retail/display 28 m²; bake room 34 m²; prep 12 m²; dry/cold store 10 m²; wash/WC 7 m²; circulation 12 m² | Optional compact residence/storage 45–55 m² | Customer entry only reaches retail; deliveries enter rear/side service door; bake room visible through safe glazed screen. |
| PLA-005 General shop | Retail 58 m²; checkout 8 m²; stock 18 m²; staff/WC 8 m²; circulation 12 m² | Optional owner residence/store 45–55 m² | Public retail loop remains unobstructed; stock receives deliveries from rear lane. |
| PLA-006 Community room | Flexible hall 90 m²; foyer/notice area 24 m²; kitchenette 16 m²; storage 12 m²; accessible WC pair 12 m²; circulation 20 m² | Optional small meeting/quiet room 35–45 m² | Foyer connects directly to hall; storage opens to hall; kitchenette is adjacent but separable. |
| PLA-027 Library | Welcome/desk 35 m²; open reading 115 m²; family/children area 55 m²; listening nook 22 m²; accessible WC 12 m²; circulation/stair 35 m² | Quiet study 55 m²; small archive 25 m²; staff/workroom 28 m²; flexible learning room 45 m² | Quiet rooms sit away from entry; listening booths are acoustically separated; family zone remains visible and welcoming. |
| PLA-028 Museum/archive | Foyer 42 m²; main gallery 120 m²; rotating gallery 65 m²; public WC 10 m²; circulation 30 m² | Restricted archive 45 m²; conservation/store 30 m²; staff office 22 m² | Public gallery loop never enters archive/conservation; loading and staff entry are separate. |
| PLA-029 Theatre | Foyer 95 m²; ticket/entry 18 m²; auditorium 210 m² (120–160 seats); stage 90 m²; accessible WC 18 m²; circulation/egress 55 m² | Backstage/dressing 55 m²; green room 25 m²; equipment store 20 m²; control booth 12 m² | Foyer-to-auditorium route is direct; backstage has a separate staff route; exits remain obvious and unobstructed. |
| PLA-030 Creative studio | Main studio 95 m²; music/rehearsal room 45 m²; wash/store 18 m²; WC 8 m²; circulation 22 m² | Quiet edit/listen room 35 m²; material store 20 m²; staff nook 15 m² | Noisy music room acoustically separated from quiet listening/edit room; messy work has washable surfaces and sink access. |
| PLA-031 Makers' workshop | Main safe work floor 190 m²; hand-tool zone 55 m²; material store 35 m²; finished-work display 25 m²; WC 8 m²; circulation/safety clearance 45 m² | Staff/plan room 35 m²; small teaching/demo room 45 m² | Public demonstration zone is separated from powered tools and loading; clear emergency egress. |
| PLA-036 Railway station | Concourse/ticketing 110 m²; waiting 95 m²; public WC 18 m²; staff/security 18 m²; circulation 55 m² | Operations/crew room 55 m²; station store 25 m² | Concourse aligns with forecourt and platforms; staff rooms are not public shortcuts; platform edge protection and step-free boarding are required. |
| PLA-040 Passenger terminal | Ticket/check-in 65 m²; waiting hall 155 m²; public WC 20 m²; controlled boarding lounge 70 m²; baggage/service 35 m²; circulation 45 m² | Staff/operations 35 m²; small passenger support room 25 m² | Waiting hall has direct sightline to controlled boarding; cargo does not pass through passenger areas. |
| PLA-042 Harbour workshop/stores | Main repair bay 150 m²; tool store 35 m²; marine parts store 35 m²; staff/WC 18 m²; circulation 25 m² | Optional small office 20 m² | Large service doors open to restricted work yard; no public entry from quay. |
| PLA-051 Community school | Entry/reception 45 m²; 4 classrooms × 48 m²; shared learning/resource room 65 m²; activity/dining room 100 m²; WC/changing 30 m²; circulation 120 m² | 2 additional classrooms × 48 m²; staff/meeting 45 m²; library/resource 55 m²; storage/services 40 m² | Public forecourt reaches reception only; classroom/campus zones are controlled; outdoor learning court is enclosed and supervised. |
| PLA-052 General hospital | Public reception/waiting 110 m²; triage 24 m²; 4 consultation rooms × 16 m²; treatment room 35 m²; diagnostics 45 m²; pharmacy 22 m²; public WC 18 m²; circulation 130 m² | 6 short-stay rooms × 20 m²; staff base 35 m²; staff/support 65 m²; plant/store 55 m² | Public outpatient route is separate from ambulance/service entry; clinical rooms are restricted; this is a fictional service venue, not a medical simulation. |
| PLA-053 Mall | Public atrium/circulation 260 m²; 12–18 retail units averaging 45–65 m²; food court 150 m²; public WC 35 m²; family/quiet room 18 m²; services/circulation 180 m² | Optional upper retail/experience units and seating 450–600 m² | Public atrium is the orientation centre; each shop has a clear frontage; loading, waste and staff circulation are fully separate. |
| PLA-056 Cinema | Foyer/ticket 85 m²; main auditorium 190 m² (90–120 seats); personal theatre 48 m² (12–20 seats); public WC 20 m²; circulation 45 m² | Projection/control 18 m²; staff/store 25 m²; acoustic/service zones 35 m² | Foyer connects to both rooms; personal theatre is intimate and optional; projection/backstage remains restricted; exits are visible. |

### Supporting indoor/outdoor service structures

- PLA-025 Nursery: potting/work room 45 m², seed/store 22 m², staff nook 12 m², greenhouse benches and irrigation lanes inside the 42 × 18 m primary greenhouse.
- PLA-037 Bus interchange: covered passenger shelter 18 × 6 m, waiting room/kiosk 8 × 6 m where needed, public WC module 6 × 5 m; the remainder is open bays and turning geometry.
- PLA-038 Transport service yard: maintenance shed 24 × 14 m, store 10 × 8 m, staff room 8 × 6 m; vehicle movement remains staff-only.
- PLA-041 Working docks: cargo sheds 28 × 16 m and 22 × 12 m, operations cabin 8 × 6 m; remaining site is wharf apron, vehicle clearance and secure loading.
- PLA-050 Coastal shelter: one open-sided 16 × 12 m shelter; no enclosed commercial interior.
- PLA-054 / PLA-055 overlooks: open-air terraces with a 3 × 4 m wind shelter only if needed; no café, ticketing or shop.
- PLA-008 / PLA-033 bridges, PLA-001 / PLA-007 / PLA-009 / PLA-019 / PLA-032 / PLA-034 public spaces and PLA-011 / PLA-024 / PLA-026 / PLA-046–049 natural places are intentionally open-air and do not require artificial interiors.

**Interior completion rule:** These room programmes define the intended use, approximate net area and adjacency for the principal explorable venues and reusable home types. Detailed CAD-like wall/door/window drawings, furnishing coordinates, collision meshes and accessible turning-circle validation are production tasks; do not treat the room schedule as a finished 3D floor plan.
