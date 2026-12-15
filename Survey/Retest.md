# Oshawa and Courtice rendering retest

The retest exceeded the +1 ms frame-time budget at all four checkpoints. Compared with the first release run, mean frame time improved at three locations and rose by 5.72 ms at Townline and Highway 2.

## Mean frame time in milliseconds

The initial update was measured in the editing session. Each release run used a fresh editor session with the original rendering settings. The last column compares the retest with the original map.

| Location | Original | Initial update | First release run | Retest | Change |
|---|---:|---:|---:|---:|---:|
| Simcoe & King | 16.67 | 16.87 | 33.33 | 25.99 | +9.33 |
| Townline & Highway 2 | 17.61 | 17.61 | 33.43 | 39.15 | +21.54 |
| Trulls & Prince Rupert | 18.29 | 17.40 | 33.43 | 27.45 | +9.16 |
| Taunton & Townline | 18.76 | 18.49 | 33.24 | 28.67 | +9.91 |

To match earlier tests, the means exclude four frames at each end of each timing window. At Townline and Highway 2, the last three editor intervals lasted 217 to 265 ms. Including the full window, editor intervals averaged 44.48 ms there.

The original map lacked Prince Rupert Drive. Its comparison point was on Trulls Road at (5500, 850) metres. Retest GPU times ranged from 10.2 to 19.4 ms.

## Driving at 80 km/h and higher

| Road | Pass | Peak km/h | P95 ms | Worst frame ms | Frames over 50 ms |
|---|---:|---:|---:|---:|---:|
| Highway 2 | Initial | 93.3 | 25.9 | 652.8 | 1 |
| Highway 2 | First release | 93.3 | 36.6 | 152.6 | 6 |
| Highway 2 | Retest | 93.3 | 40.8 | 259.0 | 13 |
| Trulls Rd | Initial | 93.2 | 26.3 | 90.2 | 4 |
| Trulls Rd | First release | 93.2 | 38.3 | 61.6 | 4 |
| Trulls Rd | Retest | 93.2 | 43.9 | 62.7 | 11 |

The retest completed both 650 m routes. It recorded 24 frames over 50 ms at speed, so the hitch-free target remains unmet.

Unreal Engine 5.8.3 on macOS, Play In Editor, 2027 × 1090. Stationary table values come from engine CSV data. Driving measurements use elapsed editor frame intervals. P95 is the time within which 95% of frames completed.


## Other checks

- H opened the cheat menu. Activating Spawn supercar increased the car count from four to five and resumed play. The encounter test used the force event, then sent Jimbo home. His before and after positions matched. [Test data](PlayChecks.json)
- The full map shortcut focused exactly on the junction. The grey star was visible only on the full map. [Marker test](MapTest.json)
- All five jobs reached their saved turn-in states and paid a total of $280 in an isolated editor test with travel skipped. [Quest checks](QuestPlay.json)

Both timing runs used the standard visual configuration. The full-resolution launch option and the separate double-size screenshot captures are outside these measurements.
