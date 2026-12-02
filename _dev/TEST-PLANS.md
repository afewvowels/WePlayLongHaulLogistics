# TEST-PLANS.md
Test plans of finished milestones. Each milestone's test file in `factorio-test/tests/WePlayLongHaulLogistics/` is frozen; these tables say what it checks, in the same format as the plans in SPEC.md (which only holds the plans for milestones still to come). For the guide and for comparing models.

## M0

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | The mod loads with its dependency | (none) | Start the game | `script.active_mods` has `WePlayLongHaulLogistics` and `WePlayFlightLib` |
| 2 | The five map settings exist with their defaults | (none) | Read `settings.global` | fancy-flights `true`, banking `true`, traffic-pattern `true`, show-map-drones `false`, max-pads `10` |

## M1

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | The placer | (none) | Read `prototypes.entity` | `wp-long-haul-pad-placer` is a simple-entity-with-owner, 500 HP, mines into the pad item |
| 2 | The four pads | (none) | Read each `wp-long-haul-pad-<dir>` | logistic-container, buffer mode, 80 slots, 500 HP |
| 3 | Items | (none) | Read `prototypes.item` | the pad item places the placer, stack 10; the drone item stacks to 10 |
| 4 | Recipes | (none) | Read `prototypes.recipe` | exact ingredients from "Fixed names", 10 s each, locked at the start |
| 5 | Custom inputs and sounds | (none) | Read prototypes | the two rotate inputs link to `rotate` / `reverse-rotate`; both sound paths are valid |
| 6 | Hidden helpers and signals | (none) | Read prototypes | pad-power is an electric-energy-interface, pad-signals a constant-combinator; the four virtual signals exist |
| 7 | Technologies | (none) | Read `prototypes.technology` | prerequisites and costs as listed; the capacity techs are upgrades; Long haul logistics unlocks both recipes |
| 8 | Graphics | (none) | Read `prototypes.mod_data` | `wp-long-haul` exists (graphics.lua is required) |

## M2

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | A placer becomes the pad for its direction | East and north placers at (-40, 0) and (40, 0), built with `raise_built` | Look 2 ticks later | no placer left; `wp-long-haul-pad-east` / `-north` stand there |
| 2 | Registration | Those two pads plus a pad prototype built directly at (0, 30) | Call `pad()`, `pad_count("player")` | `pad()` knows all three (the east one reports `direction = east`); `pad_count` is 3 |
| 3 | Hidden helpers | The east pad | Look under it | exactly one pad-power and one pad-signals, the combinator not destructible, red and green script wires from the pad to it |
| 4 | Removal | All three pads | Player mines one, one `die()`s, one is destroyed by script | 4 ticks later: `pad()` returns nil for each, no helpers left at any of the spots, `pad_count` is 0 |

## M3

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | Drones dock up to capacity | Pad E with 25 drones in its chest, pad N with 7 (no research) | Wait 65 ticks | E: capacity 20, payload 100000 g, 20 docked, 5 left in the chest. N: 7 docked |
| 2 | Research raises the tier | E as above | Research Cargo capacity 1 | Within 65 ticks: capacity 30, payload 250000 g, all 25 docked, none in the chest |
| 3 | Drone requests are removed | Pad D requests 10 drones in its first section | Wait 330 ticks (the 300-tick sweep) | no drone request left on D |
| 4 | Mining and dying | E (25 docked), N (7 docked) | The player mines E; N `die()`s | the player gets exactly 25 drones; 7 drones lie on the ground around N |

## M4

A step-by-step story; Cargo capacity 1 is researched (30 drones per pad). Pads A (-50, 50), B (50, 50), C (50, 80),
D (20, 80), E (90, -80), then F (-20, 20) and G (-80, 20).

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | `send()` queues a delivery | A: 5 drones, 300 iron, no power. C: full (30 drones) | `send(A, B, iron, 50)` | returns true; A 4 docked, 1 queued; B 1 inbound; A holds 250 |
| 2 | Loaded launches need 1 MJ | A at 999999 J for 90 ticks | Wait | no flight, still queued |
| 3 | Launch and landing | A at 2 MJ | Wait | the drone flies; queue 0; A draws 1 MW; B gets 50 iron and 1 docked drone, inbound 0; A back to 500 kW |
| 4 | Reroute to the nearest pad with room | Second send A to B (30); after takeoff fill A to capacity | Remove B 60+ ticks after takeoff | D (nearest with room) gets the 30 iron and the drone; E nothing; A keeps 220; nothing spilled |
| 5 | Destination gone before takeoff | A unpowered | `send(A, C, 20)`, then remove C | no launch; the drone re-docks and the iron goes back into A |
| 6 | Removing an origin with a queued delivery | F and G: 3 drones, 100 iron each, unpowered; both `send()` 40 to D | Player mines F; then G `die()`s | the player gets 3 drones and 100 iron; D's inbound drops by one each time; 3 drones and at least 40 iron spill around G |
| 7 | The whole story finishes | (all above) | Run to the end | the step list completed (no step ran out of ticks) |

## M5a

Cargo capacity 1 is researched; every scenario has its own item and spot; suppliers are unpowered and hold one docked
drone (except where noted), so each check reads queued jobs, stock and inbound counts right after `dispatch()`.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | A shortfall becomes one job on the nearest supplier, per surface | R1 requests 100 iron. Suppliers sa (near) and sb (far) with 200 each; a pad with 200 on another surface 5 tiles from R1 | `dispatch()` | sa queues 1 job and ships 100; sb and the other-surface pad untouched; R1 1 inbound; once powered, R1 receives exactly 100 |
| 2 | Held stock counts | R2 holds 40, requests 100 | `dispatch()` | the supplier ships 60 |
| 3 | No shortfall, nothing sent | R3 holds 100, requests 100 | `dispatch()` | nothing queued anywhere |
| 4 | Drone requests are ignored | R4 requests 50 stone and 20 drones (same tick); a pad with full slots and 5 spare drone items nearby | `dispatch()` | 50 stone ship; the spare drones stay; R4 1 inbound |
| 5 | Cargo in the air counts | 60 plastic `send()` to R5 and airborne (nothing landed) | R5 requests 100; `dispatch()` | exactly 40 ship |
| 6 | Own network counts, pad stock once | R6 holds 20; its robot network holds 30 in a passive chest | R6 requests 100; `dispatch()` | exactly 50 ship |
| 7 | Same-network pads don't supply | R7 and a 20-steel pad share a roboport; an off-network pad holds 100 | R7 requests 40; `dispatch()` | the same-network pad keeps its stock; the off-network pad ships 20 |
| 8 | A requesting pad whose network has none doesn't supply | Nearer pad s8a requests 50 of the item, holds 150, alone on its network; farther s8b holds 150 | R8 requests 100; `dispatch()` | s8a ships nothing; s8b ships 100 |
| 9 | ...but one whose network tops it up may | Nearer s9a requests 50, holds 100, its network holds 200 more; farther s9b holds 100 | R9 requests 60; `dispatch()` | s9a ships all 60; s9b untouched |
| 10 | A supplier needs a docked drone and stock | Near pad: drone, no stock. Pad with stock, no drone. Far pad with both | R10 requests 100; `dispatch()` | only the far pad ships (all 100) |
| 11 | Stock limit, next supplier, stop when covered; booked cargo counts | Suppliers holding 30, 100, 100 (nearest first) | R11 requests 100; `dispatch()` twice | first ships 30, second 70, third nothing; R11 2 inbound; the second pass ships nothing |
| 12 | Every section counts; running out of suppliers | R12: 50 pipe in section 1, 100 solid fuel in section 2; the fuel supplier holds 30 | `dispatch()` | 50 pipe and all 30 fuel ship; R12 2 inbound |
| 13 | One drone never exceeds its payload | Supplier holds P + 10 uranium-238 (P = one drone's load) | R13 requests P + 1; `dispatch()` | exactly P ships, 1 job |
| 15 | Sections add up with multipliers; inactive ones don't count | R15 holds 10 bricks; requests 30, plus 20 in a section with multiplier 2, plus 500 in an inactive section | `dispatch()` | exactly 60 ship |
| 16 | One supplier, one drone per load | Supplier with 2 docked drones and 2P + 5 iron ore | R16 requests 2P; `dispatch()` | 2 jobs, 5 ore left, R16 2 inbound |

## M5b

Cargo capacity 1 is researched; every scenario has its own item; L = one drone's load of that item; all pads unpowered,
requests set and `dispatch()` called in the same tick.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | Priority setter and default | A fresh pad | Read `pad().priority`; `set_priority(pad, 200)` | 50, then 200 |
| 2 | Higher priority first | Supplier: 2 drones, 3L. h2 (priority 200) requests 2L; l2 (priority 40) requests L | `dispatch()` | both drones go to h2; l2 gets none |
| 3 | Equal priority: one drone per pad per round, until none can get another | Two suppliers, 2 drones and 2L each. Three priority-120 pads request 3L each | `dispatch()` | sorted inbound counts are {1, 1, 2}; both suppliers empty |
| 4 | Two equal pads share two drones | Supplier: 2 drones, 2L. Two priority-120 pads request 3L each | `dispatch()` | each gets 1 drone |
| 5 | The first pad rotates between passes | Supplier: 2 drones, L. Two default-priority pads request 3L each | Pass A, level the loser with one `send()`, then pass B | pass A serves exactly one; pass B serves the other |
| 6 | A pad's requests take turns | Near supplier: 2 drones, 2L of items a and b; far supplier: 1 drone, L of each. R6 requests 3L of both | `dispatch()` | the near supplier sends one load of each; the far one's single load goes to either |
| 7 | A pad's requests rotate between passes | Near supplier: 1 drone, L of each item. R6b requests 3L of both | Pass A; level the shortfalls; stock the far supplier with L of each; pass B | pass B carries the item pass A didn't |
| 8 | 255, then 50, then 0 | One supplier restocked with 1 drone and one load per pass. Pads at priority 255, 50, 0 each request one load | Three passes | 255 first, then 50, then 0; `set_priority` accepts 0 and 255 |

## M5c

Cargo capacity 1 is researched; P = one drone's load of the scenario's item. Every supplier first ships one small
priming delivery and becomes a hub (so M6's rebalancing can't take its drones), then holds exactly the plan's drones and stock.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | Spread is the default and splits over docked drones | A: 4 docked drones, 2P coal | `pad(A).fill`; R1 requests 2P; `dispatch()`; then power A | fill is false; 4 jobs, 0 docked, 0 stock, R1 4 inbound; R1 receives the once-computed split (63, 63, 63, 61 for P = 125) |
| 2 | Fill sends full drones | B: 4 drones, 2P | `set_fill(B, true)`; R2 requests 2P; `dispatch()` | fill is true; 2 jobs, 2 docked, 0 stock, R2 2 inbound |
| 3 | Spread never goes under 10% | C: 10 drones, P; m = floor(P / 10) | R3 requests 3m; `dispatch()` | 3 jobs, 7 docked, P - 3m left |
| 4 | Fill vs spread under one load; set_fill(false) works | D fill, E switched to fill and back to spread; 3 drones and P each | Each requester asks floor(P / 2); `dispatch()` | D: 1 job, 2 docked. E: 3 jobs, 0 docked. Both hold P - floor(P / 2) |
| G | The payload cap and the stock term | G spread: 2 drones, P + floor(P / 2) steel | RG requests 4P; `dispatch()`; power G | 2 jobs, 0 docked, 0 stock; RG receives P and floor(P / 2) |
| 5 | The pass runs by itself every 60 ticks | F fill: 2 drones, P | R5 requests floor(P / 2); no `dispatch()`. When the first job appears (tick T), raise the request by floor(P / 4) | 0 jobs on the request's tick; the first job within 70 ticks; nothing new through T + 55; the second job by T + 60 |

## M6

_The planner's plan, as given to the test-writer; the built `M6.lua` may include changes the test review asked for._

General setup: research Cargo capacity 1 (30 drones per pad). Every pad is a pad prototype built with
`create_entity{..., raise_built = true}` at the positions below, and nothing is ever powered, so deliveries stay
queued on their runways while empty rebalance drones still fly. **Making a hub:** give hub H 10 wood and its drones,
wait until they're docked, then set its requester Q (next to H) to request 10 wood and call `dispatch()` in the same
tick. H queues one delivery, so it has one docked drone fewer, and it's a hub from that tick. Every hub has its own
Q, and each Q's nearest wood is its own hub's, so no other pad gets involved.

**What a hub "received"** = its `inbound_drones` + its docked drones − its docked drones right after it became a
hub. Measure it right after the scenario's `rebalance()` call. It counts drones in the air and drones that have
landed, so it doesn't matter whether an automatic pass ran first.

Run the scenarios in this order; the timings of 5 and 6 depend on it.

| Pad | Position | Pad | Position | Pad | Position |
|---|---|---|---|---|---|
| O1 | (-70, -70) | H1a, Q1a | (-60, -70), (-60, -62) | H1b, Q1b | (-84, -58), (-90, -50) |
| O2 | (0, -70) | H2a, Q2a | (10, -70), (10, -62) | H2b, Q2b | (-12, -58), (-18, -50) |
| O3 | (70, -70) | N3 | (78, -70) | H3, Q3 | (60, -58), (54, -50) |
| H4, Q4 | (-70, 10), (-70, 18) | H4b, Q4b | (-58, 10), (-58, 18) | | |
| O5 | (70, 10) | H5, Q5 | (80, 10), (80, 18) | H5x, Q5x | (70, 10), (70, 18) on a second surface |
| H6, Q6 | (-70, 75), (-70, 83) | H6b, Q6b | (-55, 75), (-55, 83) | | |
| O7 | (60, 75) | H7, Q7 | (70, 75), (70, 83) | | |

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 5 | No hub with room on this surface: nothing moves (runs FIRST, before any other hub exists) | H5: 31 drones, made a hub, then wait until it shows 30 docked again (full). H5x on a second surface: 3 drones, made a hub there by its own Q5x. Only then give O5 6 drones and wait until they're docked. | `rebalance()` | O5: 6 docked, 0 jobs queued. Then remove O5 (`t.remove`) so it can't send drones to later scenarios. |
| 1 | A non-hub keeps 2 and sends the rest to the nearest hub | H1a and H1b: 3 drones each, both made hubs. Then O1: 7 drones, docked. | `rebalance()` | O1: 2 docked. H1a received 5. H1b received 0. |
| 2 | Nearest hub first, as many as fit, then the next | H2a: 26 drones, made a hub (25 docked, so room 5). H2b: 3 drones, made a hub. Then O2: 12 drones, docked. | `rebalance()` | O2: 2 docked. H2a received 5. H2b received 5. |
| 3 | A pad that never supplied is not a hub | N3: no drones, never supplies. H3: 3 drones, made a hub. Then O3: 6 drones, docked. | `rebalance()` | O3: 2 docked. H3 received 4. N3: 0 docked and 0 inbound. |
| 4 | Hubs keep all their drones | H4: 10 drones, made a hub (9 docked). H4b: 3 drones, made a hub. | `rebalance()` | H4: 9 docked, 1 job queued (its delivery). H4b: received 0. |
| 7 | The pass runs by itself every 300 ticks | O7: 5 drones, docked. Then H7: 3 drones, made a hub. Never call `rebalance()`. | Poll every 5 ticks until O7 shows 2 docked (call that tick T1; FAIL if that takes more than 310 ticks after H7 became a hub). Then put 3 drones into O7's chest. | O7 is back to 5 docked by T1 + 60 and still has 5 on every poll until T1 + 290 (one check). O7 is down to 2 docked again by T1 + 320 (a second check). |
| 6 | Hub status ends 5 minutes after the last supply (runs LAST) | First remove every pad from the earlier scenarios (`t.remove`, second surface included) and wait until `flights() == 0`, so no old hub can expire into this one. Then H6: 10 drones, made a hub at tick T (9 docked). H6b: 3 drones, made a hub at T + 1000. | `rebalance()` at T + 17000, and again at T + 18060 | At T + 17000: H6 has 9 docked and 1 job queued (still a hub: it keeps its drones). At T + 18060: H6 has exactly 2 docked (no longer a hub) and H6b received 7. |

About 14 checks. Give `test.ticks` about 21000: scenario 6 waits 18000 ticks on its own.

## M7a

_The planner's plan, as given to the test-writer; the built `M7a.lua` may include changes the test review asked for._

Open a pad with `t.player.opened = pad`, after teleporting the player to a free spot about
4 tiles from it (`find_non_colliding_position("character", ...)`): an entity's GUI closes when its player is out of
reach. Read captions as tables: `frame.drone_label.caption[2]` is the
first argument. No research unless a row says so (2 slots, 20 drones per pad). Wait 2 ticks after opening or closing
before checking.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | Opening builds the panel, docking waiting drones first | Pad P1 at (40, 0), empty. | In one tick: put 13 drones in P1's chest, then open it | `wp_long_haul_panel` exists. `drone_label` caption is `{"wp-long-haul.drones-count", 13, 20}`. Slots 1-2 visible, 3-4 not. Slot 1 number 10, slot 2 number 3. |
| 2 | Traffic, power and role labels | P1 also holds 50 iron; pad P2 at (80, 0). Before opening: `send(P1, P2, "iron-plate", 50)` (P1 unpowered, so the job stays queued). | Open P1 | `traffic_label` is `{"wp-long-haul.traffic", 1, 0}`, `drone_label` shows 12 docked, `power_label` is `power-low`, `role_label` is `{"wp-long-haul.role-outpost", 2}` |
| 3 | It refreshes every 30 ticks while open | P1 still open. | Set P1's power helper to 2 MJ on every poll; put 5 more drones into P1's chest | Within 70 ticks: `drone_label` shows 17, slot 2 number 7, `power_label` is `power-ok` |
| 4 | Slots follow the research tier | P1 still open. | Research Cargo capacity 1 | Within 70 ticks: slot 3 is visible, slot 4 isn't, and `drone_label`'s capacity is 30 |
| 5 | Closing removes the panel | P1 still open. | `t.player.opened = nil` | No `wp_long_haul_panel` |
| 6 | Hub role and network labels | Pad P3 at (-40, 40): 10 wood, 1 drone; requester Q3 at (-40, 50) requests 10 wood; `dispatch()` (P3 is now a hub). Pad P4 at (-40, -40) next to a roboport at (-34, -40). | Open P3, check, close; open P4, check | P3: `role_label` is `{"wp-long-haul.role-hub"}`, `network_label` is `network-out`. P4: `network_label` is `network-in` |
| 7 | Other entities get no panel | A wooden chest at (0, -40). | Open it | No `wp_long_haul_panel` |

About 14 checks.

## M7b

_The planner's plan, as given to the test-writer; the built `M7b.lua` may include changes the test review asked for._

Same opening rules as M7a.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | A new pad's panel shows the defaults | Pad P1 at (40, 0). | Open it | `wp_priority.text == "50"`; `wp_fill_switch.switch_state == "left"`; `wp_read_stats.state == true`; `wp_stats` holds exactly 4 choose-elem-buttons, all enabled, whose `elem_value.name`s are the four default signals in order and whose `tags.wp_stat` are available, at_pad, inbound, network |
| 2 | The controls show the pad's current settings | Pad P2 at (-40, 0): `set_priority(P2, 200)`, `set_fill(P2, true)`. | Open it | `wp_priority.text == "200"`; `wp_fill_switch.switch_state == "right"` |
| 3 | Reopening shows changes made while closed | P2. | Close it, `set_priority(P2, 7)`, `set_fill(P2, false)`, open it again | `wp_priority.text == "7"`; switch is `"left"` |
| 4 | The textfield only takes whole, positive numbers | P2 open. | Read the element | `numeric == true`, `allow_decimal == false`, `allow_negative == false` |

About 8 checks. DESKTOP CHECKs for issue #12: typing 300 sets 255; the switch changes the mode; unticking the
checkbox disables the four pickers; picking a signal changes it; clicking a full slot gives 10 drones.
