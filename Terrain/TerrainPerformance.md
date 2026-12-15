# Oshawa and Courtice performance check

All six views met the +2 ms frame-time and +1 GB graphics-memory thresholds in the editor tests. The earlier continuous 401 drive exceeded 50 ms on 1 of 20,656 intervals at or above 120 km/h. The hitch-free target remains unconfirmed.

The final map includes corrected elevations for 40 Prince Rupert lots and rebuilt distant geometry (HLODs). The six views, 1 km freeway test and two neighbourhood drives were repeated after that work. The end-to-end drive, 880 m repeat and other road samples precede the lot adjustment.

Two 7 m ramp joint caps were realigned and the Corners navigation volume was widened after profiling. The road contact checks include the cap corrections. Timing and memory were not measured again after these changes.

## Frame time by location

Lower is faster. All times are in milliseconds. Before and final are mean frame times. P95 and GPU mean use the updated map.

| Location | Before | Final | Change | P95 | GPU mean | Within +2 ms |
|---|---:|---:|---:|---:|---:|---:|
| Simcoe & King | 16.94 | 16.88 | -0.06 | 17.14 | 10.87 | Yes |
| 401 at Harmony | 16.67 | 16.70 | +0.04 | 17.13 | 10.50 | Yes |
| Highway 2 & Townline | 16.94 | 16.67 | -0.27 | 17.04 | 10.33 | Yes |
| Trulls & Prince Rupert | 16.72 | 16.67 | -0.06 | 17.08 | 10.78 | Yes |
| Taunton & Townline | 16.98 | 16.74 | -0.24 | 17.15 | 10.57 | Yes |
| Parkwood | 16.70 | 16.70 | -0.00 | 17.10 | 10.49 | Yes |

Stationary frames longer than 50 ms were recorded at Simcoe & King (1 of 230, worst 74.89 ms).

## Graphics memory

The Mac uses unified memory. Unreal’s memreport gives a rendering hardware interface (RHI) resource total and an allocated Metal heap. These overlap, so each is compared separately. The checks use 1,000,000,000 bytes for 1 GB. Figures below are MiB.

| Location | RHI before | RHI final | Change | Heap before | Heap final | Change |
|---|---:|---:|---:|---:|---:|---:|
| Simcoe & King | 4819.9 | 4892.6 | +72.8 | 6720.0 | 7232.0 | +512.0 |
| 401 at Harmony | 4823.7 | 4908.6 | +84.9 | 6720.0 | 7232.0 | +512.0 |
| Highway 2 & Townline | 4762.4 | 4903.3 | +140.8 | 6720.0 | 7232.0 | +512.0 |
| Trulls & Prince Rupert | 4834.1 | 4924.1 | +90.0 | 6720.0 | 7232.0 | +512.0 |
| Taunton & Townline | 4783.5 | 4921.8 | +138.3 | 6720.0 | 7232.0 | +512.0 |
| Parkwood | 4840.7 | 4917.5 | +76.8 | 6720.0 | 7232.0 | +512.0 |

These six snapshots include editor allocations. They cannot establish the peak physical GPU residency of a packaged game.

## Highway 401 at speed

The existing Chaos car drove east through the Harmony bend. The controller supplied throttle, braking and steering. Physics settings and game speed stayed unchanged. Timing counts only intervals at or above 120 km/h.

| Map | Result | Peak km/h | Metres at speed | Frames | P95 ms | Worst ms | Over 50 ms |
|---|---:|---:|---:|---:|---:|---:|---:|
| Before | complete | 123.3 | 933 | 1634 | 17.76 | 48.25 | 0 |
| Final | complete | 123.4 | 934 | 1627 | 17.89 | 47.17 | 0 |

No high-speed interval exceeded 50 ms on this roughly 1 km section of the updated map. Brief stutters below that threshold can still occur. This sample does not certify the whole freeway.

## Final check on Trulls Road and Prince Rupert Drive

The car followed the same two neighbourhood sections after the lot-height adjustment.

| Route | Outcome | Metres | Peak km/h | Maximum deviation m | Worst ms | Over 50 ms |
|---|---:|---:|---:|---:|---:|---:|
| Trulls at Prince Rupert | complete | 610 | 86.0 | 0.41 | 47.35 | 0 |
| Prince Rupert past number 46 | complete | 403 | 50.6 | 1.52 | 51.31 | 1 |

The driving tables include acceleration from rest. Deviation is relative to the target lane path. A completed drive confirms only the sampled path in that direction.

## Earlier drives before the lot adjustment

These results include the first checks on Trulls and Prince Rupert for comparison. The neighbourhood table above gives the final checks.

| Route | Outcome | Metres | Peak km/h | Maximum deviation m | Worst ms | Over 50 ms |
|---|---:|---:|---:|---:|---:|---:|
| 401 end to end | complete | 11,890 | 123.7 | 3.33 | 56.75 | 1 |
| Highway 2 at the Trulls junction | complete | 639 | 86.2 | 2.07 | 31.65 | 0 |
| Taunton past Townline and the yard | complete | 651 | 86.2 | 0.78 | 59.35 | 1 |
| Trulls at Prince Rupert | complete | 610 | 86.0 | 0.40 | 28.21 | 0 |
| Prince Rupert past number 46 | complete | 403 | 50.6 | 1.53 | 41.50 | 0 |

The end-to-end drive recorded 11,815 m at 120 km/h or faster, 20,656 intervals, 1 over 50 ms and a worst interval of 56.75 ms.

## Earlier repeat of the 6.72–7.60 km section

This 880 m test repeats the same eastbound lane from rest. Its results are separate from the continuous end-to-end drive.

| Route | Outcome | Metres | Peak km/h | Maximum deviation m | Worst ms | Over 50 ms |
|---|---:|---:|---:|---:|---:|---:|
| 401 repeat 6.72 to 7.60 km | complete | 880 | 123.4 | 2.98 | 29.07 | 0 |

The repeat recorded 806 m at 120 km/h or faster, 1,411 intervals, 0 over 50 ms and a worst interval of 29.07 ms.

A slow interval can result from rendering, streaming, the editor or another process. The capture measures overall elapsed time and does not identify the cause.

## Creek crossings during the earlier freeway drive

The recorded car path crossed these modelled channels. Crossing positions interpolate between adjacent telemetry samples in game coordinates. The speeds come from the two samples bracketing each crossing.

| Route | Creek | X east m | Y south m | Entry km/h | Exit km/h |
|---|---:|---:|---:|---:|---:|
| 401 end to end | Oshawa | -754.4 | 1894.6 | 123.3 | 123.3 |
| 401 end to end | Harmony | 2966.2 | 2224.3 | 123.5 | 123.4 |
| 401 end to end | Farewell | 3592.9 | 2861.8 | 123.4 | 123.4 |

## Capture sequence

| Version | Start in Toronto | Scope |
|---|---:|---:|
| Baseline | 2026-12-14 06:49:26 EST | Before terrain work |
| Earlier terrain pass | 2026-12-14 07:27:27 EST | Before raising or lowering the 40 lots |
| Final | 2026-12-14 07:42:18 EST | After adjusting the 40 lots and rebuilding HLODs |

## Test conditions

Unreal Engine 5.8.3 on macOS, Play In Editor at 2027 × 1090 with 100% internal render scale. The baseline is the version immediately before the terrain pass. Each view settled for 2.5 seconds before four seconds of measurement. The commands stat unit, stat gpu and stat streaming ran during both captures.

Engine CSV frame times omit four frames at each measurement boundary. Screenshots and memreport captures occurred outside those windows. P95 means 95% of measured intervals finished within that time. Driving times use the editor’s post-frame clock. The timing summary uses every observed interval. Vehicle telemetry lists snapshots approximately every half second. Both benchmark runs used the same route, positions and yaw.

[Checkpoint data](TerrainPerformance.csv) · [Vehicle telemetry](DriveTelemetry.csv)
