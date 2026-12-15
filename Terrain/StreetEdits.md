# Edit a road span

The [point export](StreetPoints.csv) contains two rows per editable road span. Point 0 is the start and point 1 is the end. The coordinates are projected back from game geometry. A blank OSM_ID means the project has no matched OpenStreetMap way for that row. Keep both rows when working in a GIS. The two hero-zone streets have been excluded.

[StreetEdits.csv](StreetEdits.csv) is the Unreal import table. It uses the project's existing GameplayTagTableRow format. Each line represents **one span**. Keep the Name and Tag columns intact. The DevComment field holds these values separated by vertical bars, in order.

| Value | Meaning |
|---|---|
| 1 | Use 0 to skip a row, 1 to revise an existing span, or 2 to create a new span from a loaded template. |
| 2 | Loaded actor path, including PersistentLevel. |
| 3–4 | Street name and class. The class must match the actor tag. In update mode the name must also match. |
| 5–7 | Start latitude, longitude and deck Z in project metres. |
| 8–10 | End latitude, longitude and deck Z in project metres. |
| 11 | Road width in metres. |
| 12 | Optional source way ID. Keep Unassigned for unmatched geometry. |

1. In a copy of the CSV, change both endpoints of the intended span and update shared endpoints on adjacent spans. Set the leading flag to 1 only for edited records. Keep every field populated.
2. In Unreal, import the edited CSV over **Content → OC → Data → DT_StreetEdits** using the same row struct. Inspect the imported rows. The point export is a worksheet and has a different schema.
3. Open **L_OshawaCourtice**. Load the affected World Partition cells. Right-click **Content → OC → Editor → EUW_SplineFromCSV** and run the editor utility. Check the reported span count. The utility updates the actor transform, the two-point linear spline, the spline mesh, its tangents and its width. Changes are grouped for Undo.
4. Check the road seams, terrain, foundations, sidewalks, signs and collision slabs separately. Refresh the deck checkpoint before using the road-restoration widget, which would otherwise restore the prior alignment. Rebuild the map and HLODs after confirming the changes.

To add a missing street, duplicate a record for a similar loaded road. Give the row a unique Name and Tag, set mode 2, keep the donor path and class, and supply the new name, location, grade, width and source ID. The editor duplicates the reference actor and updates the name tag and label. With all relevant cells loaded, a duplicate check suppresses repeated imports sharing a source ID and the same endpoints. Switch the row back to 0 after import. Review the added segments before saving. It skips missing actors and protected hero spans. For new spans, add the separate collision slabs and streetscape furniture before testing. The tool does not infer junctions, shape terrain or move separate collision slabs. Keep the original game and the survey table together so actor paths remain valid.
