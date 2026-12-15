# Lake Run · Q5

Drive **Jimbo’s pickup** from the yard at 1432 Taunton Rd E. The game route measures about **12.87 km each way**, or **25.74 km round trip**. Distances follow the road centrelines and straight links to the two markers. Allow extra room to turn.

## Outbound

| Trip distance | Action |
|---|---|
| Start | Leave the north shoulder and head east on Taunton Rd E. Pass Trulls Rd. |
| 2.61 km | Turn right onto Courtice Rd. Stay southbound across Highway 2 at 7.25 km. |
| 11.10 km | Pass under Highway 401. Stay on Courtice Rd past the ramps. |
| 11.47 km | Take the sharp right onto Darlington Park Rd. Follow the bends west for 1.39 km. |
| 12.85 km | Turn left into the lot. Drive the pickup into the gold marker, roughly 19 m from the road centre. Wait for the return objective. |

## Return

Turn around in the lot and turn right onto Darlington Park Rd. After 1.39 km, turn left onto Courtice Rd. Go north under Highway 401, cross Highway 2 and continue to Taunton Rd E. Turn left. Drive 2.60 km west, past Trulls Rd. Pull right onto the north shoulder at the yard. Stop within 15 m of the original pickup spot, get out with **E** and talk to Jimbo to collect **$100**.

## Verification

The [route CSV](Q5Route.csv) lists both directions in Unreal metres with positive Y south. Jimbo’s pickup starts at the home anchor. The live Darlington target matches the Q5 quest cache. The 110 outbound road spans meet in plan, with at most 2.5 cm between adjoining deck heights.

All 7,210 [terrain samples](RoadSamples.csv.gz) on those spans passed the clearance check. Along-road spacing was at most 10 m, with five lateral offsets. Twenty samples under Highway 401 lacked a separate deck-contact reading. The [tyre-path audit](DriveAudit.csv) found no missing contact, height error over 25 cm or sampled grade above 12% on the three streets. Its 34,116 traces cover the full streets, including portions outside Q5.

These are static checks. The 9.8 m link from the parked truck to the road centre and the 18.9 m link into the lot are estimates. Neither link, the turn around the marker nor continuous pickup travel was tested by driving this route. The return uses the same terrain samples in reverse.
