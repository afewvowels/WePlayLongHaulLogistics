# SPEC: WePlay: Long Haul Logistics Drones (v2 rebuild)

## What the mod does
A logistics network with no coverage map. Players build **launch pads** (5x5 buffer chests with a runway) at their main
base and at outposts, and stock them with **cargo drones** (biplanes). When a pad requests items that its own robot
network can't supply, a drone flies them in from another pad that has them, at any distance on the same surface.
Empty drones fly home to the hubs. Research raises drone payload and drones per pad. Flying itself is done by
the **WePlay Flight Library** (a dependency). This mod only decides who flies where, with what.

This is a rebuild of v1 (`main` branch, version 1.1.x). Behaviour and names must match v1, as described below.

## Team files (in `_dev/`, next to this file)
Same as every mod: STATUS.md (yours), REVIEW.md (reviewers), DECISIONS.md (the user), TESTRESULTS.md (ftest).
Read `/home/user/projects/WORKFLOW.md` first.

## Rules (read before every milestone)
1. Work on one milestone at a time, in order. Each one is a GitHub issue; its number is in the milestone heading.
2. Use only the APIs in "Approved APIs", plus anything you've confirmed with `api.py`. NOT FOUND means it doesn't exist.
3. **Starter files are given and must not be rewritten:** `graphics/`, `sound/`, `thumbnail.png`,
   `prototypes/pad-sprite.lua`, `prototypes/drone-*-sprite.lua`, `prototypes/graphics.lua`. Use them; don't edit them.
4. Locale text is the reviewer's (D4). Add any locale key your code needs with a short placeholder value.
5. All names in "Fixed names" are exact. Tests look them up by name.
6. Test with `--milestone` set to your milestone. Fix ONE thing per failed run. After 5 failed runs, stop and explain.
7. Follow "File layout" below. Only `control.lua` calls `script.on_event` / `on_nth_tick` / `on_init`: one registration
   per event id in the whole mod (a second registration silently replaces the first). When two modules care about
   the same event, `control.lua`'s one handler calls both.

Test command (milestone N):
```
python3 /home/user/projects/factorio-test/ftest.py /home/user/projects/mods/WePlayLongHaulLogistics \
  --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone MN
```

## File layout
One module per milestone, so each GitHub issue touches one main file. Modules are plain tables of functions
(`local pads = {} ... return pads`), keep their state only in `storage`, and never register events themselves.
```
WePlayLongHaulLogistics/
  info.json, settings.lua, data.lua      M0 / M1   (data.lua may require prototypes/*.lua)
  control.lua                            every milestone: requires the modules, registers ALL events, on_init/on_configuration_changed
  scripts/
    constants.lua    names and numbers from this SPEC (prototype names, tiers, intervals, power, colors)
    remote.lua       the `wp-long-haul` remote interface (grows each milestone)
    pads.lua         M2  building, removing, rotating, the pad registry, hidden helpers
    docking.lua      M3  drone slots, research tiers, payload, stripping drone requests
    flights.lua      M4  launch queue, power gating, Flight Library calls, arrival, rerouting
    dispatcher.lua   M5a-c requests, suppliers, priorities, round-robin loading
    rebalancing.lua  M6  hubs, reserves, sending idle drones home
    gui.lua          M7  the pad panel
    circuits.lua     M8  statistics signals, circuit-set requests
    blueprints.lua   M9  blueprint tags, settings paste, setting changes
  prototypes/        starter files + any data-stage files you add
```
`require` paths: `require("scripts.pads")`. Modules may require each other (e.g. dispatcher needs flights to queue jobs),
but avoid loops: constants <- pads <- docking <- flights <- dispatcher/rebalancing <- gui/circuits/blueprints.

## The Flight Library (dependency `WePlayFlightLib >= 0.1.9`)
Source to read: `/home/user/projects/factorio-api/libs/WePlayFlightLib/flight.lua` and its `README.md`.
Use it with `local Flight = require("__WePlayFlightLib__/flight")`. You need only:
`Flight.new(opts)`, `Flight.fly_to_pad(f, to_pos, to_dir_vector, opts)`, `Flight.dir_vector(direction)`,
`Flight.step(f)` (returns `"landed"` when the drone has landed), `Flight.destroy(f)`, `Flight.ground(f)`,
`Flight.air(f)`, `Flight.set_map_visible(f, bool)`, `Flight.play_sounds(flights, sound, range, max)`.
A flight is a plain table: keep it in `storage` and add your own fields to it. Don't edit the library.

## Fixed names

### Prototypes (data stage)
| Name | Type | Notes |
|---|---|---|
| `wp-long-haul-pad-placer` | simple-entity-with-owner | What players/robots/blueprints build. Rotatable, `picture = gfx.pad_picture_4way()`, mines/places as item `wp-long-haul-pad`, 500 HP, pad collision/selection boxes, flags `placeable-player`, `player-creation`, `not-upgradable`, `hidden_in_factoriopedia = true`, `localised_name = {"entity-name.wp-long-haul-pad"}` |
| `wp-long-haul-pad-north` / `-east` / `-south` / `-west` | logistic-container | `logistic_mode = "buffer"`, `inventory_size = 80`, `render_not_in_network_icon = false`, `picture = gfx.pad_picture(0..3)`, 500 HP, `corpse = "big-remnants"`, mines into `wp-long-haul-pad`, `circuit_wire_max_distance = 9`, `circuit_connector = gfx.circuit_connector()`, only north shown in factoriopedia |
| `wp-long-haul-pad` | item | `place_result = "wp-long-haul-pad-placer"`, stack 10, subgroup `logistic-network` |
| `wp-long-haul-drone` | item | stack 10, subgroup `logistic-network`, icon `gfx.DRONE_ICON` |
| `wp-long-haul-pad`, `wp-long-haul-drone` | recipe | disabled until research. Pad: 1 accumulator, 10 electric-engine-unit, 20 steel-plate, 10 advanced-circuit, 20 concrete, 10 s. Drone: 1 flying-robot-frame, 2 electric-engine-unit, 5 steel-plate, 5 advanced-circuit, 10 s |
| `wp-long-haul-rotate`, `wp-long-haul-reverse-rotate` | custom-input | `key_sequence = ""`, `linked_game_control = "rotate"` / `"reverse-rotate"` |
| `wp-long-haul-drone-launch`, `wp-long-haul-drone-flying` | sound | `sound/<name>.ogg`; volume 0.7 / 0.35, audible_distance_modifier 0.8 / 0.6 |
| `wp-long-haul-pad-power` | electric-energy-interface | hidden helper. secondary-input, buffer 2MJ, input limit 2MW, output 0W, usage 500kW, pad collision box with empty collision mask, hidden flags (see below) |
| `wp-long-haul-pad-signals` | constant-combinator | hidden helper: deep copy of the vanilla constant combinator, renamed, not minable/selectable, empty sprites, `draw_circuit_wires = false`, empty collision mask |
| `wp-long-haul-signals` | item-subgroup | group `signals` |
| `wp-long-haul-drones-available`, `-drones-total`, `-drones-inbound`, `wp-long-haul-network-drones` | virtual-signal | icon: the drone icon tinted green / white / amber / blue |
| `wp-long-haul-logistics` | technology | prereqs robotics, electric-energy-accumulators, concrete. Unlocks both recipes. 150 x (red, green, blue), 30 s |
| `wp-long-haul-cargo-capacity-1` | technology | prereq wp-long-haul-logistics. `upgrade = true`. 300 x (red, green, blue), 30 s. Effects: two `nothing` effects describing 250 kg / 30 drones |
| `wp-long-haul-cargo-capacity-2` | technology | prereqs capacity-1 and production-science-pack. `upgrade = true`. 500 x (red, green, blue, purple), 45 s. 500 kg / 40 drones |
| (from graphics.lua) `wp-long-haul-drone-loaded`, `-unloaded` (+ `-shadow`, bank frames), mod-data `wp-long-haul` | animation / mod-data | made by `require("prototypes.graphics")`; just require it |

Hidden helper flags: `not-on-map, not-blueprintable, not-deconstructable, not-selectable-in-game, not-flammable, not-repairable, not-upgradable`.

### Map settings (runtime-global)
| Name | Type | Default | Order |
|---|---|---|---|
| `wp-long-haul-fancy-flights` | bool | true | a |
| `wp-long-haul-banking` | bool | true | a2 |
| `wp-long-haul-traffic-pattern` | bool | true | a3 |
| `wp-long-haul-show-map-drones` | bool | false | b |
| `wp-long-haul-max-pads` | int | 10, minimum 0 (0 = no limit) | c |

### Numbers
| What | Value |
|---|---|
| Drones per drone slot | 10 |
| Research tiers (none / capacity-1 / capacity-2) | slots 2 / 3 / 4 (so 20 / 30 / 40 drones), payload 100 / 250 / 500 kg |
| Items per drone | `floor(payload_grams / item.weight)`, at least 1; if an item has no weight, its stack size |
| Reserve drones kept by non-hub pads | 2 |
| A pad counts as a hub for | 5 minutes after it last supplied another pad |
| Dispatch / rebalance / bookkeeping intervals | every 60 / 300 / 30 ticks |
| Launches per pad | one per 60 ticks |
| Power | 500 kW idle, 1 MW for the 60 ticks of a launch; a loaded launch needs ≥ 1 MJ in the buffer; empty drones may launch unpowered |
| Default pad priority | 50 (range 0-255, higher served first) |

### Remote interface `wp-long-haul` (for tests; D1)
| Function | Milestone | Returns |
|---|---|---|
| `pad(unit_number)` | M2 | `nil` if not a registered pad, else a table: `{ id, direction, drones, capacity, payload, queue, inbound_drones, priority, fill }` (queue = number of jobs waiting on the runway; capacity/payload from M3, before that `0`) |
| `pad_count(force_name)` | M2 | registered pads of that force |
| `send(from_unit, to_unit, item_name, count)` | M4 | queues one delivery (takes the cargo out of the origin's inventory and one docked drone). `true`, or `false` if it can't |
| `flights()` | M4 | drones in the air |
| `dispatch()`, `rebalance()` | M5a / M6 | run one dispatch / rebalance pass right now |
| `set_priority(unit_number, p)`, `set_fill(unit_number, bool)` | M5b / M5c | change a pad's settings, like the GUI does |

## Approved APIs (Factorio 2.1.25; check anything else with api.py)
`script.on_init/on_configuration_changed/on_event/on_nth_tick/register_on_object_destroyed`,
`LuaSurface.create_entity / find_entities_filtered / spill_item_stack / play_sound`,
`LuaEntity.destroy / get_inventory / get_requester_point / get_wire_connector / get_or_create_control_behavior / logistic_network / unit_number / direction / quality / last_user / force / health`,
`LuaInventory.insert / remove / get_item_count / transfer_stack`, `game.create_inventory`,
`LuaLogisticPoint.sections / filters`, `LuaLogisticSection.filters / clear_slot / is_manual / group`,
`LuaWireConnector.connect_to / is_connected_to / connections`, `defines.wire_origin.script / player`,
`LuaForce.technologies`, `prototypes.item[name].weight`, `prototypes.mod_data["wp-long-haul"]`,
`rendering.draw_text / draw_sprite`, `player.gui.relative`, `defines.relative_gui_type.container_gui`,
events `on_built_entity, on_robot_built_entity, on_space_platform_built_entity, script_raised_built, script_raised_revive,
on_player_mined_entity, on_robot_mined_entity, on_space_platform_mined_entity, on_entity_died, on_object_destroyed,
on_research_finished, on_research_reversed, on_force_reset, on_technology_effects_reset, on_runtime_mod_setting_changed,
on_gui_opened, on_gui_closed, on_gui_click, on_gui_text_changed, on_gui_switch_state_changed, on_gui_checked_state_changed,
on_gui_elem_changed, on_entity_settings_pasted, on_player_setup_blueprint`, custom-input events by name.

## Storage (suggested; tests only use the remote interface)
```
storage.pads[id]      = { id, entity, direction, drones, fill, priority, queue = {jobs}, inbound = {["name/quality"]=n},
                          inbound_drones, last_supply_tick, power, signals, next_launch_tick, read_stats, stat_signals }
storage.by_unit[unit_number] = id     -- pad ids survive rotation; unit numbers don't
storage.flights[flight_id]   = flight table (Flight Library fields + dest_id, cargo, kind)
storage.launching[pad_id]    = true   -- pads with jobs waiting
storage.open[player_index]   = pad id -- whose panel is open
storage.next_id, storage.next_flight_id, storage.force_tier[force_index]
```

## Milestones

### M0: skeleton that loads (issue #1 · `info.json, settings.lua, control.lua`)
`info.json` (name `WePlayLongHaulLogistics`, title `WePlay: Long Haul Logistics Drones`, version `2.0.0`,
factorio_version `2.1`, dependencies `base >= 2.1` and `WePlayFlightLib >= 0.1.9`, author `afewvowels`),
`settings.lua` with the five map settings, empty `data.lua` and `control.lua` (`on_init` creating the storage tables).
Done when the mod loads: `RESULT: M0 PASSED`.

### M1: prototypes (issue #2 · `data.lua, prototypes/`)
Everything in "Prototypes" in `data.lua` (split into `prototypes/*.lua` files if you like), using `prototypes/graphics.lua`.
Done when every prototype exists with the listed values.

### M2: building, removing, rotating (issue #3 · `scripts/pads.lua`)
- Building the placer (any of the five build events) replaces it at once with the pad prototype for its direction
  (same position, force, quality, last user), then registers the pad: storage entry, the two hidden helpers
  (power interface and signal combinator at the pad's position, not destructible), and script wires (red and green)
  from the pad to the signal combinator. Building a pad prototype directly (editor, script) registers it too.
- Max pads setting: building past the limit (player, robot, or platform builds only) removes the placer and gives the
  item back (into the player, or spilled on the ground marked for deconstruction) with a flying text.
- Mining a pad puts its docked drones, and drones/cargo waiting on its runway, into the mining buffer.
  A pad that dies spills them on the ground instead.
- When a pad is gone (`on_object_destroyed`), remove its storage and destroy its helpers.
- Rotating: the two custom inputs rotate the pad under the player's cursor (only if the cursor is empty and it's the
  player's force). Swap the entity for the next direction's prototype, keeping the inventory, requests
  (logistic sections), health, player-made wires and circuit settings, and the same pad id.
- Remote: `pad()`, `pad_count()`.

### M3: drone slots and research tiers (issue #4 · `scripts/docking.lua`)
- Drones put into a pad's inventory (by hand or inserter) dock into its drone slots, up to capacity (every 30 ticks).
  Extra drones stay in the inventory.
- Capacity and payload come from the force's research tier, cached per force and reset on any research event.
- Drone requests in a pad's manual logistic sections are removed, with a flying text (bots must never deliver drones).
- Remote `pad()` reports `capacity` and `payload` (grams).

### M4: flights (issue #5 · `scripts/flights.lua`)
- A job `{dest_id, cargo, kind}` queues on the origin's runway; one launch per pad per 60 ticks.
- Loaded launches wait for power (≥ 1 MJ); empty ones don't. A launch raises the pad's power use to 1 MW for 60 ticks.
- Launching creates a flight with the Flight Library (`fly_to_pad` from origin to destination, using the settings:
  fancy flights, banking, traffic pattern turns "R"), plays the launch sound, counts the drone inbound at the destination.
- `Flight.step` every tick. On landing: put the cargo in the destination's inventory (spill what doesn't fit),
  then dock the drone, or if the destination's slots are full send it empty to the nearest pad with room,
  or park it in the inventory, or spill it.
- Destination removed mid-flight: reroute to the nearest pad with room (count it inbound there); none anywhere: spill
  cargo and drone where it is. Destination removed before takeoff: unload and re-dock.
- Flying sound loops; drones far (160+ tiles) from every player aren't redrawn; map dots follow the setting.
- Remote: `send()`, `flights()`.

### Dispatcher: M5a, M5b, M5c (issue #6)
The dispatcher sends drones from pads that have items to pads that request them. It's built in three parts:
M5a decides who needs what and who supplies it, M5b decides who goes first, M5c decides how much each drone
carries and runs the pass by itself. All three live in `scripts/dispatcher.lua`.

### M5a: shortfalls and suppliers (issue #13 · part of #6 · `scripts/dispatcher.lua`)
One dispatch pass, run by remote `dispatch()` (it starts running by itself in M5c). Per surface:
- **Shortfall** of each request in a pad's logistic sections (ignoring drone requests):
  requested − held in the pad − cargo of that item already flying to it − what the pad's own robot network holds
  outside the pad. Zero or less: nothing to send.
- **Supplier**: the nearest other pad that has a docked drone and the item in stock, and isn't on the same robot
  network as the requester (pads with no network always qualify). A pad that itself requests the item only supplies
  it if its own robot network holds more of that item outside the pad (so two outposts don't ping-pong stock).
- **Sending**: one job per drone, queued on the supplier's runway like `send()` does (cargo taken out of the
  supplier, the drone taken from its slots, the drone and the cargo counted inbound at the requester). Keep sending
  until the shortfall is covered or no supplier is left. In M5a each drone carries
  min(items per drone, shortfall left, the supplier's stock); M5c adds the load modes.
- Sending marks the supplier as a hub: `last_supply_tick = game.tick` (M6 uses it).
- Remote: `dispatch()`.
- Tests for M5a: give suppliers one docked drone and keep shortfalls to one drone's load, so M5c's load modes
  don't change the results.

### M5b: priorities and taking turns (issue #14 · part of #6 · `scripts/dispatcher.lua`)
When there aren't enough drones for every shortfall:
- Pads with a higher priority (0-255, default 50) are served first, all of them before any lower-priority pad.
- Within one priority, pads take turns, one drone per pad per round, until no pad can get another drone. Within a
  pad, its requests take turns the same way. The pad and request that go first rotate from one pass to the next.
- Remote: `set_priority(unit_number, p)`; `pad()` reports `priority`.

### M5c: loads and the automatic pass (issue #15 · part of #6 · tests: junior · `scripts/dispatcher.lua`)
- How much each drone carries depends on the **supplier's** mode:
  - "fill" (`set_fill(unit, true)`): full drones, min(items per drone, shortfall left, stock).
  - "spread" (the default): the shortfall is split over the supplier's docked drones, but a load is never less than
    10% of a full load (at least 1 item): load = min(items per drone, max(10% of items per drone,
    ceil(shortfall / docked drones))), worked out once per request when its first drone is loaded. Each drone then
    carries min(load, shortfall left, stock).
- The dispatch pass runs by itself every 60 ticks (remote `dispatch()` still runs one at once).
- Remote: `set_fill(unit_number, bool)`; `pad()` reports `fill`.

**Test plan for M5c** (written by the planner; the test-writer builds exactly these). Setup for every scenario:
research Cargo capacity 1, give each scenario its own item, place its pads far from every other scenario with no
robot networks, and leave suppliers unpowered so dispatched jobs stay queued on the runway. `P` = items one drone
carries of that scenario's item: `floor(pad().payload / prototypes.item[item].weight)`, worked out in the test.
Pick items with P of at least 40. "Dispatch" means calling remote `dispatch()` in the same tick the request is set,
unless the row says otherwise. Wait for every supplier's drones to dock before its scenario starts.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | Spread is the default and splits over docked drones | Supplier A: 4 docked drones, 2P of the item. Requester R1 with no stock. | `pad(A).fill` read; R1 requests 2P; dispatch | `pad(A).fill == false`; A has 4 jobs queued, 0 drones docked and 0 of the item left; R1 has 4 inbound drones |
| 2 | Fill sends full drones | Supplier B: 4 docked drones, 2P. Requester R2. | `set_fill(B, true)`; R2 requests 2P; dispatch | `set_fill` returns without error and `pad(B).fill == true`; B has exactly 2 jobs queued and 2 drones still docked, 0 of the item left; R2 has 2 inbound drones |
| 3 | A spread load is never under 10% of a full load | Supplier C: 10 docked drones, P of the item. Requester R3. Let `m = floor(P / 10)`. | R3 requests 3m; dispatch | C has exactly 3 jobs queued and 7 drones docked; C holds P - 3m; R3 has 3 inbound drones (an implementation without the minimum would send 10 tiny loads) |
| 4 | Fill vs spread when the shortfall is less than a full load | Supplier D (fill): 3 docked drones, P. Supplier E (spread): 3 docked drones, P. Requesters R4d and R4e, each next to its own supplier and far from the other pair; D and E stock different items. | R4d requests the D item, R4e the E item, `floor(P / 2)` each; dispatch | D: 1 job queued, 2 drones docked. E: `ceil(floor(P / 2) / 3)` per drone, so 3 jobs queued, 0 docked. Each supplier holds `P - floor(P / 2)` |
| 5 | The pass runs by itself every 60 ticks | Supplier F: 1 docked drone, P. Requester R5. | R5 requests `floor(P / 2)`; do NOT call `dispatch()` | Same tick: F has 0 jobs queued. Within 70 ticks (poll every 5): F has 1 job queued, R5 has 1 inbound drone |

That's about 15 checks. Rows 1-4 check job and drone counts, not per-drone cargo (the remote interface doesn't
show it); the totals and counts together tell spread and fill apart.

### M6: rebalancing (issue #7 · tests: junior · `scripts/rebalancing.lua`)
Deliveries leave drones at the pads that receive them. Rebalancing sends spare drones back to the pads that supply.
- **Hub**: a pad that supplied a delivery in the last 5 minutes (18000 ticks; `game.tick - last_supply_tick <
  18000`). A pad that has never supplied is not a hub.
- **One pass**, per surface: every pad that isn't a hub and has more than 2 docked drones keeps 2 and sends the rest,
  empty, to hubs on the same surface: nearest hub first, as many as fit, then the next nearest, until all are placed
  or no hub has room. A hub's room = drone capacity − docked drones − drones already flying to it. Each drone sent is
  one empty job (kind "rebalance") on the pad's runway, counted inbound at the hub. Hubs keep all their drones.
  Empty drones launch without power (M4).
- The pass runs by itself every 300 ticks. Remote: `rebalance()` runs one at once.

**Test plan for M6** (written by the planner; the test-writer builds exactly these).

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
### M7: pad panel (issue #8 · `scripts/gui.lua`)
A relative GUI frame `wp_long_haul_panel` anchored to `container_gui` for the pad prototypes, opened with the pad and
removed on close. Shows drone count, traffic, power, network and hub/outpost role; drone slot buttons; a priority
textfield `wp_priority` (0-255); a switch `wp_fill_switch` (spread / fill); a checkbox `wp_read_stats` and a table
`wp_stats` of signal pickers for the four statistics. Refreshes every 30 ticks while open.

### M8: circuit network (issue #9 · `scripts/circuits.lua`)
Every 30 ticks each pad's hidden combinator outputs its statistics (if `read_stats`): available = docked,
at_pad = docked + waiting, inbound = drones flying in, network = all drones on the surface, each on its chosen signal
(two stats on one signal add up). Only write when the values change. The buffer chest's own "set requests" circuit
mode sets requests; drone signals must not become requests.

### M9: blueprints, settings paste, polish (issue #10 · `scripts/blueprints.lua`)
Blueprints store pads as placers with direction and tags (`wp_fill`, `wp_priority`, `wp_read_stats`, `wp_stat_signals`,
`wp_request_filters`), and building from tags restores them. Copy-paste between pads copies fill, priority and
statistics settings. Setting changes apply at once (map dots on/off for flights in the air). Alt-mode cargo icon above
loaded drones. `on_configuration_changed` drops dead pads and registers unregistered ones.

## End of every milestone
Update STATUS.md, run the milestone test, and finish with the RESULT line (see WORKFLOW.md).
