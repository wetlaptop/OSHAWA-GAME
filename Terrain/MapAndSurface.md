# Terrain colours and navigation map

## Ground cover

`/Game/OC/Materials/M_Landscape_OC` reads `T_OCZones` in world space. The 2,017 × 2,017 lookup covers X from −1,700 to 9,589.6 m and Y from −3,300 to 4,764 m. The centre of the first texel is the northwest corner. Each step represents 5.6 m east or 4 m south. The 4,096 × 4,096 navigation map covers a larger area. Keep the two projections separate.

The default colours come from the project’s road shoulders, field and woodland masks, creek and shoreline bands and lot overrides. These are stylised zones. Their boundaries have not been surveyed. The shader blends exposed dirt from 25° to 30° and modulates colour and roughness with a seamless texture sampled at 20, 80 and 300 m. Near the camera, farm soil has grid-aligned furrows 86 cm apart. The fine detail fades between 20 and 110 m.

### Repaint a local area

1. Load the level and the desired editing area. Place `/Game/OC/Blueprints/BP_PaintZone` at the patch centre. Set **Extent East M** and **Extent South M** to the full width and depth in metres. Position the point in X and Y. Its height and rotation do not affect the mask.
2. Set **Surface Index** from the table below. Use **Polygon Sides** of 0 for a grid-aligned rectangle or 3–64 for a regular polygon scaled to fit the patch. A value of 24 gives a rounded patch. Clear **Active Stamp** to skip it.
3. Load all paint-zone actors. Run `/Game/OC/Editor/EUW_PaintZones`. Inspect the result in **T_OCZones** and save the texture and level if satisfied. Keep brushes from overlapping where the exact colour matters. Later draws take precedence.
4. Each run starts from the editor texture **T_OCZoneBase**. To restore the base colours, disable every stamp and run the widget again. To update the underlying zoning permanently, reimport the base with the same orientation, dimensions and palette. Rebuilding the zone texture does not change the heightmap.

| Surface Index | Landscape layer | Colour in sRGB |
|---:|---|---|
| 0 | Grass_Lawn | #829859 |
| 1 | Grass_Field | #A4A162 |
| 2 | Dirt | #A28A68 |
| 3 | Soil_Farm | #88654A |
| 4 | Gravel | #948B76 |
| 5 | AsphaltEdge | #625F5B |
| 6 | ForestFloor | #58653D |
| 7 | Sand | #CFBD92 |
| 8 | Mud | #786955 |

The widget writes a colour texture. It does not allocate nine weightmaps on each landscape component or import geographic polygons. The native Landscape Layer Blend nodes support higher-priority painted colours. If using manual landscape painting, create or assign Layer Info assets for the required names and keep each component to four painted layers or fewer. The material does not depend on a runtime virtual texture.

## Navigation map

**T_MapBase** serves both the minimap and the full map. **T_GroundPlate** includes the projected environment, streams, low-contrast relief, and roof-grey fills with a one-pixel border. The fills use the oriented bounds of placed meshes and commercial modules. They represent the game geometry, including estimated buildings. They do not establish property boundaries.

Relief in surveyed areas uses a northwest-lit slope image derived from Natural Resources Canada’s CanElevation HRDEM bare-earth terrain model. It blends with game relief at tile edges. The [map checks](MapChecks.json) list the source tiles. The measured coverage field refers to the entire texture rectangle before water and road overlays.

**EUW_BakeMap** draws the loaded road splines over the ground plate and composites **T_RoadType** last. For a road-only edit, load every road cell, let the two editor textures finish compiling, run the widget, inspect the map texture and save it. A name, lot, terrain or projection change requires refreshing the relevant source plate before this step. Both layers and the render target use a 4,096 × 4,096 grid. Render target gamma is 1.

[Map checks](MapChecks.json) records the projected pixel coordinates of the Simcoe and King origin and the Trulls and Prince Rupert anchor. The transform checks compare Blueprint output with an independent linear conversion from the map bounds. [Material settings](SurfaceChecks.json) records the ground lookup and colour palette.

## Review recorded road clearance

Run **EUW_RoadClipAudit** in the level editor. It plots stored findings from **DT_RoadClipAudit** for 45 seconds. Red marks terrain clipping, amber marks unexplained edge gaps, and violet marks missing ground readings. Cyan and light blue mark creek corridors and elevated decks. These last two classes are hidden by default. If there are no enabled findings, the viewport stays clear.

Each row’s **DevComment** stores ten fields separated by vertical bars. The first field controls visibility. Use 1 to show the point or 0 to hide it. The following fields give the class index, east X, south Y, spline Z, assessment, street, ground gap, lateral offset and span ID. All distances use metres. View the [source measurements](RoadClipFlags.csv) and [method](RoadClipAudit.md) before changing the terrain.

The viewer replays measurements. Recompute and refresh the source data after changes to roads, terrain or collision. The navigation map and the marker display do not modify contact geometry.
