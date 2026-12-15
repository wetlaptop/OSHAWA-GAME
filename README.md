# Oshawa & Courtice

## Play the terrain build

Extract the complete folder. Open **Play-Mac-Full.command** for 1920 × 1080 with 100% internal rendering. On Windows use **Play-Windows.cmd**. Both require Unreal Engine 5.8. The project was tested with 5.8.3 on Mac. It includes the editable game project and launchers. A standalone application is outside this archive.

The starting point is Simcoe and King. Press **H** to open Cheats, select **Spawn supercar**, then walk to the car and press **E**. Press **M** to find Prince Rupert Drive.

Keep **Content**, including its external actor and object folders, beside **OshawaCourtice.uproject**. Open the project in the editor to change the map **L_OshawaCourtice**. **Play-Mac.command** retains the lighter rendering preset. Use one launcher at a time.

## Explore the map

[Full atlas](Atlas.png) · [Ground coverage](Terrain/Coverage.html) · [Downtown](Terrain/MapDowntown.png) · [Prince Rupert](Terrain/MapHero.png) · [Lake Run route](Terrain/Q5Route.md)

The level is a low-poly interpretation. Streets match the existing controls. Infill buildings, streets outside the controls, vegetation and many facades are design estimates. The NRCan 1 m elevation tile covers 44.17% of the Landscape. Terrain outside that coverage uses the project's grades. Use an up-to-date real map for navigation outside the game.

## In-game views

[Prince Rupert](Views/PrinceRupert.jpg) · [Number 46](Views/Number46.jpg) · [Trulls junction](Views/Intersection.jpg) · [King](Views/King.jpg) · [Parkwood](Views/Parkwood.jpg) · [Museum](Views/Museum.jpg) · [Interchange](Views/Interchange.jpg) · [Toronto skyline, long lens](Views/Skyline.jpg) · [Map shortcut](MapShortcut.png)

## Find 46 Prince Rupert Drive

1. Press **M** or **Tab** and select **Find Prince Rupert Dr**. The grey star marks its junction with Trulls Road. Close the map with the same key.
2. Press **H**, click **Spawn supercar**, walk up to the car and press **E**. The original parked cars are also available.
3. Head east on King. Continue on Highway 2 through Townline. Turn left onto Trulls, drive north about 2.9 km past Nash and Pebblestone, then turn left onto Prince Rupert.
4. Look to the right for the first long driveway and the house with two front gables and the number **46** beside the door. Google Street View blurred the property. The location follows its mapped address. The silhouette, garage side and finishes are estimates.


## Cheats

Press **H** while walking or driving to pause and open Cheats. Click Spawn supercar to place a car about six metres ahead. Walk up to it and press E. Slow motion sets 35% speed. Normal speed restores 100%. Show / hide FPS toggles the frame counter. Press H again or click Close to resume. Close the map or dialogue first. [Cheats menu](Cheats.png)

## Controls

| Action | Keyboard and mouse | Standard gamepad |
|---|---|---|
| Walk and look | WASD and mouse | Left and right sticks |
| Jump | Space | Bottom face button |
| Enter or exit | E | Top face button, Y or Triangle |
| Accelerate | W | Right trigger |
| Brake or reverse | S | Left trigger |
| Steer | A and D | Left stick |
| Handbrake | Space | Left shoulder |
| Change camera | C | Left menu button |
| Map | M or Tab | D-pad up |
| Pan and zoom | Drag and wheel | Left stick and triggers |
| Centre on objective | F | Left face button |
| Right the car | R or Backspace | Right menu button |
| Lights | L | — |

Stop before getting out. Above 300 cm/s, or 10.8 km/h, exit is disabled. The character checks the driver's side first, the passenger side second, then the roof. Going below the lake recovery threshold returns the controlled pawn to the downtown intersection.



## Game and editor references

- [Map controls](Navigation.md) and [Jimbo's five jobs](Jimbo.md). The original quest IDs and save slot **OC_Jimbo_01** remain unchanged. This archive excludes player data.
- [Terrain notes and outstanding work](Terrain/FieldNotes.md), [editor utilities](Terrain/MapAndSurface.md), [building kit](Terrain/Buildings.md), [planting and skyline](Terrain/Parks.md) and [source credits](Content/OC/CREDITS.txt).
- [Wheel contacts](Terrain/DriveAudit.md), [road clearance](Terrain/RoadClipAudit.md), [frame timing and memory](Terrain/TerrainPerformance.md) and [gameplay checks](Terrain/Gameplay.md).
- [Previous project reference](Survey/Editing.md). The Survey folder documents the earlier build. Use Terrain for the current measurements and limitations.
