# Restore road decks

Open **L_OshawaCourtice** and load the World Partition cells containing the streets you want to restore. In **Content → OC → Editor**, right-click **EUW_ConformRoads** and choose **Run Editor Utility Widget**. It starts immediately. The utility reports the number of spans updated. Check that count against the available spans and inspect the changed streets before saving. Use **Undo** to revert the transaction.

The utility reads **DA_DeckCheckpoint**. It stores one entry per street span, including the original actor path, street name, world origin, local endpoints, endpoint tangents and width. A metre in the survey corresponds to 100 Unreal units. The current survey uses straight spans, so each tangent equals the full three-dimensional chord. The widget restores the actor transform, recreates the two linear points on the centreline, then restores both scales, endpoints and tangents of the visible spline mesh. It skips unloaded or missing actors.

Running the widget replaces manual changes to those road spans. It does not alter street tags, vehicle settings or saves. It does not resample changed terrain, move independent collision slabs or update bridges. If the ground or bridge geometry changes, revise the deck survey and check the collision surfaces before using this checkpoint again.
