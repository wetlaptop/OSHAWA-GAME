# Editing the survey

## Control points

Open Content → OC → Data. DT_GeoControl records the measured coordinates. See [the 34 reference points](DT_GeoControl.json), [the fitted map coordinates](SurveyResiduals.json) and [the centreline checks](RoadControlAudit.json). The reference is Simcoe Street and King Street at 43.897582, −78.863643. The Trulls Road and Prince Rupert Drive junction is at 43.935951, −78.799458. Google Maps supplied point measurements, address pins and intervening samples. Google Street View informed the roadside details. Unsampled curves and obscured features remain estimates.

BPFL_Geo converts latitude and longitude to local metres, then rotates them into the concession grid. DA_MapInfo stores the origin, rotation, scale and bounds. EUW_GeoFit updates the map settings from DA_GeoCheckpoint. A change of origin or axes also requires updating BPFL_Geo's compiled coefficients, transforming the world and refreshing the atlas.

## Actor placement

The initial [anchor export](DT_GeoAnchors.json) and [block positions](GeoInstances.json) preserve pre-move data. [Restored.json](Restored.json) records the transferred locations. The initial placement pass used terrain traces and a grade fallback. The original Jimbo truck and character home points, the closed route and five live targets were retained. The quest location cache was refreshed in DT_JimboQuests. The ten moved navigation volumes use the project's dynamic Recast generation.

Load the relevant World Partition cells before running EUW_GeoSnapshot and EUW_GeoRestore. These utilities cover the recorded gameplay actors and their relative positions on assigned spans. Restore uses saved Z offsets. Recheck heights after terrain edits, review changed spline directions, and refresh quest coordinates and the map after moving targets. Changing the anchor alone does not move the baked district.

## Implementation limits

The saved project uses Blueprints, editor widgets and native Unreal data. Temporary editor Python automated authoring, inspection and play tests. The game has no Python dependency. The survey and road tables follow the project's GameplayTagTableRow convention with serialized fields. There is no custom S_GeoControl row type. Districts use static instanced meshes and instancing HLODs. The house style presets use numbered variants. Some construction options are baked into a shared mesh. The project does not generate the district on each play.

## TODO

- Confirm intervening road geometry, ramps, signs, elevations and obscured facades. See [roads](Roads.md) and [housing](Housing.md).
- For repeat surveying, add typed table rows, refresh the projection and quest cache from one utility, and rebuild house instances from anchor offsets.
- Test streamed navigation across each meeting point and run packaged benchmarks. The supplied measurements are Mac editor results.
