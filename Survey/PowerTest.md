# Oshawa and Courtice on a 140 W charger

At the standard 85% render scale, all four checkpoints met the +1 ms frame-time budget. At 100%, all four checkpoints met it. The reference is the original map at 85%.

## Mean frame time in milliseconds

Lower is faster. The first two columns show the original map and the previous release test at 85%. The last two show the new runs with the charger connected.

| Location | Original | Prior test | Charger 85% | Charger 100% |
|---|---:|---:|---:|---:|
| Simcoe & King | 16.67 | 25.99 | 16.81 | 16.69 |
| Townline & Highway 2 | 17.61 | 39.15 | 16.81 | 16.71 |
| Trulls & Prince Rupert | 18.29 | 27.45 | 16.76 | 16.67 |
| Taunton & Townline | 18.76 | 28.67 | 16.81 | 16.74 |

At 85%, frame times improved at all four checkpoints compared with the prior release test. At 100%, the four views averaged between 59.7 and 60.0 fps. The charger rating describes the adapter. The tests did not measure wall power or isolate the effect of charging.

## Driving at 80 km/h and above

| Road | Run | Peak km/h | P95 ms | Worst ms | Frames over 50 ms |
|---|---:|---:|---:|---:|---:|
| Highway 2 | Prior 85% | 93.3 | 40.8 | 259.0 | 13 |
| Highway 2 | Charger 100% | 93.3 | 21.0 | 31.2 | 0 |
| Trulls Rd | Prior 85% | 93.2 | 43.9 | 62.7 | 11 |
| Trulls Rd | Charger 100% | 93.2 | 17.6 | 26.4 | 0 |

Both 650 m drives finished at 100% with no measured frame over 50 ms at speed. That result covers only these two route samples.

## How to read the results

Unreal Engine 5.8.3 on macOS, Play In Editor at 2027 × 1090. Each view settled for three seconds before a six-second sample. Engine CSV means omit four frames at each boundary. Driving intervals use the editor clock. P95 is the time within which 95% of frames completed.

The original map lacked Prince Rupert Drive. Its baseline used a nearby point on Trulls Road. Driving comparisons also change render scale. The CSV preserves full timing windows and per-location GPU results.

Timings preceded a final cosmetic change to three stop signs. The new octagonal faces and lettering were checked in a separate play session. The full-resolution run kept the project’s existing graphics settings apart from render scale.
