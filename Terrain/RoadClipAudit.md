# Road and terrain clearance

The editor measured 76,385 points along 137.48 km of road across 1,024 loaded spline spans. Of those, 30,554 were at the pavement edges.

Terrain rose more than 5 cm above the deck at 0 points. 0 edge points had unexplained gaps over 25 cm. 0 samples had no measurable ground.

An additional 2,359 edge gaps over 25 cm occurred on raised freeway or ramp spans and 375 in modelled creek corridors. The findings include those samples for inspection. Their locations explain why a gap can be expected. These classifications do not prove the geometry of an individual bridge.

## Method

The scan reads the world endpoints and paved width from each loaded road spline mesh. Linear interpolation gives the visible deck elevation. It samples both ends and intervening stations no more than 10 m apart. Each station has five samples across the paved width, with the outer pair 15 cm inside each edge. Shared endpoints count on both spans.

At each point, vertical collision queries in the editor separately identify ground and nearby road support. The query skips intervening actors until it reaches Landscape or a ground extension outside the Landscape bounds. The clearance compares the spline deck with the traced ground. Positive values mean the road is higher. The contact column records a road or backing surface within 22 cm of that deck. Contact statistics supplement the independent tyre-path checks.

An elevated deck is a freeway or ramp more than 25 cm above its local base grade. Creek corridors extend 50 m to each side of the modelled channel. Classified gaps remain in the detailed findings. No result covers an unsampled point.

[By street](RoadClipAudit.csv) · [Findings](RoadClipFlags.csv) · [All samples, compressed CSV](RoadSamples.csv.gz)
