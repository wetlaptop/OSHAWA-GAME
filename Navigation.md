# Oshawa & Courtice | Navigation and characters

Open OshawaCourtice.uproject in Unreal Engine 5.8.3. Press Play in L_OshawaCourtice. The project starts downtown. The separate L_DriveTest level is for vehicle checks.

## Map controls

| Action | Keyboard and mouse | Controller |
|---|---|---|
| Open or close the atlas | M or Tab | D-pad up |
| Close | Esc in game mode | D-pad up |
| Pan | Hold the left mouse button and drag | Left stick |
| Zoom in or out | Wheel at the cursor | Right or left trigger |
| Centre on the destination | F or Centre on objective | Left face button |
| Centre on the player | R | — |
| Switch driving camera | C | Left menu button |
| Enter or exit a stopped vehicle | E | Top face button |

In the editor, Esc can end Play In Editor. Use M or Tab to close the map there. The atlas freezes the simulation and keeps map input active. Hover an icon for its name. On foot or in a vehicle, the white arrow shows the controlled pawn's heading. North stays at the top. A yellow edge arrow points toward an off-map objective. The screen pointer disappears inside eight metres.

Choose **Find Prince Rupert Dr** to focus the map on the grey star at the Trulls junction. This moves the map view only. Press R to return to your own location.

[Full map](Atlas.png) · [Street view in the game](Views/Intersection.jpg) · [Quests and route](Jimbo.md)

## Where to edit

The 4096² map, icons, material instances and DA_MapInfo are in /Game/OC/Navigation. BPFL_Map reads the bounds from DA_MapInfo. World X increases east and the original level uses **negative Y for north**. Simcoe and King are at world zero, approximately pixel (802, 2163) on this bake. The inverse conversion returns the planar position at Z = 0.

The Blueprint classes and widgets are in /Game/OC/Blueprints. AC_MapMarker registers with BP_OCGameState. The two widgets each reserve 32 icon images. The current level registered 26 markers. BP_ObjectiveMarker listens for OnObjectiveChanged and shares the destination with the HUD. Refresh intervals are 50 ms for the local view, 100 ms for tracking and 200 ms for distance. The icon pulse uses a half-second timer. The atlas redraws when its controls change. No scene capture runs in play.

The original DT_JimboQuests uses GameplayTagTableRow. The eight fields in DevComment are title, offer, goal, cash, truck requirement, world X, world Y and world Z, separated by vertical bars. Update the last three values if you move a target. They supply a fallback while a live target is unavailable. All five placed quest targets are persistent in this level.

## Refresh the roads

1. Open L_OshawaCourtice. In World Partition, load the full map and wait for streaming to finish.
2. Confirm all 1,015 BP_Road actors are loaded. Let both editor textures finish compiling. Run /Game/OC/Editor/EUW_BakeMap. Local roads use 2 px strokes and collectors use 4 px.
3. Check both the ground colour and the road labels in T_MapBase before saving. If either layer is missing, revert the texture and check T_GroundPlate and T_RoadType. The included Atlas.png is a backup of this survey.
4. Leave RT_MapBake at 4096² and target gamma 1. After a shoreline, bounds, footprint or road name change, refresh the plates separately.

## Character assets

The player and four town meshes share the existing mannequin skeleton. SK_Player uses the original animation Blueprint directly. BP_SimpleNPC uses VisualMesh with MM_Idle, update-rate optimisation and visible-only pose updates. Gary uses variant C. The variants share the skeleton and accept the clothing material instances in /Game/OC/Characters.

The starting project animates Jimbo's separate torso, legs, arms and cane with Blueprint timers. It has no ABP_Jimbo or Manny cane socket. These meshes retain the existing pivots, limp and breathing. The cap is part of the torso. The pickup swaps in a separate seated mesh during a scripted drive. The head and hands use adapted MakeHuman geometry. The clothes, hair and fabric detail are original. See [credits](Content/OC/Characters/CREDITS.txt).

| Mesh | LOD 0 | LOD 1 | LOD 2 |
|---|---:|---:|---:|
| Player | 16,334 | 8,165 | 4,082 |
| Jimbo, combined body parts excluding the original cane | 12,509 | 6,254 | 3,127 |
| Seated Jimbo | 10,516 | 5,257 | 2,629 |
| Town A | 8,842 | 4,420 | 2,210 |
| Town B | 8,794 | 4,396 | 2,198 |
| Town C | 8,654 | 4,326 | 2,163 |
| Town D | 8,794 | 4,396 | 2,197 |

## Remaining work

- TODO — The characters are stylised at close range. One Default Lit material combines vertex colours with a small woven normal map and wear masks. Eyes, hair and skin share that material. The static parts use solid hair geometry, and the cane grip has a fixed pose. The skeletal meshes disable shadows on LOD 2. Jimbo's separate static components retain their existing shadow behaviour.
- TODO — Marker categories use integer IDs and fixed widget slots. The full map uses a clipped 900-unit view onto the 4096 texture, with cursor-centred UV zoom and constant-size icons. Input uses Game and UI during pause so Enhanced Input stays active. The optional waypoint is omitted.
- TODO — Verify a physical gamepad, packaged builds and streaming with a deliberately unloaded quest target. The current verification ran in the Mac editor.
