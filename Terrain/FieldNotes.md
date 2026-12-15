# Terrain, roads and buildings

This is a playable approximation of Oshawa and Courtice. The game keeps Simcoe and King at the origin. One metre is 100 Unreal units. Positive X runs east and positive Y runs south along the rotated concession grid. Some older survey exports and the Jimbo audit use north-positive Y.

[Interactive coverage](Coverage.html) · [Game atlas](../Atlas.png) · [Downtown](MapDowntown.png) · [Trulls and Prince Rupert](MapHero.png)

## Ground survey

| Part of the grid | Vertices | Interpretation |
|---|---:|---|
| Measured relief blended into the game | 1,352,572 | New elevations differ from the designed terrain after 16-bit quantization. |
| Source available, design grade retained | 444,487 | Includes roads, pads, waterways and places with zero encoded change. |
| No valid return | 2,271,230 | Estimated terrain, including water and gaps in Courtice. |
| Entire Landscape | 4,068,289 | 2,017 × 2,017 vertices across 64 streaming proxies. |

The [NRCan source tile](elevation/DTM_Source.json) covers 44.17% of the existing Landscape grid. Filtered bare-earth relief affects 33.25% of that grid. The [blend check](elevation/Blend.json) uses the design before local road-edge corrections as the baseline. The final 171 corrections raised terrain by at most 4.57 cm. Roads and house pads keep their design grades. The blend fades in beyond road and building setbacks. It fades out near creeks and the shore. Its contribution is limited to about ten vertical metres. The map's hillshade uses a larger rectangle, so its coverage percentage differs.

The edited ground falls toward Lake Ontario. The downtown grade is nearly flat. Rolling fields, bluffs, wetland, and the Oshawa, Harmony and Farewell channels are stylized. The lake plane is at 74.8 m above sea level, or −31.291 m in the game. The outer apron beyond the Landscape includes Jimbo's yard. Prince Rupert uses estimated heights.

[Ground.r16](elevation/Ground.r16) stores the final merged game heightmap. It uses unsigned little-endian 16-bit samples, ordered from the northwest vertex. The original vertex spacing is 5.6 × 4 m. The height encoding is 70 + raw × 130 / 65,536 metres above sea level. The Unreal scales are 560, 400 and 25.390625. The Landscape actor Z is 2,890.9 cm. The game datum is 106.091 m. The [source grid](elevation/DTM.md) uses zero for missing cells. Preserve the validity mask when using it. The [blend mask](elevation/Blend.u8) uses 0 for gaps, 1 for retained grade and 2 for adjusted vertices, in the same row order.

## Roads

The [control check](Roads.md) covers nine connected routes and 29 two-street controls. These controls also informed the road layout. [Terrain clearance](RoadClipAudit.md) and [wheel contact](DriveAudit.md) measure the finished geometry independently. [Deck pieces](BridgePieces.json) list the spans used to dress creek crossings, ramps and viaducts. Highway 401 rises by as much as 6.7 m over the design grade. The Harmony approach has a flatter section at Bloor before it climbs.

The [Lake Run itinerary](Q5Route.md) follows Taunton Road East, Courtice Road and Darlington Park Road. The route check covers the road spans. It does not verify passage of the truck through every turn.

## Building and planting workflow

The atlas uses 7,054 placed instances across ten styles, including repeated storefront modules and the arena. The [kit audit](BuildingAudit.json) records 2,508 H6 and B1–B4 modules, including the retained arena. The [editable lot list](BuildingLots.csv) covers a subset. The 24 facade modules removed to clear John and Richmond are excluded. The yard pass placed 77 community mailboxes, 805 bin groups, 275 hoops and 298 postboxes.

- [Buildings and landmark modules](Buildings.md) covers the six house types and four commercial and civic families.
- [Planting and Toronto](Parks.md) describes six editor PCG graphs and 17,433 planted sites in 156 baked cells. The skyline sits 49.89 km from the origin at a game yaw of 163.61°.
- [Surface and map editing](MapAndSurface.md) covers the nine surface layers, local paint stamps, the road audit display and the map bake.
- [CSV road editing](StreetEdits.md) and [deck restoration](ConformRoads.md) describe the two road utilities.

## Editor handoff and outstanding work

The project uses native Blueprint, material, data, PCG and Editor Utility assets. Temporary Python scripts supported offline elevation processing, editor authoring and instrumentation. No runtime script, C++ module or third-party plugin ships with the project. The 547-actor World Partition build completed with one repeated console-variable lookup warning and no errors. See the [build excerpt](HLOD.txt).

| Area | TODO |
|---|---|
| Ground truth | Obtain the missing Ontario or NRCan coverage. Import independent OSM centrelines and outlines. Verify setbacks, one-way streets, bridges, rail, intersections, signs, and parcel positions against current imagery. No new OSM extract was available for this pass. |
| Visual calibration | Verify the requested Street View samples for each zone. Recheck Jimbo's frontage, downtown corners, plaza parking, the museum, Parkwood and the park gates. The previous view of 46 Prince Rupert obscured the house. Its facade, garage and driveway remain estimates. Check the driveway edge at the sloping ground near the garage for a visible seam. |
| Landscape | Separate the merged grade into DEM_Base, Fixups and the reserved spline layer. The current edit stack retains the existing layer names, imports into the first layer and sets the other sculpt weight to zero. The original project retains the earlier sculpt. Local pad and road adjustments are baked. Runtime virtual texture blending and live shaper splines remain outstanding. |
| Utilities | The in-editor road audit displays the stored readings. The deck utility restores a prepared checkpoint. The 50 m terrain traces, regrading, placement selection and clearance scans ran during authoring. After changing geometry, refresh those measurements and checkpoints before relying on the tools. |
| Rendering | Keep checking per-component weight counts, bridge Nanite coverage, collision and distance cuts. The map uses instanced groups and the existing HLOD layout. District Packed Level Actors and separate vegetation impostor tiers remain outstanding. |
| Play | Test each arterial in both directions, the entire pickup round trip including both parking areas, and prolonged unscripted random encounters. Repeat high-speed tests on a packaged build. |
