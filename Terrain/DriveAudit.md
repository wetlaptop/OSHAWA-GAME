# Road contact audit

221,646 downward traces covered 137.48 km of centreline across 33 named routes. The checks produced 0 flags.

Each span uses simplified collision in the loaded Unreal editor world. Sampling follows two tyre paths spaced 1.6 m apart on each side of the centreline. Lane centres are a quarter of the pavement width from the middle. Ramps, if included, use one central pair. The maximum point spacing is 2.5 m. Offsets meet at shared bends. Traces ignore pawns.

The audit flags missing contact within 1.25 m above or below target grade, a surface over 25 cm from nominal deck height and a measured longitudinal slope over 12%. Steep approaches, terrain, curbs, props and crossing decks can each cause a flag. The grade calculation compares consecutive hits within a single road span.

This checks sampled wheel paths. A brief seam between samples, overhead clearance problem or body collision can still occur. The separate vehicle test measures motion with Chaos physics.

[Route summary](DriveAudit.csv) · [Individual findings](DriveFlags.csv)
