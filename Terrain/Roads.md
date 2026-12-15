# Road positions and coverage

The editor export contains 1,024 spans on 33 unique named routes, including ramps. Their combined length is 137.48 km.

[RoadControls25.csv](RoadControls25.csv) compares the positions of 29 existing two-road controls against both named centrelines. **29 of 29** are within 25 m of both. These controls were used for layout, so the small residuals measure how faithfully the map preserves its inputs. They cannot establish real-world accuracy between controls.

[Junctions.csv](Junctions.csv) lists 69 detected crossings. It omits ramps and merges at shallow angles, combines junctions within 6 m, and lists overpasses separately from at-grade turns. The reference distance column identifies the nearest existing two-road control. A point within 25 m can refer to a different pair of streets in the same junction.

[ChainChecks.csv](ChainChecks.csv) follows the named streets between fixed points. It splits the graph where centrelines meet or a street reaches the width of an adjoining road. Elevations must agree to within 25 cm. Highway 401 joins other streets only via ramps. These checks confirm route continuity in the exported geometry. They do not test turning restrictions, traffic directions, wheel contact or frame timing.

The highest segment grade is 11.22% on Harmony Rd ramp. The highest Highway 401 grade is 2.37%. These are calculated between spline endpoints. Wheel contact and clearance are separate checks.

## TODO

- Independently verify the centreline between controls. Check the downtown one-way splits, arterial signal timing, railway alignment, driveway openings and all ramp shapes against current imagery.
- Verify exact frontages and setbacks on the hero street. The project preserves the prior street alignment and lot controls.
- John and Richmond use estimated offsets between the existing north–south streets. Verify their precise termini and alignment.
