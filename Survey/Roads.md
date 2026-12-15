# Roads and terrain

## Drive to Prince Rupert

From Simcoe and King, follow King east through Townline. The road continues as Highway 2. Turn left on Trulls, pass Nash and Pebblestone, then turn left onto Prince Rupert Drive. The entrance is about 450 m north of Pebblestone.

Prince Rupert runs 1.01 km west to Tooley Road, with a branch at Lord Duncan Court. The rural road has unmarked asphalt, grass verges and no sidewalks. At Trulls, look for the stop sign and street blades on the south shoulder and the lamp on the north side. The turn is at map coordinates **(6,178.54 m east, 2,516.63 m north)**.

## What was checked

The city keeps Simcoe and King as its origin. The survey uses 34 Google Maps reference points. Rotating local east and north by −17.32768° aligns the Simcoe–Taunton direction with map north at unit scale. Multiply metres by 100 and reverse north for Unreal Y.

- All 761 original road actors were reused. The exported world contains 1,015 tagged spline spans covering 136.83 km across 31 street and ramp names.
- At all 29 named two-road controls, each road centreline passed within 40 m of the reference. The same points guided placement, so this checks the build against its inputs. Accuracy between controls remains unverified.
- The original landscape and 252 m World Partition cells remain in place. Instanced ground strips extend the playable surface and support the Lakeview and Darlington approaches. The road bounds have at least 400 m of padding in the map frame.
- The Unreal HLOD builder saved **432 proxy actors**, confirmed in the release files. Five neighbourhood instancing layers account for 275 proxies. The existing layer accounts for 157. Residential proxies use 504 m cells with a 1,008 m loading range. The build reported zero errors and zero warnings.

## TODO

- Check the curves between controls and the exact King–Bond merge against additional map samples. Verify lane markings, sidewalk sides, signs and streetlight spacing where road-class defaults were used.
- Replace the at-grade Highway 401 crossings with surveyed overpasses and ramps. Seven ramp ends were adjusted to meet the road surfaces. Median openings and sound walls remain approximate.
- Check shoreline transitions and ditch depths against elevation data. Beach slopes and grassy swales use surface meshes. The extension adds no new landscape components or painted landscape layers.
