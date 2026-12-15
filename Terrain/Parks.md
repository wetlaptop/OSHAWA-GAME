# Trees, parks and the Toronto horizon

## Distant view

The [GeoNames point for Toronto’s Financial District](https://www.geonames.org/7870795/financial-district.html) is 43.64713° N, 79.38094° W. The same coordinate formula as BPFL_Geo puts it 49.89 km from Simcoe and King. The true heading on that local plane is 236.28°. The rotated game grid puts it at X −47,859.93 m and Y +14,077.97 m, or Unreal yaw 163.61°. From Lakeview face west and slightly toward the lake. From north of Taunton turn farther south.

The skyline uses one non-spatial static actor, no collision, no shadows and a single translucent unlit material. Its silhouette spans approximately 4.7° horizontally and 0.38° vertically. At a typical driving field of view it is only a few pixels tall. Nearby buildings, hills and trees can hide it. The sky dome encloses the distant plane. See [Toronto.json](Toronto.json) for the projected coordinates, camera headings and haze mode.

## How the planting works

The six PCG graphs in **Content → OC → Vegetation** store world-space planting points and static mesh spawners for street trees, yards, parks, woodlots, highway verges and farmland. The points were selected at edit time, after excluding road corridors, existing structures and driveway meshes, reserved locations, water and neighbouring trees. These exclusions are baked into the point lists. Moving a road or building later requires revisiting the affected points.

The map stores the same transforms in **BP_ParkCell** as static, spatially loaded mesh instances. It does not regenerate PCG at play time. To study a graph in a test level, use a PCG volume over the relevant world coordinates. Each point source culls sites outside its volume. Generating another copy in the playable map would duplicate the saved planting.

The canopy reuses the project's maple, oak, ash and fir geometry with size, proportion and foliage colour variations. Clipped cedar and cattail meshes supplement the existing shrub. New trees retain the source trunk collision. The low plants have no collision or shadow. [Vegetation.json](Vegetation.json) lists the new sites, graph connections, grid grouping and cull distances. Existing hero landscaping is preserved and excluded from the new scatter.

Parkwood has clipped borders and mature perimeter trees. Lakeview keeps an open lawn. Darlington has mixed stands around the approach, while the wooded creek corridors and Second Marsh use the new terrain surface. Farm hedges and highway clusters stay outside the road envelope.

## Remaining checks

- Confirm exact tree species, hedge alignments, gaps and seasonal colours against on-site or Street View samples. The placement uses representative patterns. It is not a parcel-by-parcel tree inventory.
- Check woodland edges, park paths and the Second Marsh boundary against verified land-use polygons. The creek and reed placement follows the terrain approximation.
- Verify the Toronto sightline from surveyed viewpoints. The game uses a flat grid, a generic skyline and artistic haze. It omits Earth curvature, atmospheric refraction and real weather.
