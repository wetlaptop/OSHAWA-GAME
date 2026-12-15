# Gameplay checks

These tests used a separate copy of the project in Unreal Engine 5.8.3 on Mac. The archive contains no player save. The save slot remains OC_Jimbo_01. The five quest IDs and the vehicle physics settings are unchanged.

## Placements and navigation

The [placement log](Snaps.json) lists 55 placements. The [reopened level check](GameplayAudit.json) covers Jimbo, his pickup, nine encounter locations, ten navigation volumes, the five destination caches and the 20 route points. The [lot grade check](HeroLotGrades.json) includes the 40 adjusted houses along Prince Rupert Drive.

In the first walking test, the Corners location had ground support but no usable navigation path. The Corners volume was widened from 21 × 21 m to 52.5 × 52.5 m around the same centre. The other volumes kept their original sizes. Recast generates paths in those volumes at runtime.

The [repeat walking and truck test](NavCheck.json) used a fresh session. The player moved near each spot to stream its surroundings. Jimbo's AI controller received a short destination about 1.2 m away. The test checked arrival, floor support and vertical displacement. All ten locations passed. This covers local approaches only.

Jimbo's own route timer moved his truck around the 3.87 km loop and returned it to its parking spot. The simulation ran at up to 16 times normal speed. The test compared truck positions against the spline. It did not test collisions with passing traffic.

## Encounters and quests

The [encounter test](Encounter.json) called the existing random event 30 times in quick succession. Jimbo appeared 229.48 m away without a forced spawn and returned home. The full 90-second interval between rolls still needs a real-time test.

[All five jobs](QuestPlay.json) completed. Mulch Money, Parts Run, Check the Lot, Fancy Delivery and Lake Run paid a combined $280 and added five affinity points. The test read the rewards back from the staging save and verified the reset. It used teleports between objectives and direct truck possession for Lake Run. The [25.74 km itinerary](Q5Route.md) has road contact checks. Driving the full pickup round trip and both parking manoeuvres remains a TODO.

## Map

[Find Prince Rupert Dr](MapPlay.json) centred the marker with zero measured UV error when the button's click event ran. Closing the map resumed play. The [baked image checks](MapChecks.json) matched 100 of 100 hero samples, 1,020 of 1,020 unlabelled road centres and 6,964 of 6,964 unlabelled roof centres. These checks compare the map texture with the placed geometry. Independent survey validation remains outstanding.
