# Oshawa and Courtice performance

The final build exceeded the +1 ms mean frame-time budget at Simcoe & King, Townline & Highway 2, Trulls & Prince Rupert, Taunton & Townline.

The final run used a fresh Unreal Engine 5.8.3 editor session on macOS with all 432 HLOD actors available to stream. The initial update was measured in the editing session. Both runs used the same checkpoints and view directions. The original map had no Prince Rupert Drive, so the Trulls Road baseline used a proxy at (5500, 850) metres.

## Stationary checkpoints

Mean frame times in milliseconds. The change compares the final capture with the original map. P95 measures the 95th percentile of editor frame intervals.

| Location | Baseline | Initial update | Final | Change | P95 baseline | P95 initial | P95 final |
|---|---:|---:|---:|---:|---:|---:|---:|
| Simcoe & King | 16.67 | 16.87 | 33.33 | +16.66 | 19.52 | 18.89 | 34.77 |
| Townline & Highway 2 | 17.61 | 17.61 | 33.43 | +15.82 | 24.19 | 21.35 | 36.36 |
| Trulls & Prince Rupert | 18.29 | 17.40 | 33.43 | +15.14 | 25.83 | 21.07 | 35.25 |
| Taunton & Townline | 18.76 | 18.49 | 33.24 | +14.47 | 26.47 | 23.34 | 35.01 |

## CPU, GPU and texture streaming

Values follow the same order in each cell, from baseline through the initial update to the final release.

| Location | Game thread (ms) | GPU (ms) | Wanted mips (MiB) | Loaded (%) |
|---|---:|---:|---:|---:|
| Simcoe & King | 6.90 → 6.49 → 8.06 | 9.27 → 9.71 → 24.89 | 25.24 → 25.24 → 25.24 | 100.00 → 100.00 → 100.00 |
| Townline & Highway 2 | 7.46 → 6.31 → 9.21 | 9.75 → 9.58 → 22.29 | 25.24 → 25.24 → 25.24 | 100.00 → 100.00 → 100.00 |
| Trulls & Prince Rupert | 7.40 → 6.22 → 8.83 | 9.56 → 9.81 → 22.34 | 25.24 → 25.24 → 25.24 | 100.00 → 100.00 → 100.00 |
| Taunton & Townline | 7.41 → 6.26 → 7.63 | 9.47 → 9.65 → 23.68 | 25.24 → 25.24 → 25.24 | 100.00 → 100.00 → 100.00 |

Non-streamed texture memory at Simcoe and King was 188.6 → 259.1 → 188.6 MiB. These values include editor resources.

## Driving at 80 km/h and higher

The automated sports car used Chaos steering and throttle. Each pass drove 650 m east on Highway 2 across Trulls Road, then 650 m north on Trulls across Prince Rupert Drive. The table includes only samples at or above 80 km/h.

| Run | Road | Peak km/h | Frames | Mean ms | P95 ms | Max ms | >50 ms | >100 ms |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Final | Highway 2 | 93.3 | 730 | 33.3 | 36.6 | 152.6 | 6 | 1 |
| Final | Trulls Rd | 93.2 | 724 | 33.5 | 38.3 | 61.6 | 4 | 0 |
| First | Highway 2 | 93.3 | 1063 | 23.4 | 25.9 | 652.8 | 1 | 1 |
| First | Trulls Rd | 93.2 | 966 | 25.2 | 26.3 | 90.2 | 4 | 0 |
| Repeat | Highway 2 | 93.3 | 965 | 25.9 | 28.3 | 821.4 | 1 | 1 |
| Repeat | Trulls Rd | 93.2 | 965 | 25.1 | 26.5 | 36.3 | 0 | 0 |
| 210 m | Highway 2 | 93.3 | 982 | 24.7 | 26.2 | 39.2 | 0 | 0 |
| 210 m | Trulls Rd | 93.2 | 972 | 26.0 | 26.1 | 1106.7 | 1 | 1 |
| Incremental | Highway 2 | 93.3 | 1018 | 23.8 | 26.0 | 34.8 | 0 | 0 |
| Incremental | Trulls Rd | 93.2 | 977 | 25.5 | 26.0 | 719.9 | 2 | 1 |

The two final drives recorded 10 frames above 50 ms. The hitch-free target remains unmet.

## Causes and diagnostic tests

The original two Highway 2 passes recorded isolated 653 ms and 821 ms delays. The editor logged no concurrent World Partition status change. Later tests showed garbage collection pauses about 61 seconds apart, consistent with the editor’s 61.1-second purge interval. The log directly confirms long object reachability scans in both diagnostic runs.

- With the loading range set to 210 m, the scan took 1,050.4 ms during a 1,106.7 ms frame on Trulls Road.
- With incremental reachability enabled and a 2 ms target, a single iteration took 712.6 ms during a 719.9 ms frame. The complete scan took 761.8 ms across multiple frames.
- The fresh editor logged a 77.0 ms scan during the final Highway 2 pass. A loading-range change and incremental collection both failed to eliminate the earlier pauses. The final build retains the original settings.

The telemetry does not establish the cause of every long frame. Timing includes the editor and may differ in a standalone build.

## Capture method

Play In Editor at 2027 × 1090. The three stationary captures contained 2,040, 2,139 and 1,113 frames. The recorder requested stat unit, stat gpu and stat streaming, and collected Unreal CSV profiler data. Each checkpoint allowed three seconds to settle and six seconds for timing. Mean frame values exclude the first and last four frames of each window to allow for capture latency. The P95 and driving measurements use wall-clock intervals between editor post-tick callbacks. Screenshots were taken outside timing windows. The original background throttling setting was restored after each run.

## Test conditions

The final capture exceeded the budget. The input and output viewport dimensions matched the baseline. A subsequent power check found a 4% battery that was discharging while the Mac reported AC power. The cause of the frame-time difference remains uncertain. A short test disabling distant shadows and HLOD display at Taunton showed no material improvement. The project retains its original quality, loading range and garbage collection settings. Repeat the test under stable power before drawing conclusions about hardware performance.
