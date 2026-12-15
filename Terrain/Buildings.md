# Buildings and storefronts

The original five residential styles now share their palette with a prewar house and four commercial or public building families. The meshes use actual window panes, sills, frames and returns, plus simple collision boxes. They have no interiors. Existing openings and repeated facade bays are baked as instanced modules, so entering a new district does not run a building generator.

## Editing the kit

In **Content → OC → Blueprints**, drag a template onto a lot. Local negative Y faces the street. Set **ModuleType** from the table below. **RepeatCount** repeats the module along local X up to 32 times. **FrontageScale**, **DepthScale** and **HeightScale** multiply the selected module’s dimensions. For example, an 8 m frontage on a 7 m downtown bay uses a frontage scale of 1.143. **WallFinish** changes the main masonry or panel material. The H6 template and the individual meshes are in **OC → Residential**.

| Template | ModuleType | Base width × depth in metres |
|---|---|---|
| H6_Prewar | 0 gable, 1 hip | 7.53 × 9.42 |
| BP_B1_DowntownBlock | 0–2 three storeys, 3–5 two storeys, 6–8 four storeys. Each group includes brick, awning and contemporary variants. | 7 × 15 |
| BP_B1_DowntownBlock | 9 midrise, 10 Canadian Automotive Museum | 25 × 25, 45 × 60 |
| BP_B2_PlazaStrip | 0 shops, 1 anchor, 2 industrial | 20 × 15, 60 × 40, 60 × 40 |
| BP_B3_PadBuilding | 0 restaurant, 1 bank, 2 fuel canopy, 3 service bays, 4 kiosk | 20 × 15 except canopy 34 × 18 and kiosk 12 × 7 |
| BP_B4_LowRise | 0 apartments, 1 Parkwood | 25 × 25, 79 × 28 |
| BP_BuildingLot | 0 marked parking pad with curb islands, lighting and enclosure | 30 × 16 |

Repeated windows are built into the mesh modules. Awning, balcony and roof variants use separate mesh choices. The project keeps H1–H5 detail settings and uses prebuilt H6 porch and roof variants. Individual toggles for every window and roof detail remain unfinished.

## Landmark access

- On Simcoe south of King, the automotive museum reuses the display cars and sign. The crate is beside the building on its south side.
- At Parkwood, the drive reaches a columned portico. The handoff remains at the gate.
- The downtown corner beside Gary and Jimbo stays clear for the encounter. The arena keeps its curved roof. The civic building uses the low-rise kit.
- Highway 2 has large anchors near Townline, a shop row and food pads near Courtice Road, and a separate gas canopy with a kiosk at the third job.
- At 46 Prince Rupert the earlier authoring pass established the plaque and front-drive alignment. Street View obscured the exterior, so its garage, siding and house form are estimates.

## Data and limits

**BuildingAudit.json** counts the new kit families and the retained arena. Each repeated commercial bay counts as one module. **Buildings.json** stores the same modules’ planned bounds in metres, with positive Y south. These are game footprints for rendering and map making. They are estimates built from the existing project, surveyed road alignments and deterministic infill. They do not constitute a parcel survey or a verified register of real-world buildings.

The additional neighbourhood presets cover Downtown, Highway 2, Industrial/401, Rural Taunton and Old Oshawa. Weight slots are H1–H6 then B1–B4. Street furniture, store names and finishes are representative. Exact facade colours, boundary lines, setback distributions, rear access, lot layouts, and density transitions still need comparison with local imagery and independent building data.
