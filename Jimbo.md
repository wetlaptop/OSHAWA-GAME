# Jimbo at 1432 Taunton Rd E

Open **OshawaCourtice.uproject** in UE 5.8.3 and press Play in **L_OshawaCourtice**. The game starts downtown. Jimbo and the business are fictional.

## Find the yard

From Simcoe and King, travel east on King Street. Turn left on Townline Road and follow it north to Taunton Road East. Turn **right**. The yard is on the **left**, about 260 m east of Townline. Look for the red gates and the pickup. Park clear of the truck and walk to Jimbo.

Jimbo can walk away, visit another neighbourhood or take a drive. The map tracks him separately from the yard and truck.

## Talk and play

Walk within 4.5 metres on foot. Let Jimbo approach or press **E** within two metres. Press **E** to skip typing or dismiss a finished reply. Walking away closes the panel. Wait for an offer to finish typing before choosing a reply.

| Action | Keyboard or mouse | Gamepad |
|---|---|---|
| Talk, interact, enter or exit | E | Top face button |
| Accept | 1 or Accept | Bottom face button |
| Decline | 2 or Decline | Right face button |

Follow the top-centre objective, compass and yellow diamond. Press M for the map. A gold column marks the active destination. Each job ends by talking to Jimbo. Return the pickup before turning in Lake Run. Getting in before he trusts you can prompt a complaint. It never locks the door.

| Job | Destination | Action | Cash |
|---|---|---|---:|
| Mulch Money | Northeast corner of Simcoe and King | Speak to Gary with E for the envelope | $40 |
| Parts Run | Crate just south of the automotive museum | Stand beside the crate and press E | $50 |
| Check the Lot | Highway 2 and Courtice Road gas lot | Enter the marked area | $30 |
| Fancy Delivery | Parkwood gate, east of Simcoe | Press E beside the mailbox | $60 |
| Lake Run | Darlington park lot | Drive the pickup into the marker, then within 15 m of its original parking spot and get out | $100 |

A complete run pays **$280** and grants five affinity points. One local SaveGame slot, OC_Jimbo_01, stores job progress, carried-item state, cash and affinity. A new session starts the character downtown and the truck at home. If the lake objective was already met, drive into the home zone to confirm the return.

## Development shortcuts

With the game viewport focused, press the function key directly or hold Fn on a Mac keyboard that maps function keys to hardware controls. These event shortcuts are disabled in Shipping.

| Key | Event | Effect |
|---|---|---|
| F6 | ForceEncounter | Choose a downtown point outside the forward view. If all four are in view, reverse the test camera. |
| F7 | GoHome | Return Jimbo to the yard. End his scripted trip if it is running. |
| F8 | ResetQuests | Clear this slot's jobs, money and affinity immediately. |
| F9 | StartDrive | Start the route when Jimbo is free at home, the pickup is parked and unoccupied, and no return or Lake Run is pending. |

The automatic encounter roll runs every 90 seconds at 6% when eligible. It checks the 1 km home exclusion, the ten-minute cooldown, camera direction and the 150–700 m distance band. Nine weighted points favour downtown. The four-minute visit can run longer while Jimbo is close or in view. The drive check runs every 180 seconds at 30% between 200 m and 1.5 km from the yard.

## Implementation details

All runtime logic is in Unreal assets. The existing character and vehicle use Enhanced Input and a direct nearest-vehicle call. The starting project did not contain BPI_Interactable. The added component checks the same E and top face buttons for Jimbo and quest objects. The vehicle prompt now reads “Drive vehicle” for both vehicle types. BP_JimboTruck inherits the original car's controls, Chaos chassis and exit rules.

- **BP_Jimbo** is an original articulated low-poly character with a curved cane, cap, plaid shirt, work jeans and boots. Timers drive his gait, uneven weight shift, arm movement and breathing. AIC_Jimbo uses MoveTo. Ten small navigation volumes cover the yard and meeting points. WBP_JimboDialogue handles dialogue and reward messages. WBP_ObjectiveBar handles navigation. The name and barks use camera-facing world text.
- **AC_JimboDialogue** reads 32 lines in 16 pairs from DT_JimboLines, including all supplied seeds. Each pair is one category. Keep each pair together and preserve the order when editing the table. DT_JimboQuests holds the five specific offers. Both use Unreal's GameplayTagTableRow. The quest Tag identifies the action. DevComment holds title, offer, objective, cash, a truck flag and the three cached world coordinates separated by vertical bars. Quest IDs and map tags Q1 through Q5 correspond in order. Reordering rows requires matching Blueprint changes.
- **AC_JimboQuestManager** lives on the persistent encounter manager. The fixed sequence uses a completed count and numeric stage values of 0 for none, 1 for active and 2 for ready. Quest objects and Gary resolve by class and tag. Carried items are flags. Jimbo's state values run from 0 to 5 in the order idle, approaching, talking, walking, in truck and hidden.
- **BP_JimboEncounterManager** moves the existing character. Its SP_JimboRoute follows a 3.87 km round trip. The pickup uses a separate driver proxy, a looping engine sound, 562.5 maximum torque, 0.4 suspension damping and an approximately 110 km/h velocity limit. On a close encounter with a moving player vehicle the scripted trip aborts, physics returns and Jimbo appears at the roadside.
- The original city axes are preserved. In the location descriptions north is positive. In the saved Unreal level use X = 100 × east metres and Y = −100 × north metres. The character waits near X 438439, Y −410208. Ground height varies. The north extension uses solid field meshes and simplified roadside geometry.

## Remaining visual work

The level includes a TODO in Editor Notes. Scripted wheel spin and Niagara exhaust remain unfinished. The fence, ditches, cab wear and damaged hub are simplified geometry and material effects. Jimbo has no voice track. The optional sixth job is omitted.

## Survey build verification

An isolated Play In Editor test completed all five jobs in sequence, read back the saved stages and confirmed $280 and five affinity points. It moved the player between live targets, simulated interactions, used the pickup for the Lake Run return check and called the quest start and turn-in events directly. See [quest results](Survey/QuestPlay.json). Continuous travel, random encounter rolls and dialogue choices were outside this test.
