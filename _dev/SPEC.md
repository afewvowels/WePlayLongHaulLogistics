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
    migrate.lua      M10: bringing 1.x saves over (issue #20)
    pads.lua         M2  building, removing, rotating, the pad registry, hidden helpers
    docking.lua      M3  drone slots, research tiers, payload, stripping drone requests
    flights.lua      M4  launch queue, power gating, Flight Library calls, arrival, rerouting
    dispatcher.lua   M5a-c requests, suppliers, priorities, round-robin loading
    rebalancing.lua  M6  hubs, reserves, sending idle drones home
    gui.lua          M7a-b the pad panel
    circuits.lua     M8  statistics signals, circuit-set requests
    blueprints.lua   M9a blueprint tags, settings paste (M9b's polish goes where it fits: flights.lua, control.lua)
  prototypes/        starter files + any data-stage files you add
```
`require` paths: `require("scripts.pads")`. Modules may require each other (e.g. dispatcher needs flights to queue jobs),
but avoid loops: constants <- pads <- docking <- flights <- dispatcher/rebalancing <- gui/circuits/blueprints.

## The Flight Library (dependency `WePlayFlightLib >= 0.2.1`)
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
| `set_stats(unit_number, read_stats, signals)` | M8 | like the panel's statistics controls: sets `read_stats` (unless nil); if `signals` is given, it replaces all four choices (`{available = SignalID or nil, at_pad = ..., inbound = ..., network = ...}`; a missing key = no signal). `true`, or `false` if not a pad |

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
Test plans of finished milestones are in `_dev/TEST-PLANS.md`; the plans below are for milestones still to come.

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

### Pad panel: M7a, M7b (issue #8)
The panel is built in two parts: M7a shows the pad's state, M7b adds the controls. Both live in `scripts/gui.lua`.

### M7a: the panel and what it shows (issue #16 · part of #8 · tests: junior · `scripts/gui.lua`)
- Opening a registered pad (`on_gui_opened`) first docks any drones waiting in its chest (M3's rule, done right
  away), then builds a frame `wp_long_haul_panel` in `player.gui.relative`, anchored to the right of the buffer chest's
  own GUI (`defines.relative_gui_type.logistic_container_gui`, or `container_gui` where that doesn't exist), and
  records `storage.open[player_index]`. Closing it (`on_gui_closed`) destroys the frame. Opening any other entity
  builds nothing.
- Fixed element names and captions (locale values are placeholders until the reviewer writes them, D4):

  | Element | Type | Caption |
  |---|---|---|
  | `drone_label` | label | `{"wp-long-haul.drones-count", docked, capacity}` |
  | `traffic_label` | label | `{"wp-long-haul.traffic", jobs queued, inbound drones}` |
  | `power_label` | label | `{"wp-long-haul.power-ok"}` when the pad can launch loaded (buffer ≥ 1 MJ), else `{"wp-long-haul.power-low"}` |
  | `network_label` | label | `{"wp-long-haul.network-in"}` / `{"wp-long-haul.network-out"}` (in a robot network or not); tooltips `...-in-tooltip` / `...-out-tooltip` |
  | `role_label` | label | `{"wp-long-haul.role-hub"}` for a hub (M6), else `{"wp-long-haul.role-outpost", 2}` |
  | `drone_slots` | flow | four sprite-buttons `wp_drone_slot_1` .. `_4` (style `slot_button`, `tags = {wp_drone_slot = i}`) |

- Drone slots: only the force's unlocked slots are visible (2 / 3 / 4 by research tier). Docked drones fill the
  slots in order, 10 per slot: a slot holding drones shows `sprite = "item/wp-long-haul-drone"` and `number` = its
  drones; an empty slot shows no sprite and no number.
- While the panel is open, all of the above refreshes every 30 ticks.

### M7b: the panel's controls (issue #17 · part of #8 · tests: junior · `scripts/gui.lua`)
Added to the M7a frame, below the slots:
- A textfield `wp_priority` (`numeric = true`, `allow_decimal = false`, `allow_negative = false`) showing the pad's
  priority. Typing a number sets the priority, clamped to 0-255 (`on_gui_text_changed`).
- A switch `wp_fill_switch`: left is spread, right is fill; it shows the pad's mode, and switching sets it.
- A checkbox `wp_read_stats` (the pad's `read_stats`, default true) and a table `wp_stats` (2 columns): for each
  statistic in the order available, at_pad, inbound, network, a label and a `choose-elem-button` (`elem_type =
  "signal"`, `tags = {wp_stat = <statistic>}`) showing that statistic's signal. New pads default to the virtual
  signals `wp-long-haul-drones-available`, `wp-long-haul-drones-total`, `wp-long-haul-drones-inbound` and
  `wp-long-haul-network-drones`. The pickers are enabled only while `read_stats` is on; picking a signal (or
  clearing it) sets that statistic's signal.
- Clicking a drone slot button moves that slot's drones (up to 10) from the pad into the player's inventory, then
  refreshes the panel.
- Headless tests can't click or type, so those four handlers are checked by review and on the desktop (D4).

### M8: circuit network (issue #9 · tests: junior · `scripts/circuits.lua`)
- Every 30 ticks, each pad's hidden combinator outputs its statistics while `read_stats` is on: available = docked
  drones, at_pad = docked + jobs waiting on its runway, inbound = drones flying to it, network = every drone of the
  surface (docked or waiting at any pad, plus every drone in the air). Each goes out on its chosen signal (M7b);
  two statistics on one signal add up; a statistic with no signal isn't output. With `read_stats` off, the
  combinator outputs nothing.
- Only write to the combinator when the values change: the pad remembers what it last wrote.
- The buffer chest's own circuit setting "set requests" still works; drone signals must never become requests
  (drone requests are removed, M3). Checked by review and on the desktop (D4).
- Remote: `set_stats(unit_number, read_stats, signals)`.

**Test plan for M8.** Read a pad's output from its hidden combinator: the `wp-long-haul-pad-signals` entity at the
pad's position, `get_control_behavior()`, its first section's `filters` (`value.name` → `min`); a signal that isn't
there counts as 0. Wait 35 ticks after a change before reading. Pads unpowered; positions (40, 40), (80, 40),
(40, 80), (80, 80) for A, B, C, D; no other drones on the surface.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | Default signals and values | A: 5 drones, 50 iron. B: empty | Wait until A has 5 docked, then 35 ticks | A outputs drones-available 5, drones-total 5, drones-inbound 0, network-drones 5 |
| 2 | Waiting jobs, inbound and the network total | A, B as above | `send(A, B, iron, 50)`; wait 35 ticks | A: available 4, total 5. B: inbound 1, available 0. Both: network-drones 5 |
| 3 | `read_stats` off outputs nothing | C: 3 drones | `set_stats(C, false, nil)`; wait 35 ticks | C's combinator outputs nothing (no filter above 0) |
| 4 | Two statistics on one signal add up; unset ones are left out | B (0 docked, 1 inbound) | `set_stats(B, true, {available = signal-A, inbound = signal-A})`; wait 35 ticks | B outputs signal-A = 1 and nothing else |
| 5 | Values are only written when they change | D: 2 drones, defaults | Wait 35 ticks; overwrite D's combinator section with only signal-Z = 99; wait 35 ticks; then put 1 more drone in D's chest and wait 35 ticks | after the first wait, signal-Z = 99 is still there (nothing changed, so nothing was written); after the extra drone, signal-Z is gone and drones-available is 3 |

About 12 checks. DESKTOP CHECK for issue #12: a pad set to "set requests" from a circuit takes item requests from
the wire, and its own drone signals never turn into drone requests.

### Blueprints and polish: M9a, M9b (issue #10)
M9a carries pad settings through blueprints and copy-paste; M9b is the polish (settings, cargo icons, updates).

### M9a: blueprints and settings paste (issue #18 · part of #10 · tests: junior · `scripts/blueprints.lua`)
- **Saving**: when a blueprint is set up (`on_player_setup_blueprint`), each pad in it becomes a placer with the pad's
  direction and tags `wp_fill`, `wp_priority`, `wp_read_stats`, `wp_stat_signals` and `wp_request_filters` (the pad's
  logistic sections, as the blueprint stored them), and the pad's own `request_filters` and `bar` are cleared.
  Headless tests can't set up a player's blueprint: checked by review and on the desktop.
- **Building**: a placer built with those tags (from a ghost: `on_built_entity`, `on_robot_built_entity`,
  `script_raised_revive`, ...) gives a pad with the tagged fill, priority, statistics and request sections
  (each section's filters, `multiplier` and `active`). Without tags, a new pad gets the defaults.
- **Copy-paste** (`on_entity_settings_pasted`) from one pad to another copies fill, priority, `read_stats` and the
  four signal choices (the game itself copies the requests).

**Test plan for M9a.** A blueprint ghost is made with `surface.create_entity{name = "entity-ghost", inner_name =
"wp-long-haul-pad-placer", position, direction, force, tags = {...}}` and built with
`ghost.revive({raise_revive = true})`.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | A tagged ghost builds a pad with its settings | Ghost at (40, 0), direction east, tags: `wp_fill = true`, `wp_priority = 200`, `wp_read_stats = false`, `wp_stat_signals = {available = signal-A}`, `wp_request_filters = {sections = {{index = 1, multiplier = 2, filters = {{index = 1, name = "iron-plate", quality = "normal", comparator = "=", count = 100}}}}}` | Revive it | an east pad stands there; `pad()`: fill true, priority 200, direction east; its first logistic section has iron-plate min 100 in slot 1 and multiplier 2; after 35 ticks its combinator outputs nothing (`read_stats` false) |
| 2 | Signal choices come from tags | Ghost at (80, 0), tags `wp_read_stats = true`, `wp_stat_signals = {available = signal-A}`, plus 2 drones put in the new pad | Revive; wait until 2 docked, then 35 ticks | its combinator outputs signal-A = 2 and none of the default signals |
| 3 | No tags: defaults | Ghost at (40, 40), no tags | Revive | `pad()`: fill false, priority 50 |
| 4 | Copy-paste copies the pad settings | Pad S at (80, 40): `set_fill(S, true)`, `set_priority(S, 7)`, `set_stats(S, true, {at_pad = signal-B})`. Pad D at (80, 80) with 1 drone | `D.copy_settings(S, t.player)` (raises `on_entity_settings_pasted`); wait until D has 1 docked, then 35 ticks | `pad(D)`: fill true, priority 7; D's combinator outputs signal-B = 1 and none of the defaults |

About 10 checks. DESKTOP CHECKs for issue #12: blueprint pads facing different ways (the ghosts face the same way);
rotate the blueprint (the pads turn with it); requests ride along; shift-right/left-click paste between two pads.

### M9b: polish (issue #19 · part of #10 · tests: junior · `scripts/flights.lua`, `control.lua`)
- **Map setting applies at once**: changing `wp-long-haul-show-map-drones` (`on_runtime_mod_setting_changed`) shows
  or hides the map dot of every drone already in the air (`Flight.set_map_visible`).
- **Alt-mode cargo icon**: a drone carrying cargo has the cargo's item icon riding above it, shown only in alt mode
  (`only_in_alt_mode = true`, sprite `item/<name>`), on a small dark background; the icons go when the drone lands.
- **Updates** (`on_configuration_changed`): forget pads whose entity is gone, register pad entities that have no
  data (with defaults), and re-create missing hidden helpers. Checked by review and on the desktop.

**Test plan for M9b.** Read the mod's render objects with `rendering.get_all_objects("WePlayLongHaulLogistics")`.
The map setting is map-wide: set it back to `false` at the end of the file. Pads A at (-60, 0) with 1 drone and 50
iron, B at (60, 0); power A (2 MJ each poll) after `send(A, B, iron, 50)`.

| # | Rule | Setup | Do | Expect |
|---|---|---|---|---|
| 1 | A loaded drone carries an alt-mode icon | The drone is in the air | Look at the render objects | a sprite `item/iron-plate` with `only_in_alt_mode == true` exists |
| 2 | Map dots follow the setting at once | The drone is in the air; the setting is `false` (default) | Find the flight's object with `render_mode == "chart"`; set `settings.global["wp-long-haul-show-map-drones"] = {value = true}`; next tick, look again; then set it back to `false` | before: it exists and isn't visible; after true: visible; after false again: not visible |
| 3 | The icons go when the drone lands | The drone lands at B (B has the 50 iron) | Look at the render objects | no `item/iron-plate` sprite is left |

About 6 checks.

### M10: migrating 1.x saves (issue #20 · written by Claude · tests: Claude · `scripts/migrate.lua`, `control.lua`, `scripts/remote.lua`)
Supersedes D5 for saves that last ran 1.x: `on_configuration_changed` calls `migrate.from_1x()` when
`event.mod_changes[script.mod_name].old_version` is below 2.0.0, before the pad sweep.

**Audit (1.1 on `main` vs v2).** Same storage tables (`pads`, `by_unit`, `flights`, `launching`, `open`,
`force_tier`, `next_id`, `next_flight_id`, `dispatch_round`), same GUI root (`wp_long_haul_panel`), same pad
fields and the same flight fields (Flight Library tables + `id, dest_id, cargo, kind, to`, icons
`r_icon_bg/r_icon/r_icon_quality`). What 1.x could leave missing or different:
- `priority`: 1.1 only set it from blueprint tags (nil = default) -> `C.DEFAULT_PRIORITY`.
- `next_launch_tick`, `spike_until`: reset (0 / nil); power usage back to idle.
- `signal_cache`, `signal_error_logged`: reset, so M8 republishes the statistics.
- `stat_signals`: rebuilt per `C.STATS`, keeping any signal the player picked.
- `fill`: normalised to a boolean. `direction`: re-read from the pad's prototype name.
- `storage.show_routes`, `storage.dispatch_rot`: removed (1.x leftovers).

**What happens to things in motion.**
- Every flight lands at once: cargo into its destination pad's chest (spill what doesn't fit), drone docked
  there (or into the chest when the slots are full). No destination: the nearest pad on its surface; no pad
  at all: drone and cargo spill where it was. All its render objects (including culled ones in `f.held` and
  any 0.2.x coasting projectile) are destroyed. `storage.flights` ends empty.
- Every queued job goes back to its own pad: drone docked (or into the chest), cargo into the chest.
  `storage.launching` ends empty.
- Every pad's `inbound` and `inbound_drones` start from zero (nothing is in flight or queued any more).
- Open 1.x pad panels are destroyed and `storage.open` cleared; v2 builds its own on the next open.

**Remote (tests only):** `migrate_1x()` runs `migrate.from_1x()` on the spot.

**Test plan for M10** (`_dev/tests/WePlayLongHaulLogistics/M10.lua`, written by Claude). Pads A at (-80, 0) with
3 drones and 200 iron, B at (80, 0). Two `send(A, B, iron, 50)`, power A until one drone is in the air and one
job waits on A's runway, then `migrate_1x()`.

| # | Expect after the migration |
|---|---|
| 1 | `flights() == 0`, A's queue is 0 |
| 2 | B has 1 drone docked and 50 iron; A has 2 drones docked and 150 iron |
| 3 | `inbound_drones` is 0 on both pads |
| 4 | no `animation` render objects from the mod are left; nothing was spilled |
| 5 | a new `send(A, B, iron, 25)` still lands (B ends with 75 iron) |

About 13 checks. Desktop check (#12): load a real 1.1.0 save with drones flying and update to 2.x.

## End of every milestone
Update STATUS.md, run the milestone test, and finish with the RESULT line (see WORKFLOW.md).
