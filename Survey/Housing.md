# Courtice and Oshawa housing

## Find Prince Rupert Drive

Follow Trulls Road north past Pebblestone Road. Turn left onto Prince Rupert Drive. The first numbered home on the right is **46**. Look for a long asphalt drive, two front gables, a white double garage on the right and a small plaque on the porch. Continue west to **38** for a pale facade and left garage, then **36** for the gable-front style. Lord Duncan Court has eight additional lots.

The eastern stretch uses grass shoulders, mature trees and deep setbacks. Google Maps positions and sampled Street View images informed the layout. Street View blurred the property at 46 in the September 2024 imagery. The address point and neighbouring houses guided the estimate. The shared H1 model uses a 19 × 14 m body, grey stone, grey siding and a charcoal roof. Those dimensions, finishes and the garage side are estimates. The mapped centre is approximately 6,139 m east and 2,565 m north of Simcoe and King in the rotated game grid.

## Edit the kit

In the Content Browser, open **OC → Blueprints**. Dimensions below are in metres. Garage side is viewed from the street.

| Asset | Controls and behaviour |
|---|---|
| BP_House | Set Style from 1 to 5, Garage Left, House Width and six material overrides. Styles are projecting garage, flush garage, front gable, bungalow and linked row unit. |
| BP_HouseLot | Inherits the house controls. Set lot width and depth, driveway width, length and lateral offset, walkway and front tree. |
| BP_StreetFiller | Assign a Street Actor with a spline and a Style Preset. Set the start and end distances, half road width, setback, side selection and seed. Lot width must exceed 10.9 m. End 0 leaves 12 m at the far end. Use clear spans and inspect crossings before saving. |
| EUW_ReplaceHouses | Under OC → Editor. Swaps the original detached and bungalow meshes across loaded blocks. It can also change retained older houses. Use a test copy and inspect before saving. |

**OC → Residential** contains the five style Blueprints, five neighbourhood presets, M_HouseSurface, shared meshes, and DA_HeroStreet with local observations and lot records. The city uses baked BP_Block instance groups. Editing a preset or moving the map marker does not regenerate those groups. Edit the affected instances or rebake the district. Detailed garage, porch, roof and dormer combinations are baked mesh variants.

## Checked and outstanding

The loaded map contained **4,546 kit house instances** and 803 retained older homes. The 999 new lots include 32 on Prince Rupert Drive. All 23 house mesh variants in use had Nanite enabled, six material sections and two collision boxes. No new house body overlapped another by more than 20 cm in the footprint test. This check excludes roofs, landscaping, driveway crossings and playability.

- Verify hidden facades, lot boundaries, individual tree and utility positions, and mailbox locations against clearer imagery. Seven address plaques are placed.
- Check driveways and lawn edges on slopes. The lawns use flat meshes. Inspect intersections manually when extending street fill.
- The map uses static instance groups and five district HLOD layer assignments. Confirm proxy coverage and frame times separately after changing density. There is no per-house Tick.
