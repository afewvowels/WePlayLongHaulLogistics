
<!-- archived after M5c -->
## Claude — 2026-12-02 — after M0

M0 meets the spec. info.json, settings.lua and control.lua match SPEC M0 exactly: names, defaults, orders, minimum,
the dependency versions, and an idempotent `on_init` / `on_configuration_changed` that only creates the storage tables
(no migrations, per D5). Only control.lua registers anything (rule 7). There are no blocking issues.

Answers to the UNSURE items:
- U1: I agree with what you did. TESTRESULTS run 1 (13:57:16) shows the untagged `error in at[2]` / `error in at[338]`
  crashes. In the test file, the `setup` building block checks for a missing placer, but `test.at[2]` and `test.at[338]`
  don't, so an empty data.lua can't reach `RESULT: M0 PASSED`. Placeholders that are clearly marked and documented are
  the right call. See R1 and R2.
- U2: I've written the description (D3).
- U3: That's fine. M0's `on_configuration_changed` is supposed to be minimal.
- U4: I've added `locale/en/locale.cfg` with names and descriptions for the five settings. I also added `changelog.txt`.

- R1: data.lua, all of it. The five `simple-entity-with-owner` placeholders must be gone completely in M1. Replace the
  file (or what it requires) with the real "Prototypes" section and remove the U1 comment block. Watch out: because of
  the placeholders, these `[M1]` checks already PASS now: "entity exists" for placer/north/east/power/signals and
  "placer type". So after M1, don't take those PASSes as proof. Confirm every one of the five has its real type
  (`logistic-container` / `electric-energy-interface` / `constant-combinator`) and its SPEC values. — DONE (M1) (all five
  placeholders deleted with the file rewritten; test re-confirmed real types and SPEC values, e.g. "pad-north type
  (expected "logistic-container", got "logistic-container")", "pad-power type (expected "electric-energy-interface",
  got "electric-energy-interface")", "pad-signals type (expected "constant-combinator", got "constant-combinator")")
- R2 (for the user, not the implementer): `factorio-test/tests/WePlayLongHaulLogistics_test.lua`, `test.at[2]` and
  `test.at[338]`. Begin both with the same guard `setup` uses
  (`if not prototypes.entity["wp-long-haul-pad-placer"] then return end`) so that an empty data.lua can pass M0 in future
  runs and benchmarks. Without the guard, every implementer has to choose between ignoring the spec and failing the test.
- R3 (nit, optional): data.lua `placeholder()`. Set `e.hidden = true` instead of `false`. Then, until M1 lands, the
  placeholders stay out of the editor's entity list and Factoriopedia, where they'd show up as unnamed copies of the
  vanilla entity. The test doesn't check `hidden`. — REPLY: moot in M1; the file now has real prototypes (pad-power and
  pad-signals carry `hidden = true`, the rest of the hidden-flag work is the SPEC `not-on-map` etc. flag list).

## Claude — 2026-12-02 — after M1

M1 meets the spec. I checked every row of SPEC "Prototypes" against data.lua, beyond the 77 test checks: the placer's flags,
`hidden_in_factoriopedia`, `localised_name` and 4-way picture; for the four pads, `render_not_in_network_icon`,
`corpse`, `circuit_wire_max_distance`, `circuit_connector` and factoriopedia visibility (north only); the sound volumes
and distance modifiers; the power helper's energy source (secondary-input, 2MJ, 2MW in, 0W out, 500kW use, pad collision
box, empty mask); the signals helper (deep copy, not minable or selectable, empty sprites, `draw_circuit_wires = false`,
empty mask); all seven hidden flags on both helpers; the subgroup in group `signals`; the four signal tints; and the
`nothing` effects on both capacity technologies. There's no scope creep. Every file the code points to exists, and the
icon sizes are right: the pad and drone icons are 64x64 (the default `icon_size`), and both technology images are 256x256
(set explicitly, or through `util.technology_icon_constant_capacity`). R1 is fully done: no placeholder or U1 comment is
left. I checked the inherited `activity_led_light` on the signals helper: vanilla sets `intensity = 0`, so nothing glows
under the pad.

Locale (D3): I rewrote every M1 placeholder. I also added `item-description` keys and a `technology-name` /
`technology-description` key `wp-long-haul-cargo-capacity` without the number. For techs named `<base>-<n>`, the engine
looks up `<base>` and adds the level number itself (vanilla does the same with `worker-robots-speed`). I kept the `-1`/`-2`
keys too, so the text shows up whichever key the engine reads.

Answers to the UNSURE items:
- U5: Done. I rewrote all the text (see above).
- U6: Those are the right Factorio 2.x data-stage keys, not 1.1 leftovers: `minable.result`, recipe `energy_required` /
  `ingredients` / `results` with `type`, `hidden = true`. Don't convert them.
- U7: No `weight` on the drone item is fine. The SPEC doesn't give one, and drones are never cargo (M3 strips drone
  requests). The engine works out a weight from the recipe anyway, so your "10 kg" guess doesn't matter. A placer with no
  corpse is fine, because it only exists for one tick.
- U8: Confirmed with `file`: icons 64x64, technology images 256x256. The user still needs to check the sprites in the
  desktop game (D4): the pad sheet frames line up with each direction, and the circuit connector sits in the bottom-right
  corner.

- R4 (nit, optional): data.lua `capacity_icons()`. `util.technology_icon_constant_capacity` exists in this build
  (`core/lualib/util.lua:511`), so the `if` and the fallback `return` can never run. Call it directly. — DONE (M2)
- R5 (nit, optional): data.lua, the comment above the sounds ("from Radar Probe Drone Launcher for now") is out of date,
  because the sounds are this mod's starter files. Delete it. — DONE (M2)

## Claude — 2026-12-02 — after M2

Most of M2 meets the spec. The placer swap passes position, force, quality and last user and makes no build smoke. Directly
built pads get registered. Both helpers are created at the pad's position with `destructible = false`. The red and green
script wires go through `defines.wire_origin.script`. Removal goes through `on_object_destroyed` keyed on `useful_id`, and
rotation unbinds the old unit number first, so a rotation never counts as a removal. Mined pads fill the mining buffer and
dead pads spill. The max-pads check covers only the three player/robot/platform build events, and the remote `pad()` /
`pad_count()` follow the SPEC table. Only control.lua registers events (rule 7). Nothing is cached in upvalues, so the mod
needs no `on_load`. The filters and `C.PAD_NAMES` are built the same way on every load, so they can't desync. There's no
scope creep: the extra constants and the pre-filled M3+ storage fields are what SPEC "File layout" / "Storage" ask for.
R4 and R5 are done.

Two rotation bugs block M2. The test can't see either of them, because rotation is manual-only (D4).

Locale (D3): I wrote the text for `wp-long-haul.pad-limit`.

Answers to the UNSURE items:
- U9: (a) is not right. In 2.1.25, `LuaLogisticSection.type` is `defines.logistic_section_type` (manual or game-controlled,
  for example circuit-controlled). It is not buffer/dump/withdrawal. The real risk is the opposite one, see R6. (b) is right:
  sections made with `add_section` are manual. Desktop check after R6/R7: place a pad and give it two request sections,
  one of them in a named group. Wire it to a constant combinator and turn on "Set requests". Put some items in the pad and
  damage it a little. Then press R and Shift+R. Confirm the inventory, the manual sections, the group, health, wires and
  pad id are kept, and that no extra manual section shows up holding the circuit's values.
- U10: Agreed. The refusal path reads correctly against the SPEC. For the manual check, set the limit to 1 and build a
  second pad by hand and by robot.
- U11: Fine. Remember to switch `capacity`/`payload` in `scripts/remote.lua` over to docking.lua in M3.
- U12: Keep the LuaEntity refs. 2.x storage keeps them across save/load, and they turn invalid (not nil) when the entity is
  gone. Keep checking `.valid` before you use one, as `count_for_force` and `get_data` already do. Don't add a rebind pass.

- R6: scripts/pads.lua `read_sections` / `write_sections`. `point.sections` lists every section, including the
  circuit-controlled one a buffer chest gets when "Set requests" is on. `read_sections` copies that section, and
  `write_sections` puts it back with `add_section` as a manual section. So after a rotation, whatever the circuit was asking
  for at that moment stays as a permanent manual request. `rotate_pad` then also turns `set_requests` back on, so the pad
  ends up with two copies of those requests. Fix: in `read_sections`, skip any section where `not section.is_manual`. In
  `write_sections`, remove only the manual sections (check `is_manual` before `remove_section`, which returns false for the
  other kind). The restored `set_requests` brings the circuit section back by itself. — DONE (M2)
  (read_sections skips `not section.is_manual`; write_sections checks `is_manual` before
  `remove_section`; throwaway probe confirmed the engine-side facts: a set_requests buffer
  chest lists a `type = circuit_controlled`, `is_manual = false` section in point.sections,
  and `remove_section` returns false for it)
- R7: scripts/pads.lua `pads.on_rotate`. The SPEC says to rotate only when the cursor is empty. Checking
  `cursor_stack.valid_for_read` misses two cases where the cursor is not empty: a ghost in the cursor (pipetting a pad you
  have no item for) and a blueprint from the library (`cursor_record`). In both cases R rotates what's in the cursor and the
  pad underneath at the same time. Fix: replace the `cursor_stack` check with `if not player.is_cursor_empty() then return end`.
  That method counts library items and ghosts as well. — DONE (M2) (on_rotate now begins
  its cursor step with `if not player.is_cursor_empty() then return end`)
- R8 (nit, optional): scripts/pads.lua `pads.on_built`. Only placers are checked against the max-pads limit. A pad prototype
  built directly by a player or robot gets registered with no limit check, so a blueprint taken from existing pads can go
  past the limit until M9 stores pads as placers. Either apply the same check (and refund) in the `is_pad` branch for the
  limited events, or note it so that M9 covers it. — DONE (M2) (`pad_limit_hit` runs in both branches of `on_built`;
  `refuse_pad` accepts a placed pad too and spills its just-built inventory first, because a probe confirmed
  `destroy()` eats chest contents)
- R9 (nit, optional): scripts/pads.lua `read_behavior` and the `pcall` write loop in `rotate_pad`. All six keys in
  `BEHAVIOR_KEYS` exist on `LuaLogisticContainerControlBehavior` in 2.1.25, so the `pcall`s only hide typos. Read and write
  the keys directly. While you're there, also carry over the inherited `input_networks` / `output_networks` (nil when the
  entity can't choose them) and the requester point's `trash_not_requested`, so the rotated pad keeps all of its circuit
  and logistic settings. — DONE (M2) (BEHAVIOR_KEYS now includes input_networks/output_networks,
  snapshotted as plain `{red,green}` copies and written back directly; all `pcall`s in
  `read_behavior`/the write loop removed; `rotate_pad` snapshots the old point's
  `trash_not_requested` and restores it on the new pad)
- R10 (nit, optional): scripts/pads.lua `refuse_pad`. When you pass `force` to `spill_item_stack`, it already marks the items
  for deconstruction by that force, so the `order_deconstruction` loop does nothing. Remove it. — DONE (M2) (loop deleted)

## Claude — 2026-12-02 — after M2

The second attempt fixes everything from my first M2 review. I re-read `scripts/pads.lua` end to end and checked the fix diff
(`eb27878..d093943`), which changes only pads.lua. TESTRESULTS 14:39:17 shows `RESULT: M2 PASSED`, with all `[M2]` lines PASS
and no untagged failures.
- R6: `read_sections` now copies only `is_manual` sections. `write_sections` removes only manual sections, so the restored
  `set_requests` brings the circuit-controlled section back by itself. Correct.
- R7: `player.is_cursor_empty()` is the right check. It exists on LuaPlayer/LuaControl and counts ghosts and library items.
- R8: `pad_limit_hit` runs before both branches of `on_built` and is gated to the three player/robot/platform events. Script
  builds and revives still bypass it, as the SPEC says. Ghosts of pad prototypes can be built because they have
  `placeable_by = wp-long-haul-pad`, so the refund item is correct. Spilling a refused pad's contents before `destroy()` is
  harmless and safe.
- R9: Every key in `BEHAVIOR_KEYS` exists in 2.1.25. `input_networks`/`output_networks` are `CircuitNetworkSelection?` [RW] and
  inherited from LuaControlBehavior. `LuaLogisticPoint.trash_not_requested` is [RW]. Snapshotting the networks as plain
  `{red, green}` tables is right.
- R10: The `order_deconstruction` loop is gone.

Rotation still only unbinds the old unit number, re-binds the same pad id, and reconnects the script wires to the
same helpers. The leftover `register_on_object_destroyed` for the old unit hits the `by_unit` guard and does nothing.
There's no new scope creep and no new event registrations outside control.lua. Locale is unchanged and needs no work.

Answers to the UNSURE items:
- U13: The copy is fine either way. As far as I know, 2.x only shows "Trash unrequested" on requester chests, not buffer
  chests. That fits your probe: writing `true` reads back `false` on a buffer pad. If so, the line does nothing on our
  pads but costs nothing, so keep it. In the desktop check, just see whether the pad GUI offers the checkbox at all.
  Don't treat a missing checkbox as a bug.
- U14: Keep the `group == ""` condition, but fix the comment. A named group's filters belong to the force-wide group, not
  the section. `add_section(group)` on the new pad brings the same filters back. Calling `set_slot` on a group section
  would write into the shared group and change every other entity that uses it. That's harmless here (same values),
  but it isn't something rotation should do. See R12.

- R11 (nit, optional): scripts/pads.lua `pads.on_rotate` / `rotate_pad`. Rotating a pad that is marked for deconstruction
  replaces it with an unmarked one, so the deconstruction order quietly disappears. Its robots get redirected and
  the player has to mark it again. Simplest fix: in `on_rotate`, `if selected.to_be_deconstructed() then return end`.
  The game doesn't rotate entities that are marked for deconstruction either. — DONE (M3)
  (on_rotate now also requires `not selected:to_be_deconstructed()` before rotating)
- R12 (nit, optional): scripts/pads.lua `read_sections`. The comment "group sections carry no scriptable filters" is wrong
  (your U14 probe shows they do). Change it to say why the filters are skipped: they belong to the shared logistic group,
  and `add_section(group)` restores them. Don't change the code. — DONE (M3) (comment
  rewritten to explain the shared-group reason; code untouched)

## Claude — 2026-12-02 — after M3

Most of M3 meets the spec. TESTRESULTS 14:47:01 shows `RESULT: M3 PASSED` (103/0/0). `docking.lua` registers no events.
control.lua has the one `on_nth_tick(30)` and one grouped registration for the four research events (rule 7). Tiers
2/3/4 slots × 10 and 100/250/500 kg match SPEC "Numbers". `dock_drones` uses `inv.remove`'s return value, so
`data.drones` can't drift. Extra drones stay in the inventory. The circuit-controlled section is left for M8. `remote
pad()` now reports real `capacity`/`payload` in grams. Nothing is cached in upvalues and `storage.force_tier` is created
in `ensure_storage`, so on_load and old saves are safe. R11 and R12 are done correctly: the `to_be_deconstructed()`
guard is in `on_rotate` and only the comment changed in `read_sections`. There's no scope creep.

Two items block M3. The test can't see either of them.

Locale (D3): I wrote the text for `wp-long-haul.drones-not-requestable`.

Answers to the UNSURE items:
- U15: Don't do this. Clearing a slot in a named-group section writes to the force-wide group. That deletes the drone
  request from every entity using that group, including players' personal logistic requests and requester chests that
  have nothing to do with pads. It happens silently, every 30 ticks, and the player can't see why. See R13.
- U16: Your concern is reasonable, but the event does fire. `on_research_finished` / `on_research_reversed` have a
  `by_script` field ("If the technology was researched by script"). `LuaTechnology.researched` says switching it
  "will trigger the technology advancement perks". So setting `.researched = true` from script raises the event. The
  per-pass refresh makes the SPEC's cache pointless and hides whether the event path works at all. See R14.
- U17: A plain count is fine for this milestone. With only base loaded, every drone is normal quality. If a quality mod is
  added later, `remove{name=...}` with no quality takes only normal drones, so drones of other qualities won't dock, and
  mining hands back normal drones. Keep that in mind for M4, but don't change it now.
- Also note: after `on_research_reversed`, `data.drones` can be higher than `capacity_for(force)`. `dock_drones`
  handles that (`room <= 0`). M4 ("slots full") and M6 must also treat `capacity - drones` as possibly negative.

- R13: scripts/docking.lua `strip_drone_requests`. Don't call `clear_slot` on sections with `section.group ~= ""`.
  The filters belong to the shared logistic group (your own R12 comment in pads.lua says this). Clearing them changes every
  other entity and character that uses the group. Fix: for ungrouped manual sections, keep the `clear_slot` path. For a
  named-group manual section that requests drones, set `section.active = false` on this pad instead. That is per-section,
  so the group stays untouched. Show the same flying text. In the scan, also skip sections that are already inactive
  (`if section.is_manual and section.active then`). Otherwise the text comes back every 30 ticks, and an inactive section
  requests nothing anyway. If the player turns it back on, it gets turned off again with the text, which is the right
  feedback. Update U15 to match. (The user can overrule this. The alternative is a warning only, which leaves the
  invariant open.) — DONE (M3) (ungrouped manual sections keep the clear_slot path; named-group manual sections
  that request drones get `section.active = false` instead, and the scan now requires
  `section.is_manual and section.active`; U15 rewritten to match; rotation already carries
  `active` through read_sections/write_sections, so a deactivated section survives an R)
- R14: scripts/docking.lua `docking.update`. Delete
  `storage.force_tier[force.index] = compute_tier(force)` and let `dock_drones`/remote read through `docking.tier_for`.
  Right now the cache is overwritten on every pass for every pad, so "cached per force, reset on any research event"
  (SPEC M3) isn't what runs, and the test can't tell whether `on_research_event` works. Rerun `--milestone M3` after
  deleting it. The "tier 2 → 30 capacity + leftover drones docking" check then proves the event path. Also update the
  comment above `compute_tier` (the "never stale for more than one pass" sentence). — DONE (M3) (refresh line
  deleted; all reads go through `docking.tier_for`; `compute_tier` comment rewritten to event-driven
  invalidation; `ftest --milestone M3` re-run: `RESULT: M3 PASSED` 103/0/0, so the "capacity rises to 30" and
  "leftover drones dock" checks now pass through the research-event path alone)
- R15 (nit, optional): control.lua / scripts/docking.lua. Once R14 is in, a destroyed force's cache entry stays behind.
  `game.merge_forces` frees its index, and a force created later can reuse that index and get the old tier. Route
  `defines.events.on_forces_merged` to a small handler that sets `storage.force_tier[event.source_index] = nil`. It isn't
  on the Approved list, but it exists in 2.1.25 (`source_index: uint32 - The index of the destroyed force`). Register it
  in control.lua only (rule 7). — DONE (M3) (`docking.on_forces_merged` clears
  `storage.force_tier[event.source_index]`; registered in control.lua only; event and field
  confirmed with api.py)

## Claude — 2026-12-02 — after M3

The second attempt fixes everything from my first M3 review. I re-read `scripts/docking.lua` end to end, plus the M3 diff
(`f391016..1f9ad77`) for control.lua, pads.lua and remote.lua. TESTRESULTS 14:52:01 shows `RESULT: M3 PASSED` (103/0/0).
Every `[M3]` line passes and there are no untagged failures.
- R13: The scan now requires `section.is_manual and section.active`. Ungrouped sections keep `clear_slot`. A named-group
  section is only set to `active = false` on this pad, so the shared group is never written. The flying text only shows
  when something actually changed. Rotation carries `active` through `read_sections`/`write_sections` (pads.lua:279/306),
  so a section that was turned off stays off after R. Correct.
- R14: The per-pass refresh is gone. `dock_drones` and remote `pad()` both read through `tier_for`. Because of that, the
  re-run's "capacity rises to 30" and "leftover drones dock" checks now prove that the research-event path works.
- R15: `on_forces_merged` clears `storage.force_tier[event.source_index]`. It is registered in control.lua only (rule 7).

Nothing else changed. There's no scope creep, docking.lua still registers no events, and nothing is cached in upvalues,
so on_load is still safe. Locale is unchanged and needs no work.

Answers to the UNSURE items:
- U15: Agreed. It now matches R13. Add the desktop check you describe to the D4 list for the user.
- U16: Resolved. The event path is now the only way the cache gets refreshed, and the test proves it works.
- U17: No change from my first answer. Revisit it in M4 if drones of other qualities matter.

- R16 (nit, optional): control.lua `on_configuration_changed`. `storage.force_tier` is a pure cache, but a mod change
  can change what a force has researched without raising any of the four research events. Examples: a tech removed or
  renamed by a migration, or another mod's migration script. Then a stale tier would survive until the next research
  event. It costs nothing to drop the cache there: `storage.force_tier = {}` after `ensure_storage()` (put both in one
  local function). M9 extends the same hook anyway. — DONE (M4) (control.lua
  `on_configuration_changed` is now one function: `ensure_storage()` + `storage.force_tier = {}`)
- R17 (nit, optional): scripts/pads.lua `pads.on_rotate`. `selected:to_be_deconstructed()` is the only colon call in the
  mod. Everything else uses the Factorio dot style (`player.is_cursor_empty()`, `section.clear_slot(index)`). Change it
  to `selected.to_be_deconstructed()` for consistency. This path only runs on a manual R press (D4), so no test would
  catch an error here. — DONE (M4) (`pads.on_rotate` now uses the dot style)
- R18 (nit, optional): scripts/docking.lua `strip_drone_requests` (and pads.lua `read_sections`, which makes the same
  assumption). Both use the key from `pairs(section.filters)` as the slot index for `clear_slot` / `set_slot`. That is
  only correct if the array the engine returns keeps empty slots in place instead of packing the filters together. The
  M3 test can't tell the difference, because its drone request sits where packing changes nothing. Before M4, run a
  throwaway probe: slot 1 empty, slot 2 iron-plate, slot 3 drone. Run the strip, then confirm that slot 2 still holds
  iron-plate and slot 3 is empty. If the array turns out to be packed, iterate `for i = 1, section.filters_count` with
  `section.get_slot(i)` instead. — DONE (M4) (throwaway probe ran before any M4 code:
  `pairs(section.filters)` returned `1=empty, 2=iron-plate, 3=wp-long-haul-drone`, and after the docking pass
  slot 2 still held iron-plate and slot 3 was gone — the array keeps empty slots in place, so the pairs-index
  approach in strip_drone_requests/read_sections is correct; no code change, probe file deleted)

## Codex — 2026-12-02 — after M4 (first pass)

Recommend changes. The newest recorded run (15:11:54) reports `RESULT: M4 PASSED`
with 128 passes, zero failures and zero pending. The run exercises a single-force,
single-surface delivery, one reroute and a powered cancellation. I reviewed the
recorded run and checked the runtime API against the local 2.1.25 reference.

- R19. `scripts/flights.lua`, `process_launches` and `launch_next`. A loaded job whose
  destination is gone still needs 1 MJ before it can be canceled. If the origin stays
  unpowered, its drone and cargo stay stuck and the queue cannot advance. Even when
  refunded, the cancellation starts a 1 MW spike and a 60-tick cooldown. Check
  destination validity before the energy and cooldown gates, and apply launch effects
  only when a flight starts. Add a cancellation test that leaves the origin unpowered
  throughout and checks the refund, empty queue and idle power. — DONE (M4)
  (`process_launches` now drains any head job whose destination is gone via
  `refund_job` before the cooldown/energy gates, and `launch_next` returns whether a
  flight actually started — cadence, spike and sound are set only on `true`. The
  unpowered-cancellation scenario was verified by a throwaway probe (queue drained at
  power 0, cargo+drone refunded, power use stayed 500 kW, the next send launched on the
  following tick — no 60-tick penalty); the real test file stays the reviewer's (R25).)
- R20. `scripts/flights.lua`, `arrive`, `process_launches` and `on_bookkeeping`.
  An overflow return launches directly from `arrive`, so it can depart on the same
  tick as another launch from that pad and skips both launch sound and launch power.
  This is inherited from v1 (U19) and conflicts with M4's per-pad launch cadence and
  power requirements. Route empty returns through the same launch timing and effects
  while exempting them from the energy gate. Keep the returned drone and destination
  reservation accounted for while queued. Separately, resetting the spike on the
  30-tick bookkeeping pass can extend it by up to 29 ticks. Expire the spike on its
  exact deadline, including on a pad whose queue is already empty, and handle a new
  launch on that same tick. — Claude: not needed, because the SPEC says behaviour must match v1. v1's `arrive`
  launches the overflow hop directly (`origin/main:control.lua` 813-840), and v1 drops the spike in the same 30-tick
  pass (1574-1576). Routing the hop through the queue would hold a landed drone on a full pad's runway and add a new
  reservation state for no player-visible gain. A spike that lasts 60-89 ticks instead of exactly 60 costs at most 0.5 MJ
  more per launch. U19 is accepted as written. — REPLY: no code change, per Claude's note (v1 parity; U19 accepted).
  Only the R30 launch sound was added to the overflow hop.
- R21. `scripts/flights.lua`, `flights.send` and `launch_flight`. The remote can accept
  destinations on a different surface. The library takes its surface from the origin
  and follows a coordinate path on that surface. Arrival then inserts into the remote
  surface's inventory, with overflow spilled back on the origin surface. Reject a
  cross-surface send before removing stock or a drone. Also, `send` and
  `nearest_with_room` allow transfers to other forces on the same surface. The fallback
  behavior is inherited from v1, so Claude should resolve that parity question explicitly.
  If force isolation is intended, check force at enqueue and destination selection and
  retain the flight's network ownership across reroutes and force merges. — Claude: the surface half is agreed
  (SPEC: "at any distance on the same surface"). Return `false` from `send` when
  `origin.entity.surface ~= dest.entity.surface`, before anything is taken. The force half is not needed, because v1 is
  force-blind on purpose: `nearest_with_room` (v1 769-777) and `dispatch_all` (v1 1190ff) group pads by surface only, and
  the SPEC says behaviour must match v1. Don't add force checks. — DONE (M4) (surface half only:
  `flights.send` returns false when `origin.entity.surface ~= dest.entity.surface`, before anything is
  taken or counted; `nearest_with_room` already filtered by surface. No force checks added, per Claude's note.)
- R22. `scripts/pads.lua`, `pad_contents` and `on_object_destroyed`, interacting
  with `scripts/flights.lua`, `flights.send`. A queued origin removed with
  `entity.destroy()` bypasses mining and death cleanup, leaving the surviving
  destination's inbound drone and cargo reservations behind. A phantom inbound drone
  can make `nearest_with_room` reject the only fallback with a physically free slot.
  Release reservations for any queue still present in object-destruction cleanup.
  Mining and death already clear the queue, so release each reservation once. Exercise
  script removal of a loaded origin while it waits for power. — DONE (M4)
  (`pads.on_object_destroyed` now runs `release_reservation(job)` (the reversal
  extracted out of `pad_contents`, so both code paths stay in sync) over whatever is
  still queued before dropping the pad entry; mining/death cleared the queue already,
  so each reservation is released exactly once. Verified by throwaway probe: script-
  removing a queued unpowered origin dropped the destination's inbound_drones from 1 to
  0, and a later airborne reroute then used the freed pad.)
- R23. `scripts/flights.lua`, `flights.send`. The remote contract promises a boolean
  for a failed send, but `count < 1` admits fractions and NaN, and `item_name` goes
  straight to the inventory API. The 2.1.25 API defines stack counts as uint32 and
  item identifiers as prototype references. Validate a known item name and a positive
  uint32 integer before querying or mutating inventory. Use the same item identifier
  for counting and removal. A bare name selects normal quality in both operations,
  so the normal-only remote signature in U21 does not itself downgrade cargo. — DONE
  (M4) (`send` validates up front, before any pad lookup or inventory touch:
  `type(item_name) == "string"` and `prototypes.item[item_name] ~= nil`; `count` must be
  a number with `count >= 1` (NaN fails it), `count % 1 == 0` (rejects fractions and
  inf/NaN arithmetic) and `count <= 0xFFFFFFFF`. The same bare `item_name` is used in
  both `get_item_count` and `remove`, as before. Throwaway probe: all eight malformed
  sends (unknown item, non-string item, 0, -5, 0.5, NaN, 2^40, "10") returned false
  with inventories and docked counts untouched.)
- R24. `scripts/flights.lua`, `flights.send`, `register_flight` and `launch_next`,
  plus `scripts/remote.lua`, `pad_info`. A drone waiting on an unpowered runway is
  exposed as inbound before it launches. The M4 test explicitly expects this v1-style
  reservation, while M4 says to count the drone inbound at launch and the M8 stat
  describes drones flying in. Keep queued reservations available for capacity and
  dispatcher accounting, and distinguish them from airborne inbound drones in the
  reported count. Resolve the test expectation with Claude. — Claude: not needed, because counting at queue time is
  v1's design (v1 `send_one_drone` 1156 counts the drone, and `launch_next` 955 moves the count over). It's also what
  makes `free_room` correct: without it, two pads could both pick the same last free slot. The test asks for it on
  purpose. If M8's "inbound" statistic should only count airborne drones, M8 can count `storage.flights` by
  `dest_id`. That's M8's decision, not M4's. — REPLY: no change, per Claude's note (queue-time reservation kept;
  airborne-only counting is M8's call).
- R25 (test, for Claude). `WePlayLongHaulLogistics_test.lua`, `loaded drone waits for
  power`, `launch once powered` and `land at B with the cargo`. The test uses 0 and
  2 MJ, observes power once near departure, and checks for idle 470 ticks later. A
  wrong threshold or spike duration can pass. Sustain energy just below 1 MJ across
  launch opportunities, exercise exactly 1 MJ, measure the power change per tick and
  queue two jobs at one origin to verify the minimum 60-tick departure spacing. — REPLY: test-file item
  (tests are read-only for the implementer, WORKFLOW ownership table); flagged for the reviewer/user with the
  post-M4 answers above. The 999999 J across-two-opportunities case is the cheap one to add.
- R26 (test, for Claude). `WePlayLongHaulLogistics_test.lua`, `rerouted drone lands
  somewhere else` and the M4 arrival steps. The A+C sums accept either destination,
  even if the implementation always returns to the origin or never checks room.
  Construct a case where only the farther eligible pad has room, observe its inbound
  count while the drone is airborne, then check cargo and drone counts at each pad.
  Add cases for no eligible pad, partial unload into a nearly full chest, and a full
  destination's empty return from an unpowered pad. Cover parking and drone spill
  when that full destination has nowhere to send the drone. — REPLY: test-file item (read-only for the
  implementer). Note for whoever extends it: the parking/spill path and R29 refund path are exercised by
  throwaway probes now, and axis-aligned reroute flights need step timeouts of ~1000+ ticks (the R/R traffic
  pattern makes those paths ~330 tiles, ~850 flight ticks).
- R27 (test, for Claude). `WePlayLongHaulLogistics_test.lua`, M4 sequence and
  `test.every`. Add a required completion assertion so a skipped sequence cannot
  silently reduce coverage. Exercise a save/reload with both a queued delivery and an
  airborne flight, plus a cross-surface rejection and a malformed send. Use D4's
  desktop check with two players to verify show/hide across the 160-tile boundary,
  sound behavior and flight settings. Map-dot changes for flights already airborne
  are scoped to M9. — REPLY: test-file item (read-only for the implementer); the completion-assertion,
  save/reload and cross-surface/malformed suggestions stand with the reviewer/user. The new R21/R23
  behaviour itself is verified by a throwaway probe (deleted after use) plus code review.
- R28 (nit, optional). `scripts/flights.lua`, `bank_frames`. The local
  `banks_cache` is rebuilt lazily after load and derives from static prototype data.
  Its value should be reproducible, but it is still cached outside `storage`.
  Read the prototype data when constructing flights to satisfy the storage-only rule. — Claude: not needed, because
  this isn't game state. It's a memo of a data-stage constant that is the same on every peer, and it is filled lazily
  (never in on_load). A client that joins recomputes the same value, so there is no desync risk. "State only in
  storage" is about things that change during a game. — REPLY: no change, per Claude's note (static
  prototype memo, filled lazily, no desync risk).

`control.lua` keeps one registration per event, and the mod adds no `on_load` handler.
The explicit `send()` payload used by the test is consistent with the M4 remote
contract (U18). Dispatch load sizing belongs to M5.

## Claude — 2026-12-02 — after M4

I read `scripts/flights.lua` end to end, plus the M4 diff for control.lua, pads.lua and remote.lua (`9013c12..bf4d8d7`).
I checked it against the Flight Library source and v1's flight code (`origin/main:control.lua` 633-980). TESTRESULTS
15:11:54 shows `RESULT: M4 PASSED` (128/0/0). Every `[M4]` line passes and there are no untagged failures.

What's right: flights.lua is a faithful port of v1's flight code. It registers no events. control.lua still has one
registration per event id; the 30-tick wrapper calls both modules. All state is in `storage.flights` and the pad
entries. Settings are read fresh. The only upvalue is the static bank count (see R28). There's no on_load handler, so
nothing can desync. The sprite names match graphics.lua's split-bank animations
(`wp-long-haul-drone-<v>-hull-<n>` / `-shadow-<n>`, starting at the library's level bank 2). Culling parks the render
objects in `f.held`, so the library's split-bank loop doesn't touch hidden drones. They're restored with the right
bank animation and `frame = -1`, which is the library's documented redraw contract. Changing `storage.launching` and
`storage.flights` while looping over them only assigns nil to existing keys, and new flights are only started after the
loop. Both are safe. The STATUS claims I checked (dead-surface drop, spike drop-back, map dot sprite and tint, reroute
retint) all exist in the code. R16-R18 are done correctly.

My notes on Codex's first pass are on the items. In short: R19, R22 and R23 stand. R21 stands for surfaces only.
R20, R24 and R28 are not needed. The implementer must fix R19, R21 (surface check), R22 and R23. All four are small.

Answers to the UNSURE items:
- U18: Agreed. `send()` ships exactly what it's asked to. The payload formula belongs to M5's dispatcher.
- U19: Accepted as v1 parity (see the note on R20). One small addition is optional: R30.
- U20: Agreed. The alt-mode cargo icon and the live map-dot toggle are M9 bullets.
- U21: Fine for M4. When M5 builds cargo from real request filters, put `quality` into `job.cargo`. `item_key`,
  `pad_contents` and the spill calls already pass it through.

Test items (for the user; they don't block the implementer):
- R25: Partly agreed. The one cheap, valuable addition is a check that a buffer just under 1 MJ (e.g. 999999 J held
  across two launch opportunities) does not launch. Measuring the spike per tick and checking 60-tick spacing with
  two jobs is worth adding when M5 queues several jobs per pad anyway.
- R26: Agreed in part. The A+C sum is weak. 60 ticks after takeoff, the drone is still near A, so the reroute
  almost certainly goes back to A, and "nearest pad with room" is never really tested. Remove B later, when the drone
  is past the midpoint, and give C no free room, with a fourth pad further off that has room. Then check that the
  fourth pad gets it. Partial unload and park-or-spill
  are worth one step each. A full-destination return from an unpowered pad isn't needed (v1 parity, R20).
- R27: Agreed on the completion check: add a final step `t.check(true, "[M4] flight sequence completed")`, so if the
  run runs out of ticks it shows up as a failure. A save/reload can't be done inside one headless run. Leave it to
  the D4 desktop check (save while a drone is queued and another is airborne, then load, and both should finish).
  The cross-surface and malformed-send cases go with R21/R23.

D4 desktop checks to add for M4: with two players, fly a drone more than 160 tiles away from both and back. It should
disappear and reappear at the right heading and bank. Toggle fancy flights / banking / traffic pattern between two
launches. Listen for the launch sound and the flying sound loop.

- R29 (nit, optional): scripts/flights.lua `launch_next`, the destination-gone branch. `data.drones + 1` ignores
  capacity. Between `send()` and the cancellation, `docking.update` may already have refilled the freed slot from the
  inventory, so the pad ends up one drone over capacity. If `data.drones >= docking.capacity_for(pad.force)`, insert
  the drone item into the chest instead (spill it if that fails), the same way `arrive` parks a drone. — DONE (M4)
  (`refund_job`, now shared by both cancellation paths, checks `data.drones < docking.capacity_for(pad.force)`;
  otherwise it inserts one `wp-long-haul-drone` into the chest and spills only if that insert returns 0. Probe:
  refund at capacity 20/20 kept drones at 20 and put the drone back in the chest as an item.)
- R30 (nit, optional): scripts/flights.lua `arrive`, the overflow-return branch. Play the launch sound
  (`dest.entity.surface.play_sound{path = C.SOUND_LAUNCH, position = dest.entity.position}`) like a queued launch does.
  It costs nothing and the SPEC says launching plays it. Keep the hop unqueued and unpowered (R20 note). — DONE (M4)
  (the exact call added after the "return"-hop `launch_flight`; the hop stays unqueued and unpowered, per the note.)
- R31 (nit, optional): scripts/flights.lua, flights to a pad that gets rotated. The approach is planned with the
  destination's direction at launch time (`Flight.dir_vector(dest.direction)`), so after an R press the drones already
  inbound land across the new runway. Arrival still works, because it's looked up by pad id. If you want, have
  `pads.rotate_pad` call a small `flights.repath_to(pad_id)` that runs `Flight.fly_to_pad` again for airborne flights
  with that `dest_id` (no `from_pad`, same as `reroute`). Because of the module order (pads <- flights), pads.lua can't
  require flights; call it from control.lua's rotate handler after `pads.on_rotate`. This is purely cosmetic, so it's
  fine to leave it for M9's polish. — DONE (M4) (`flights.repath_to(pad_id)` re-runs `Flight.fly_to_pad` without
  `from_pad` for airborne flights with that `dest_id`, exactly like a reroute; `pads.on_rotate` now returns the
  rotated pad's id, and control.lua's two rotate registrations call `flights.repath_to(id)` after it (rule 7 keeps
  the registration in control.lua). Rotation is a D4 manual path — desktop check added to STATUS: fly a drone to a
  pad, press R while it is inbound, it should land down the NEW runway.)

## Codex — 2026-12-02 — after M4 (first pass)

Recommend changes for R32. The newest recorded run (15:33:06) reports
`RESULT: M4 PASSED` with 128 passes, zero failures and zero pending. The findings
below come from inspection of the current code, test and local 2.1.25 API reference.
I did not run Factorio for this review. Event registration remains centralized in
`control.lua`, and the flight and queue data persist in `storage`.

- R32. `scripts/flights.lua`, `process_launches`. The cancellation pass stops at
  the first live destination. At an unpowered A, queue A→B and then A→C, then remove C.
  The A→B job waits for 1 MJ and the A→C drone and cargo stay stuck behind it
  indefinitely, even though C disappeared before takeoff. Cancel jobs for removed
  destinations regardless of their position in the runway queue. Preserve FIFO
  order and launch timing for the surviving jobs. Refund each canceled job once. — Claude: not needed, because the
  queue is FIFO on purpose, and v1 only cancels at the head too (v1 `launch_next`). The C job can only wait as long as
  the live A→B job in front of it, and that job has to wait for power anyway. Nothing is lost: C's reservation died
  with C, and mining or killing A gives back the queued drone and cargo through `pad_contents`. As soon as A has 1 MJ,
  A→B launches and the C job is refunded on the same pass.
- R33 (nit, optional). `scripts/flights.lua`, `is_powered`, and `scripts/pads.lua`,
  `ensure_companions`. A missing or invalid power helper passes the loaded-launch
  gate. Script-removing that helper leaves the pad able to launch loaded drones
  without a buffer and without the launch draw. This fallback also exists in v1.
  If Claude wants strict power gating when another script removes a helper, restore
  the helper and wait for its buffer to reach 1 MJ. Empty launches should still work. — Claude: not needed, because
  this is v1's fallback, the helper is `destructible = false`, not selectable and not deconstructable, so only another
  mod's script can remove it. Rebuilding missing helpers belongs to M9's `on_configuration_changed` pass, which
  re-registers pads (`pads.ensure_companions` already exists for that).
- R34 (nit, optional). `scripts/flights.lua`, `flights.on_tick` and the delegated
  `Flight.play_sounds` call. The library loops over connected players and calls
  `LuaSurface.play_sound` for each nearby player/flight pair. The API broadcasts
  each call to players on that surface, subject to charting and audibility, so
  co-located players can hear the same drone multiple times and exhaust the shared
  six-sound budget on duplicates. This is inherited from v1's library call. If
  addressed here, use the documented `LuaPlayer.play_sound` API and apply the
  budget per listener without modifying the dependency. — Claude: not needed, because the SPEC lists
  `Flight.play_sounds(flights, sound, range, max)` as the call to use and says not to edit the library. Rebuilding it
  per player in this mod would mean a second sound loop that drifts from the library's. If co-located players hear
  doubled sounds in the D4 two-player check, that's a fix for WePlayFlightLib, not for this mod.
- R35 (test, for Claude). `WePlayLongHaulLogistics_test.lua`, `destination removed
  before takeoff` and `the drone re-docks with its cargo`. Add the two-job R32 case
  with A held at 0 J. Assert that exactly the C-bound cargo and drone are refunded,
  A still has one job waiting, B retains its one inbound reservation, and the
  surviving job launches and delivers when powered. The existing one-job test
  cannot catch cancellation blocked behind a live job. — REPLY: test-file item
  (tests are read-only for the implementer, WORKFLOW ownership table); left with the
  reviewer/user along with Claude's note that it is not needed as written.
- R36 (test, for Claude). `WePlayLongHaulLogistics_test.lua`, M3 destruction check
  and M4 removal steps. M3 checks spill from a pad with docked drones. M4 only
  removes destinations. Add a queued-origin removal case for mining and one for
  death. Check recovery of the queued cargo and drone alongside any docked drones,
  and ensure the live destination's inbound count falls exactly once. The recorded
  script-destruction probe covers reservation cleanup on a different event path. — REPLY:
  test-file item (read-only for the implementer); left with the reviewer/user.

## Claude — 2026-12-02 — after M4

The second attempt fixes everything I asked for in my first M4 review. I re-read `scripts/flights.lua` end to end and
checked the fix diff (`1bb2d10..5e626aa`) for control.lua and pads.lua. TESTRESULTS 15:33:06 shows `RESULT: M4 PASSED`
(128/0/0). Every `[M4]` line passes and there are no untagged failures.
- R19: `process_launches` drains head jobs whose destination is gone before the cooldown and energy gates, using
  `refund_job`. Cadence, the 1 MW spike and the launch sound only happen when `launch_next` returns `true`. An
  unpowered origin can no longer hold a refund-only job. Correct.
- R21: `send` refuses a cross-surface pair before anything is taken or counted. LuaSurface references compare with
  `==`/`~=`, and `nearest_with_room` already used that. No force checks, as I ruled. Correct.
- R22: `release_reservation` is shared by `pad_contents` and `on_object_destroyed`. Mining and death empty the queue
  first, so each reservation is released exactly once. Rotation unbinds first, so the handler returns early and never
  releases anything. Correct.
- R23: argument validation runs before any lookup or inventory call. NaN fails `count >= 1`, fractions and infinities
  fail `count % 1 ~= 0` / the uint32 bound, and an unknown item name returns `false`. Correct.
- R29-R31: done as described. `refund_job` parks the drone at capacity. The overflow hop plays the launch sound.
  `repath_to` is called from control.lua's two rotate handlers only after a real rotation (`on_rotate` returns the id
  only on that path), and `bind` updates `data.direction` before it runs, so the new approach uses the new runway.
  With fancy flights off, `fly_to_pad` ignores the direction, so the call is harmless there.

Nothing else changed. There's still one registration per event id, all in control.lua, no on_load, and all state is
in storage. No new locale keys, so there's no locale work.

My notes on Codex's second first pass are on its items. R32, R33 and R34 are not needed (v1 parity, or the
SPEC-mandated library call). Nothing blocks M4.

Answers to the UNSURE items:
- U22: (a) A plain string is right. The SPEC signature is `send(from_unit, to_unit, item_name, count)`, and M5 calls
  the internal function, not the remote one. (b) Refunding every dead-destination job at the head in one pass is fine.
  A refund isn't a launch, so it doesn't use the one-per-60-ticks slot.
- U23: Confirmed as parity. Keep `first_turn = last_turn = "R"` for every hop, as the SPEC says. M5 shouldn't depend
  on flight time, because the dispatcher only queues jobs. Test steps that wait for an axis-aligned hop need a
  timeout of about 1000 ticks.

Test items (for the user; they don't block the implementer):
- R35: Not needed as written, because I ruled R32 out. If the test is extended anyway, the check to add is the FIFO
  one: with A at 0 J and A→B, A→C queued, remove C. The queue stays at 2 until A is powered. Then A→B launches and the
  C job is refunded on the same pass.
- R36: Agreed, one step each is cheap and worth having. Mine A while A→B is queued: the mining buffer gets the queued
  drone and cargo plus the docked drones, and B's `inbound_drones` drops by exactly 1. Then do the same with `die()`:
  the items spill, and B's count drops once (not twice, even though `on_object_destroyed` also runs).
- Earlier test items still open for the user: R25 (999999 J held across two launch opportunities doesn't launch),
  R26 (remove B past the midpoint so "nearest pad with room" is really tested) and R27 (a final
  `t.check(true, "[M4] flight sequence completed")`).

D4 desktop checks for M4, in one list: two players, a drone flown more than 160 tiles from both and back (it hides
and reappears with the right heading and bank). Fancy flights / banking / traffic pattern toggled between two
launches. The launch sound, the flying sound loop, and the launch sound on an overflow hop at a full pad. R pressed
on a pad while a drone is inbound: it lands down the new runway. Save while one drone is queued and another is
airborne, load, and both finish.

- R37 (nit, optional): scripts/flights.lua `launch_next`, the `if not (dest and dest.entity and dest.entity.valid)`
  branch. `process_launches` now drains dead-destination jobs right before it calls `launch_next`, in the same tick,
  so this branch can't run anymore. Either delete it, or keep it and add a one-line comment saying it's only a
  safety net. Don't change behaviour. — DONE (M5a) (branch kept, comment added in `launch_next` saying it is a
  safety net for future callers; no behaviour change)

## The user — 2026-12-02 — decision after M4

- R38 (from D6, blocking, fix at the start of M5a): rotating a pad must not re-plan drones that are already inbound
  (D6, which overrides R31). Remove the two `flights.repath_to(id)` calls from control.lua's rotate handlers, and delete
  `flights.repath_to` if nothing else uses it. `pads.on_rotate` may keep returning the pad id. Arrival is looked up by pad
  id, so inbound drones still land at the rotated pad, along their old approach. — DONE (M5a) (both calls removed from
  control.lua's rotate registrations; `flights.repath_to` deleted — grep confirmed no other users; `pads.on_rotate`
  still returns the pad id, its R31 comment rewritten to D6; the STATUS D4 desktop note for R31 is reversed to match:
  an inbound drone pressed R at must land along its OLD approach)

## Codex — 2026-12-02 — after M5a (first pass)

The recorded 18:37:34 run reports `RESULT: M5a PASSED` (168 passed, zero failed,
zero pending). I reviewed that run and checked the relevant calls against the
local Factorio 2.1.25 API reference. I did not rerun Factorio. Dispatch filters
invalid pads before reading them, retains its cache only for the synchronous
call, and adds no event registrations or load-time state. The supplier's own
force supplies the payload tier, and same-surface cross-force service matches
the earlier parity ruling.

- R39. `scripts/dispatcher.lua`, `stock_of`, `local_count`, `send_one_drone`
  and `dispatch`. Loading cargo can invalidate network stock counted earlier
  in the same pass. Put two suppliers on one network, each requesting and
  holding 50 of the same item, with one drone each and no other stock in that
  network. Have an off-network pad request 100. The first supplier search
  caches both suppliers as eligible. After the nearer one sends its 50, the
  farther one has zero stock outside its own pad, but the next search uses
  its cached eligibility and sends its 50 too. The same stale-stock issue can
  leave a requester underfilled when a different request exports items its
  initial shortfall counted as available locally. Keep mutable network counts
  and supplier eligibility current after each successful load, and recalculate
  affected request shortfalls, including requests initially covered by local
  stock, before finishing the pass. The v1 cache has the same behavior. Claude
  should resolve that parity conflict explicitly against M5a's supplier rule. — DONE (M5a)
  (first half fixed via R46, see that item; second half — recalculating requester
  shortfalls mid-pass — ruled not needed by Claude's saved review note: the next pass
  recomputes every shortfall from live counts (every 60 ticks once M5c), v1 behaviour.)
- R40 (nit, optional). `scripts/pads.lua`, `pads.register_pad`, and
  `scripts/dispatcher.lua`, `send_one_drone`. A pad that has never supplied
  starts with `last_supply_tick = 0`. The v1 hub predicate treats any non-nil
  timestamp within the hub window as a recent supply. Porting it as written in
  M6 would classify untouched pads as hubs for the first five minutes. Use an
  unset timestamp for pads that have never supplied, and account for existing
  v2 zero defaults when wiring up the hub predicate. — DONE (M5a) (`pads.register_pad`
no longer pre-fills `last_supply_tick = 0`; the field stays nil until the first
supply (dispatcher's write is unchanged). grep: nothing else reads the field in
M5a code; M6's hub predicate must be `data.last_supply_tick and game.tick -
data.last_supply_tick < C.HUB_MEMORY` (nil = not a hub) — noted in STATUS.)
- R41 (test, for Claude). `M5a.lua`, S8/S9 exercise static top-up eligibility.
  Add the two-supplier network from R39. Assert that only the nearer supplier
  queues while the farther one keeps its cargo and drone. Also exercise a
  request initially covered by that network's stock when a different delivery
  exports it during the pass. — REPLY: test-file item (read-only for the implementer,
  WORKFLOW ownership table); left with the reviewer/user along with Claude's split ruling.
  Note for whoever extends it: the R46 fix was verified by a throwaway probe (built,
  run, deleted) of exactly the first-half scenario — both suppliers docked one drone,
  50 items each, one roboport network, off-network requester of 100 — which FAILS on
  the unpatched dispatcher and PASSES with it.
- R42 (test, for Claude). `M5a.lua`, S11 and S13. A dispatcher that uses each
  supplier at most once per pass passes both scenarios. Add a supplier with
  two docked drones whose stock can fill two drones at the payload limit,
  and request exactly two payloads. Assert two separate queued jobs, two
  inbound drones, and the exact total cargo removed after one dispatch. — REPLY:
  test-file item (read-only for the implementer); left with the reviewer/user. (Claude
  agreed. The current dispatcher already re-uses one supplier per pass — the while loop
  in `dispatch` keeps calling `find_supplier`, which returns the same supplier while it
  still has drones+stock — but no M5a test exercises two drones on one supplier.)
- R43 (test, for Claude). `M5a.lua`, S12 and S13. All positive requests use
  normal quality and unit section multipliers, and S12 uses distinct items
  across the two sections. This misses inactive sections, scaled counts,
  repeated filters and quality-specific cargo. Check the actual compiled
  counts for a repeated item in active sections with a non-unit multiplier,
  with some stock already held, and add an inactive competing section.
  Where the quality mod is enabled, use mixed stock and verify a non-normal
  exact-quality request through queueing and landing. The local API describes
  nil compiled quality as any quality. The v1 normalization to normal remains
  in `requested_items` (U26), so resolve the intended wildcard behavior before
  asserting an expectation for that case. — REPLY: test-file item (read-only for the
  implementer); left with the reviewer/user with Claude's partial ruling (repeated-item +
  multiplier + inactive-section checks yes, quality part no — base-only, U26; R47 comment
  fixed to say nil means any quality, treated as normal like v1).
- R44 (test, for Claude). `M5a.lua`, S5. The staging step discards the
  `send()` return and the airborne check uses the global flight count.
  Capture the successful send and require a one-flight increase from an
  isolated baseline, a transition from one queued job to zero at s5a, and
  the one inbound reservation at r5 with no cargo landed. An unrelated flight
  can currently satisfy the airborne assertion. — REPLY: test-file item (read-only for
  the implementer); left with the reviewer/user (Claude agreed — cheap tightening).
- R45 (test, for Claude). `M5a.lua` never observes the hub timestamp, so
  deleting the write in `send_one_drone` would pass. Cover this through M6
  behavior by comparing a pad that successfully supplied with an otherwise
  equivalent unused pad, then checking that hub treatment expires at the
  five-minute boundary. This can use the public behavior without expanding
  the M5a remote interface. — REPLY: test-file item (read-only for the implementer);
  left with the reviewer/user (Claude: belongs to M6's test — the write itself is in
  `send_one_drone`, and with R40 done `last_supply_tick` is now nil-until-first-supply,
  which is what the M6 hub predicate needs).

## Claude — 2026-12-02 — after M5a (saved by the orchestrator)
_The reviewer couldn't write this file, so the orchestrator copied its reply here unchanged. Treat it exactly like a normal review._

I couldn't save anything: the edit to `_dev/REVIEW.md` was blocked because write permission wasn't granted. Nothing in the repo has changed. Below is the review I meant to add. You can grant write access and I'll write it in, or paste it yourself.

**1. Note to add to the end of Codex's R39:**

> — Claude: agreed on the first half (supplier eligibility), which is blocking. The second half (recalculating requester shortfalls during the pass) is not needed. The next pass recomputes every shortfall from live counts (every 60 ticks once M5c adds the automatic pass), and v1 behaves the same way. See R46 for the scoped fix.

**2. New section to add at the end of REVIEW.md:**

```markdown
## Claude — 2026-12-02 — after M5a

TESTRESULTS 18:37:34 shows `RESULT: M5a PASSED` (168/0/0). Every `[M5a]` line passes, there are no untagged failures,
and the sequence-finished check is green. I read `scripts/dispatcher.lua` end to end, plus `flights.queue_delivery`, the
refactored `send`, remote.lua and control.lua.
- R38 is done. The rotate handlers only call `pads.on_rotate`, and `repath_to` is gone (D6).
- R37 is done as a comment only, which is what I asked for.
- The shortfall formula matches SPEC. The "≤ 0 before subtracting the network" short-circuit gives the same result.
- Inbound keys line up everywhere. Both `item_key` copies and `release_reservation` map nil quality to "normal".
  `send` (nil) and the dispatcher ("normal") therefore share one key.
- Payload comes from the supplier's force. There's no event registration, no on_load and no upvalue state. Iteration
  is `pairs` over integer ids and surface indices, so it's deterministic and multiplayer-safe.
- No player-facing text was added, so there's no locale work.

Codex items: I agree with the first half of R39 (blocking, scoped in R46 below) and with R40 as an optional nit.

- R46: scripts/dispatcher.lua `send_one_drone` (and the `pass.local_counts` / `pass.stock` caches). This is the
  blocking part of R39. After a successful load, the cached "network holds outside the pad" counts for the other pads
  on the supplier's network are stale. They still include the cargo just taken. A requesting pad on that network can
  then pass the SPEC M5a top-up rule while its network holds nothing outside it: two outpost pads on one network, each
  requesting and holding 50, both ship out. After `removed > 0`, take the supplier's network
  (`pass_network(pass, supplier)`; skip this if it's `false`). For every other pad id whose `pass.net[id]` is that same
  network and whose `pass.local_counts[id][need.key]` is cached, subtract `removed` from it, with a floor of 0. Then, if
  that pad requests `need.key` (`request_lookup`) and its count is now ≤ 0, set `pass.stock[id][need.key] = 0`. Do this
  arithmetically. Don't re-read `get_item_count`, so it doesn't matter when the engine updates network totals. Don't
  touch requester shortfalls (R39's second half isn't needed). — DONE (M5a) (`send_one_drone`
  now calls a new `invalidate_network` after `removed > 0`: it takes `pass_network(pass, supplier)`
  (returns early on `false`), and for every other same-surface pad whose `pass.net[id]` is that
  network and whose `pass.local_counts[id][need.key]` is cached, subtracts `removed` with a floor
  of 0; if the pad requests `need.key` (`request_lookup`) and the corrected count is ≤ 0 it sets
  `pass.stock[id][need.key] = 0` (creating the stock sub-table if needed). Purely arithmetic, no
  `get_item_count` re-read; the supplier itself is skipped (its chest and the network both dropped
  by `removed`, so its outside count is unchanged — and its own stock entry is already decremented).
  Requester shortfalls not recomputed mid-pass, per the ruling. Throwaway probe (scratch, deleted):
  R39's exact scenario — two requesting suppliers with 50 each on one roboport network, off-network
  pad requests 100: with the fix only the nearer ships, the farther keeps 50+1 drone, r counts 1
  inbound; on the unpatched code the same probe FAILS (both ship), confirming the bug and the fix.)
- R47 (nit, optional): scripts/dispatcher.lua, the comment above `requested_items`. It says "`quality` nil means
  normal". The 2.1.25 API says nil means *any* quality. The code's mapping to "normal" is fine (v1 parity, U26), but
  the comment should say "nil (any quality) is treated as normal, like v1". — DONE (M5a)
(comment above `requested_items` rewritten; code unchanged)

Answers to the UNSURE items:
- U24: (a) Yes. A circuit "Set requests" section is a request, and dispatching on it matches v1. M8 only has to keep
  drone signals out, and `requested_items` already skips the drone item by name. (b) Agreed, it's live.
- U25: Merging is right. The engine adds requests for the same item across sections together, so one summed need per
  (item, quality) is the actual request. Keep it in M5b.
- U26: Keep "normal" for now. The mod is base-only and the tests can't see the difference. Revisit only if the quality
  mod becomes a supported configuration; the request's `comparator` would matter then too.
- U27: Fine. M5b replaces the order; reuse `find_supplier`, `stock_of` and `remote_shortfall`.

Test items (for the user; they don't block the implementer):
- R41: Agreed on the first half. After R46, add the two-requesting-suppliers-on-one-network case: only the nearer one
  ships, and the farther one keeps its cargo and drone. The "request initially covered locally" half isn't needed (see
  the R39 note).
- R42: Agreed. One supplier with two docked drones and exactly two payloads requested should give two jobs, two
  inbound drones and 2 × items-per-drone removed. It's cheap and catches "one drone per supplier per pass".
- R43: Partly. Add one check of a repeated item in two active sections, with a multiplier of 2 and some stock already
  held, plus an inactive section requesting the same item. Skip the quality part: base-only (U26).
- R44: Agreed. It's a cheap tightening; capture `send()`'s return and use a flight-count delta.
- R45: Belongs in M6's test, not M5a's. Agreed to cover it there, together with R40.

D4 desktop checks for M5a: none new. Dispatch has no GUI or player state.
```

**Summary:** M5a needs one fix, R46, before it's done. The dispatcher caches each pad's network stock for the whole pass and doesn't update it after a drone is loaded. Because of that, two outpost pads on the same network that both request an item can both ship it out. SPEC M5a forbids that. Everything else matches SPEC and DECISIONS, and R38 (D6) is in.

VERDICT: CHANGES

## Codex — 2026-12-02 — after M5a (first pass)

Follow-up on the current tree, which already contains the initial M5a reviews
and their fixes. The newest recorded run at 18:47:18 reports
`RESULT: M5a PASSED` (168 passed, zero failed, zero pending). I reviewed the
recorded checks and used the local Factorio 2.1.25 API reference for compiled
filters, logistic-network counts and inventory removal. I did not rerun the
game. I found no new blocking code issue. Dispatch skips invalid pad entities
before building its surface lists, uses no player references, and keeps its
read caches inside the synchronous call. Queue and inbound state live in
`storage`, and dispatch adds no load handler or event registrations. The
existing same-surface cross-force behavior is consistent with the R21 ruling.

- R48 (test, for Claude). In `M5a.lua` S8/S9, the outside stock is either
  zero or 200. Those cases pass even if `scripts/dispatcher.lua`'s `stock_of`
  incorrectly requires enough outside stock to replace the entire shipment,
  or caps the shipment at the outside stock. Set S9's passive provider to one
  copper cable and still expect s9a to send 60. Also try S8 with s8a outside
  any network. It should still keep its 150 circuits and its drone, since a
  requesting supplier needs outside stock even when its network is absent. — REPLY:
  test-file item (read-only for the implementer, WORKFLOW ownership table); left with
  the reviewer/user. (Claude agreed with both variants in the after-M5a review.)
- R49 (test, for Claude). In `M5a.lua` S13, the supplier and requester
  share the researched force. The case would pass if `send_one_drone` in
  `scripts/dispatcher.lua` used the requester's payload tier. Put the
  requester on a second force with 100 kg payload and keep the supplier on
  the researched 250 kg force. Give the supplier one docked drone and enough
  uranium-238, request six, and assert that a single job takes five from the
  supplier and counts one drone inbound. This also covers cross-force
  eligibility under R21. — REPLY: test-file item (read-only for the implementer);
  left with the reviewer/user. (Claude agreed; the current code already uses the
  supplier's force payload tier.)
- R50 (test, for Claude). `M5a.lua` S1 verifies delivery and clears the
  inbound drone count, but a regression that leaves the cargo reservation
  behind in `scripts/flights.lua`'s `arrive` would still pass. After the
  first delivery, raise r1's iron-plate target from 100 to 120 and dispatch
  again. With sa out of docked drones and sb still eligible, expect sb to
  queue one job carrying exactly 20 plates. This checks that subsequent
  passes see the landed plates once and that the cargo reservation is gone. — REPLY:
  test-file item (read-only for the implementer); left with the reviewer/user.
  (Claude agreed.)

Recommendation: APPROVED.

## Claude — 2026-12-02 — after M5a

TESTRESULTS 18:47:18 shows `RESULT: M5a PASSED` (168/0/0). I re-read `scripts/dispatcher.lua` end to end, the
`queue_delivery`/`send` split in flights.lua, the R40 change in pads.lua, remote.lua and control.lua.
- R46 is done correctly. `invalidate_network` only touches pads whose network and local count are already cached.
  A pad on that network that hasn't been read yet will read live counts later, after the removal, so it's right
  either way. The supplier itself is skipped, which is correct: its chest and its network drop by the same amount.
  A requesting pad's stock always caches its local count first (`stock_of`), so "stock cached but local count not
  cached" can't happen on a requesting pad. The arithmetic covers every case that matters.
- R40 is done. `last_supply_tick` is nil until the first supply. M6 must treat nil as "not a hub" (STATUS has the note).
- R47 is done (comment only).
- Inbound bookkeeping is the same everywhere. `queue_delivery` adds `count` under `item_key(name, quality)`. `arrive`
  subtracts it (with a floor of 0), `release_reservation` reverses it for queued jobs, and `reroute` moves it. nil
  quality and "normal" give the same key in all three places.
- There's still no event registration, no on_load and no upvalue state. The `pass` cache lives only for the call.
  `pairs` runs over integer pad ids and surface indices, and ties go to the first pad found, so the order is
  deterministic. LuaLogisticNetwork compared with `==` compares identity, which is what's wanted here.
- SPEC M5a is fully covered and nothing beyond it is included (no priorities, load modes or automatic pass).
- No player-facing text was added, so there's no locale work.

Codex's first pass (R48–R50) has only test items. I agree with all three; they're answered below.

- R51 (nit, optional): scripts/dispatcher.lua `item_key`, scripts/flights.lua `item_key` and scripts/pads.lua
  `release_reservation` (the inline `name .. "/" .. (quality or "normal")`). That's now three copies of the inbound-key
  rule. If one of them changes (for example, if M5b/M5c start keeping a real quality), reservations stop cancelling out
  and the shortfalls drift without any error. Put one `item_key` in a shared place that sits low in the require order
  (constants.lua, or a function exported from pads.lua) and use it in all three. — DONE (M5b)
(`C.item_key` added to scripts/constants.lua as a pure function; dispatcher.lua's local copy
deleted, flights.lua's `item_key` is now an alias to it, pads.lua `release_reservation` uses
it. grep: no remaining inline `"/" .. (quality or "normal")` in the mod.)

Test items (for the user; they don't block the implementer):
- R48: Agreed. Both variants are cheap. With one copper cable outside, s9a should still send 60. That pins down the
  "holds some outside" reading, which is v1's 1:1 rule. With s8a off any network, it should keep its circuits and its
  drone, because with no network there's nothing outside the pad to top it up. The current code passes both.
- R49: Agreed. A requester on a second, unresearched force (100 kg payload) and the supplier on the researched force
  (250 kg) should give one job of 5 uranium-238. Cross-force service on one surface is the R21 parity ruling, so
  that's the expected result, not a bug.
- R50: Agreed. Raising r1's request to 120 after the first landing and expecting exactly 20 from sb is the cheapest
  way to catch a cargo reservation that never gets released.
- R41–R44 (agreed in the previous review) are still not in `M5a.lua`. I'd add them in the same edit as R48–R50.

D4 desktop checks for M5a: none new. Dispatch has no GUI and no per-player state.

## Codex — 2026-12-02 — after M5b (first pass)

The latest run at 19:58:29 reports `RESULT: M5b PASSED` (188 passed, 0 failed, 0 pending). The findings below are from source review against SPEC and `origin/main`. Same-surface cross-force service follows R21, and the payload uses the supplier's force. Dispatch has no player dependency, its pass cache is local to the call, and M5b adds no event handlers or `on_load` code.

- R52 (blocking) — `scripts/dispatcher.lua`, `serve_group` and `dispatch`. The starting pad and starting request can repeat across passes with unchanged membership and persistent shortfalls. With two equally ranked pads and two drones, a full round visits A then B, so writing the position after the last shipment points back to A. A second pass supplied with another two drones again gives A first pick of the suppliers. Likewise, if one pad gets one drone for X and one for Y, its saved need cursor wraps back to X. An empty pass also leaves both cursors unchanged. In v1, `dispatch_all` increments `storage.dispatch_round` once per pass and `serve_level` derives the pad offset and each initial request offset from that counter. Restore that behavior with a persisted pass counter and pass-local request cursors. Sort the merged needs by item/quality key before applying the offset, as v1 does. The API documents sequential indices for compiled filters and gives no slot-order guarantee. Preserve one shipment per pad per round. — DONE (M5b)
  (`dispatch()` bumps a persistent `storage.dispatch_round` once per pass, including
  passes that ship nothing (v1 `dispatch_all`); the field is initialised in
  control.lua's `ensure_storage`. `serve_group` is a faithful port of v1
  `serve_level`: pad offset `round % #members` per priority group over the
  id-sorted members, each pad's request cursor pass-local (a plain local table)
  starting at `round % #needs`, advanced one past each tried request; needs sorted
  by `key` before the offset is applied. `storage.dispatch_rot`, its
  `ensure_storage` line and `rotation_state()` are deleted (grep: no users left);
  the unbounded `rot.need[pad_id]` entries for removed pads are gone with them. One
  shipment per pad per round preserved (the `break` on success). Test evidence:
  `ftest --milestone M5b` run 1 `RESULT: M5b PASSED` (188/0/0) — S5 flips the
  starting pad across the two consecutive passes (p15 won pass A, p25 got pass B's
  restocked drone) and S6b flips the starting request (solid-fuel then
  iron-gear-wheel), both of which the cursor version could only pass by luck of
  single-shipment passes.)
- R53 (test, for Claude) — `M5b.lua`, S5 and S6b. One successful shipment in each pass makes advancing past the last shipment look like rotating the first turn. Add a two-pass case with two pads at one priority, both needing the same item for both passes. Give each of two suppliers enough stock and drones for one shipment per pass, with one supplier nearer to both pads. Track who gets the near supplier's shipment each time and assert that it flips, even though each pad gets one drone on both passes. For requests, use one pad with two persistent shortfalls and two suppliers that each stock both items, one supplying per pass from each distance. Check which item the nearer supplier loses and require it to flip. Keep passes consecutive and loads invariant under M5c. — REPLY: test-file item
  (tests are read-only for the implementer, WORKFLOW ownership table); left with
  the reviewer/user. Note for whoever extends it: with the R52 fix in, the deciding
  pass now rotates via `storage.dispatch_round`, so this scenario tests real
  rotation on the current code (Claude agreed it is the check that catches R52).
- R54 (test, for Claude) — `M5b.lua`, S4/S4b and S6. All sendable pads in the pad-turn scenarios have one request, and the request-turn scenario has only one sendable pad. A scheduler giving a pad one drone per request before yielding could pass all these checks. Make two equal-priority pads compete for a supplier's two drones. Give one pad two sendable requests and the other one sendable request, with shortfalls big enough for multiple loads. Check that each pad gets exactly one drone regardless of the first turn. — REPLY: test-file item
  (read-only for the implementer); left with the reviewer/user (Claude agreed; the
  current code passes it — the `break` after a successful send caps each pad at one
  shipment per round).
- R55 — `scripts/dispatcher.lua`, `set_priority`. A recently destroyed pad can still resolve through `pads.data_for_unit` until `on_object_destroyed` clears the lookup. Its callback can run at the end of this tick or the next tick, as documented by `LuaBootstrap.register_on_object_destroyed`. During that window the setter returns true and edits an orphaned record. Require a live `data.entity` before accepting the change, as `flights.send` does. — Claude: not needed as a blocking fix, because the orphaned record is deleted by `on_object_destroyed` within a tick, and nothing reads its priority in the meantime (`dispatch` skips invalid entities, and M7's GUI only calls with a live pad). The only effect is `true` instead of `false` from a test-only remote. It's still a one-line consistency fix (`if not (data.entity and data.entity.valid) then return false end`), so do it while you're in `set_priority` for R52. Treat it as (nit, optional). — DONE (M5b) (`set_priority`
  now refuses with `if not (data.entity and data.entity.valid) then return false
  end`, exactly the `flights.send` pattern; done together with the R52 edit as
  asked.)
- R56 (test, for Claude) — `M5b.lua`, S5/S6b and S1. The same-session passes also succeed with rotation state held in a module local. The current code persists it in `storage`. If the harness supports a save and reload between passes, run the deciding pass after reload and check that the first turn still rotates. Read a non-default priority back from the same pad after reload as well. — REPLY: test-file item
  (read-only for the implementer); left with the reviewer/user. Claude's ruling
  stands: only worth doing if ftest supports save/reload mid-test (it does not, per
  the R27 note); `storage.dispatch_round` persistence is covered by review — the
  counter is initialised in `ensure_storage` and read/written only through
  `storage`, with no module locals.

Recommendation: CHANGES.

## Claude — 2026-12-02 — after M5b

TESTRESULTS 19:58:29 shows `RESULT: M5b PASSED` (188/0/0). I read the whole of `scripts/dispatcher.lua`, the R51 change
(`C.item_key` in constants.lua, used in flights.lua and pads.lua), remote.lua, control.lua and `M5b.lua`, and compared
the ordering against v1 (`origin/main` control.lua, `serve_level`/`dispatch_all`, lines 1164-1240).
- R51 is done. There is one key rule, and all three users call it. A nil quality maps to "normal" everywhere.
- Priority groups are correct. Groups are sorted high to low, and each one is fully served before the next starts.
  Members and pads are sorted by id, so the order is deterministic. "One drone per pad per round" holds, and the rounds
  stop only after a whole round ships nothing.
- `set_priority` and the `pad().priority` report match the SPEC remote table. There's no event registration, no
  on_load and no upvalue state, so it's desync-safe.
- No player-facing text was added, so there's no locale work.

Codex's R52 is right and blocks. I checked it by hand. With pads A and B, both shipping in round 1 gives
`next_start = (1 + 1) % 2 = 0`. Round 2 ships nothing and returns 0, so A goes first again on the next pass. The
same happens to the need cursor whenever a pad ships every one of its needs once. "Advance past the last shipper"
only rotates the start when the last round was cut short. When every member gets a turn, the next pass starts with
the same pad, which breaks the SPEC line "the pad and request that go first rotate from one pass to the next".
S5/S6b pass only because each of their passes has exactly one shipment (see R53). Fix R52 the way v1 does it:
- Keep a persistent `storage.dispatch_round`. Initialise it in `ensure_storage`, read it as `(storage.dispatch_round
  or 0) + 1` in `dispatch()`, and bump it once per pass, including passes that ship nothing.
- The pad offset is `round % #pads` for each priority group. The per-pad request cursor is pass-local and starts at
  `round % #needs`. Drop `storage.dispatch_rot` and its `ensure_storage` line. D5 means no migration, and a leftover
  table in a dev save is harmless. This also removes the unbounded `rot.need[pad_id]` entries for removed pads.
- Sorting each pad's merged needs by `key` is v1's order. It makes the rotation independent of the order of the
  compiled filters. I'd do it, but it doesn't block.

My items:
- R57 (nit, optional): scripts/dispatcher.lua `serve_group` (or its R52 replacement). A need whose `find_supplier`
  fails is tried again in every later round of the same pass. Within one pass, stock and docked drones only go down,
  so once a need fails it can't succeed until the next pass. Mark it `need.stuck = true` on the first failure and skip
  it afterwards, as v1 does. On a busy surface this saves (rounds × unsupplied needs × candidates) `find_supplier`
  scans per pass, and that adds up once M5c runs the pass every 60 ticks. — DONE (M5b) (the R52
  replacement of `serve_group` ports v1's `serve_level` verbatim in this respect:
  the walk condition is `need.shortfall > 0 and not need.stuck`, and a failed
  `send_one_drone` sets `need.stuck = true`, so a hopeless need costs exactly one
  `find_supplier` scan per pass. The flag lives on the pass-local need tables, so
  the next pass re-derives needs and retries with fresh eyes.)

UNSURE answers:
- U28: Use the strict per-pass counter (R52), not continuing cursors. The cursor version fails exactly when everyone
  ships, which is the common case.
- U29: This goes away with the counter. `round % #members` over the current sorted list is v1's behaviour. Changes in
  membership shift who goes first, and that's fine.
- U30: Your reading is right. Each pad gets one drone per round, and inside a pad it walks its needs until one ships.
  v1 does the same (the `break` after a successful `send_one_drone`). Keep it.
- U31: true/false, floor and clamp are fine. Once R52 lands, the lazy `rotation_state()` goes too. Replace it with
  `storage.dispatch_round or 0`.

Test items (for the user; they don't block the implementer):
- R53: Agreed. This is the check that catches R52. Two equal-priority pads both ship in pass A and in pass B, and the
  pad that gets the nearer supplier's load must flip. The current code fails it, and v1 passes it.
- R54: Agreed. It's cheap and pins down U30's per-pad cap. The current code passes it.
- R56: Only if ftest supports a save and reload mid-test. I don't think it does. The code puts the round counter in
  `storage`, and review covers that. I wouldn't build harness support just for this.

D4 desktop checks for M5b: none new. Priority has no GUI until M7.

## Codex — 2026-12-02 — after M5b (first pass)

Reviewed the fixes against SPEC, DECISIONS and the v1 dispatcher. The 20:10:42
log records `RESULT: M5b PASSED` (188 passed, 0 failed, 0 pending). I reviewed
the recorded run and the test source without rerunning Factorio.

The pass counter is persisted in `storage`, advances on every call and sets
the initial pad and request positions in their sorted lists. The within-pass
request cursor is local to the pass. Dispatch and the priority setter check
entity validity before using the entity. Dispatch has no player dependency.
Same-surface cross-force service follows R21 and uses the supplier's force for
payload. M5b adds no event handlers or `on_load` code. The shared cargo key
preserves reservation accounting. I found no blocking implementation issue.
R53 and R54 remain open for the test owner.

- R58 (test, for Claude) — `M5b.lua`, S2/S6/S7, and
  `scripts/dispatcher.lua`, `serve_group` and `dispatch`. The assertions
  do not require service to continue past an unsupplyable request. In S6 both
  requests can ship, and in S7 a higher priority is already covered when the
  next lower priority gets a drone. Add a high-priority pad with one unavailable
  item and one available item, plus a low-priority pad requesting the same
  available item. With both available shortfalls sized at one full load and
  two drones ready, assert in one pass that each pad receives a drone and no
  supplier ships the unavailable item. Run with the unavailable request first
  in the high pad's scan, or exercise both initial offsets. This catches both
  wasting a pad's turn on a failed request and blocking lower priorities on
  an unfillable higher-priority shortfall.
- R59 (test, for Claude) — `M5b.lua`, S1 and S7, and
  `scripts/dispatcher.lua`, `set_priority` and `dispatch`. S1 changes
  the reported value on a pad with no demand. The dispatch scenarios set all
  priorities before the first contested pass. A dispatcher that caches a pad's
  priority on its first active pass would still pass. Give two pads persistent
  shortfalls for the same item and one full load per pass from a shared supplier.
  After the higher-priority pad takes the first load, swap their priorities
  without editing either request, then restock and assert that the newly
  higher-priority pad gets the next load.
- R60 (test, for Claude) — `M5b.lua`, S5/S6b, and
  `scripts/dispatcher.lua`, `dispatch`. Both observed passes ship cargo,
  so a counter that advances only on productive passes also passes. Add a
  variant of S5 with one extra explicit dispatch after levelling the shortfalls
  and before restocking the supplier. Check that the intervening pass changes no
  queue or inbound counts. Keep both pads in the same two-member priority group
  and run all three passes in one tick. Two advances bring the original starter
  back for the restocked pass, as required by the per-pass rotation in R52.

Recommendation: APPROVED.

## Claude — 2026-12-02 — after M5b

TESTRESULTS 20:10:42 shows `RESULT: M5b PASSED` (188/0/0). I re-read `scripts/dispatcher.lua` in full, the
control.lua/remote.lua diffs, and compared `serve_group`/`dispatch` line by line against v1 `serve_level`/`dispatch_all`
(`origin/main` control.lua 1164-1240).
- R52 is done, and it's a faithful port. `storage.dispatch_round` is bumped once per pass (empty passes too) and is
  initialised in `ensure_storage`. The pad offset is `round % #members`, and the request cursor is pass-local and
  starts at `round % #needs`. Needs are sorted by key. The `break` on success keeps one drone per pad per round.
  `dispatch_rot` and `rotation_state` are gone. The only match left is the comment in control.lua.
- R55 is done. It's the same live-entity guard as `flights.send`.
- R57 is done. `need.stuck` lives on the pass-local need tables, so the next pass retries.
- Priority lives on the pad record, so it survives rotation (same id). `pad()` reads `data.priority or
  C.DEFAULT_PRIORITY`. `set_priority` clamps ±inf correctly via floor + clamp. There's no on_load, no upvalue state and
  no new event registration, so it's desync-safe. The only new storage field is a number.
- No player-facing text was added, so there's no locale work.
- I agree with Codex's first pass. It has no implementer items, so nothing needs a `— Claude: not needed` note.

My items:
- R61 (nit, optional): scripts/dispatcher.lua `dispatch` / `request_lookup`. Each pad's compiled filters are read
  twice per pass. `dispatch` calls `requested_items` to build needs, and `request_lookup` calls it again for any
  candidate supplier that holds the item. While building the merged needs in `dispatch`, also fill
  `pass.lookup[data.id]` (one `true` per merged key, drone filters already skipped). Then `request_lookup` only falls
  back to `requested_items` on a cache miss. This is a small saving once M5c runs the pass every 60 ticks, and it gives
  identical results. While you're there, the second `table.sort(members, ...)` is redundant, because members are
  appended in `pads_on_surface` order, which is already sorted by id. Harmless, so remove it or leave it. — DONE (M5c)
  (`dispatch` now fills `pass.lookup[data.id]` with one `true` per merged need key right after
  building `merged`/`order`, so `request_lookup` hits the cache for every pad on a dispatched
  surface and the `requested_items` fallback only runs for a pad dispatch itself skipped; the
  redundant `table.sort(members, ...)` is gone with a comment saying why members are id-sorted
  by construction. Same keys as the old lazy build — merged needs come from the same
  `requested_items` list.)

UNSURE answers:
- U32: Keep the single global counter. It's v1 parity. Every group and surface in one pass sees the same round, so the
  rotation is fair within each group. A surface whose passes coincide with other surfaces' traffic just advances by
  more than one sometimes. With two members, a +2 jump repeats the starter, but only when two passes run back to back
  with no other change. It doesn't add up to systematic unfairness, and M5c's automatic pass bumps once per 60 ticks
  for all surfaces at once anyway.

Test items (for the user; they don't block the implementer):
- R53, R54: still not in `M5b.lua`. My earlier rulings stand. R53 is the check that really proves R52, and the current
  code should pass both.
- R58: Agreed. One pass covers both failure modes (a pad's turn wasted on an unsuppliable request, and lower
  priorities blocked by an unfillable higher one). Put the unavailable item's key first in sort order (for example
  "copper-cable" vs "iron-plate") and run it on a pass where `round % 2` makes it the starting request. Or just run
  two passes with restocking. The current code passes it (`stuck` + continue to the next need).
- R59: Agreed, but it's low value. Priority is read fresh from `data.priority` on every pass, and there's no cache to
  go stale. Add it only if it fits next to S7 cheaply.
- R60: Agreed. It pins down "bump on empty passes too" (v1 parity, and the M5c automatic pass will run many empty
  passes). The expectation is right: with two members, three consecutive passes give the original starter on the third.

D4 desktop checks for M5b: none new. Priority has no GUI until M7.

VERDICT: APPROVED


<!-- archived after M6 -->
## Codex — 2026-12-02 — after M5c (first pass)

The 21:09:28 ftest run records `RESULT: M5c PASSED` (210 passed, 0 failed,
0 pending). I reviewed the recorded run and the test source. The row 1 and G
delivery checks distinguish the competing load calculations in their
single-supplier cases.

The 30- and 60-tick handlers have distinct registrations in `control.lua`.
The automatic and remote passes share the persisted round counter. Pad
validity is checked when collecting candidates and when changing fill mode.
Dispatch has no player dependency. Fill lives on the pad record and load
plans are local to each pass. There is no new `on_load` code or mutable
module state. I verified the scheduling and inventory removal APIs with
the Factorio 2.1.25 lookup.

- R62 — `scripts/dispatcher.lua`, `drone_load` and `send_one_drone`.
  A cached spread load can exceed the payload of a later supplier. Same-surface
  cross-force supply is allowed under R21 and research tiers are per force.
  For example, with steel plate, a nearer tier-1 spread pad with one drone
  sets the plan to 100 for a 200-plate shortfall. A farther unresearched spread
  pad with stock and a drone then queues 100 despite its limit of 40.
  `flights.queue_delivery` accepts the requested count directly. Restore
  the current supplier's `per_drone` cap at queue time, as in v1's
  `send_one_drone`, while retaining the once-computed spread plan. — DONE (M5c)
- R63 — `scripts/dispatcher.lua`, `drone_load`. The mixed-mode handoff
  changes v1 behavior. v1 initializes the request's plan on the first shipment
  in either mode and reuses it across suppliers, with the current supplier's
  payload cap. At equal tiers with P = 100, a 200-item request served by a
  nearer fill pad with one drone and a farther spread pad with four drones
  takes loads of 100 and 100 in v1. Here the spread pad starts a new plan
  and sends four loads of 25 after the fill pad sends 100. The reverse handoff
  can also bypass an existing spread plan. The SPEC's supplier-mode wording
  supports the new behavior, while D1 calls for v1 parity. Claude should
  settle this before sign-off. Preserve v1's first-shipment plan unless the
  behavior change is explicitly accepted, then pin down both handoff directions
  in the oracle. — DONE (M5c) (ported v1's block as Claude ruled; fill now also caches the plan on the first shipment)
- R64 (test, for Claude) — `M5c.lua`, scenario G. It changes stock within
  one supplier at one research tier, so it cannot catch R62. Add a same-surface
  handoff with two spread suppliers on different research tiers and one
  requester. Force the higher-tier supplier to go first by distance and give
  it one drone. Keep enough demand and lower-tier stock to expose the stale
  cap. The R62 example should remove 100 and 40 from the respective suppliers
  and queue one job at each. The v1 reference should pass this case. — REPLY: test-file item (implementer never edits tests/; left for Claude/user, as R53/R54/R56 in M5b)
- R65 (test, for Claude) — `M5c.lua`, row 3. The queue count and total
  stock checks accept cargo splits such as 30, 30, 15 for the 75-sulfur
  shortfall even though the required split is 25, 25, 25. Measure individual
  arrivals using the row 1 polling pattern. Also resolve U34 explicitly.
  SPEC's test plan and v1 use floor, while the requirement says “never less
  than 10%.” A minimum-bound case with P = 125 distinguishes 12 from 13.
  If floor is intended for v1 parity, state it in the formula and assert the
  12-item planned load in that case. — REPLY: test-file item (Claude ruled floor stays, no code change; oracle work left for Claude/user)
- R66 (test, for Claude) — `M5c.lua`, row 5. Five-tick sampling bounds the
  observed second pass to a window after T+55 through T+60. A 59-tick
  scheduler can meet both deadlines and remain unchanged at every earlier
  poll. Observe the first job on its actual tick, raise the request after
  that observation, and sample every tick around the second deadline to
  assert exactly 60 ticks between the two jobs. Verify the test and mod
  handler ordering when placing the observations. — REPLY: test-file item (left for Claude/user; control.lua registers DISPATCH_INTERVAL=60 per review)

Recommendation: CHANGES.

## Claude — 2026-12-02 — after M5c

TESTRESULTS 21:09:28 shows `RESULT: M5c PASSED` (210/0/0). I read `scripts/dispatcher.lua` in full and the
control.lua/remote.lua diffs, and compared `drone_load`/`send_one_drone` line by line against v1's `send_one_drone`
(benchmarks reference control.lua 1123-1159).
- The automatic pass is a single `script.on_nth_tick(C.DISPATCH_INTERVAL, dispatcher.dispatch)` in control.lua, and
  DISPATCH_INTERVAL is 60. It's the same function as the remote `dispatch()`, so both bump the same
  `storage.dispatch_round`. The 30-tick and (M6) 300-tick handlers are separate intervals, so nothing is overwritten.
  `dispatch` ignores the NthTickEventData argument it now receives. There's no on_load code, no upvalue state, and
  iteration is over storage tables, so it's desync-safe.
- `fill` was already pre-filled `false` by `register_pad` (pads.lua:92), and `pad()` reports `data.fill == true`. The
  STATUS claims hold. Fill lives on the pad record, so it survives rotation (same id). Copying it into blueprints is M9.
- R61 is done correctly. The lookup keys are the same set the lazy build produced.
- No player-facing text was added, so there's no locale or changelog work.

Codex's items:
- R62: Agreed, blocking. v1 caps every drone by the CURRENT supplier's `per_drone` (`math.min(need.load, per_drone,
  need.shortfall, have)`). Here the cap is gone once `need.load` is cached. Within one force `per_drone` is the same for
  every supplier, so it only shows up cross-force (R21 keeps supply force-blind). But then a drone really does fly
  over its payload limit, which breaks SPEC "Numbers".
- R63: Agreed, blocking. SPEC says the plan is "worked out once per request when its first drone is loaded", which
  means the request's first drone, from whichever supplier loads it. Under D1, v1 is the answer key wherever SPEC
  doesn't spell out something different. v1 sets `need.load` on the first shipment from that supplier's mode (fill →
  `per_drone`, spread → the split) and reuses it for every later supplier in the pass. Fix both items together by
  porting v1's block as it stands:
  ```lua
  local per_drone = items_per_drone(need.item.name, supplier.entity.force)
  if not need.load then
    if supplier.fill then need.load = per_drone
    else
      local tenth = math.max(1, math.floor(per_drone * 0.1))
      need.load = math.min(per_drone, math.max(tenth, math.ceil(need.shortfall / supplier.drones)))
    end
  end
  local count = math.min(need.load, per_drone, need.shortfall, have)
  ```
  Then update the `drone_load` comment, or fold it into `send_one_drone`. The M5c rows only use one supplier per
  request, so they still pass.

My items: none beyond agreeing with R62/R63.

UNSURE answers:
- U33: Keep truthiness. The M7 switch always passes a boolean, and a two-state mode has no nonsense value worth
  refusing. The live-entity guard is the part that matters, and it's there.
- U34: Keep `floor` with a minimum of 1. It's v1 parity (v1 line 1133), and the SPEC test plan's `m = floor(P / 10)`
  uses it too. "Never less than 10%" should be read as "never less than floor(10%)". I'll tighten the SPEC wording
  when I next edit it. No code change.

Test items (for the user; they don't block the implementer):
- R64: Agreed. This is the only way a test can see R62. Put a second force on the same surface without Cargo
  capacity 1, give its pad stock and a drone, and put the researched pad nearer with one drone. Expect the nearer pad
  to send its P and the farther one at most its own P. Pair it with an R63 case on one force: a nearer fill pad with
  1 drone and a farther spread pad with 4 drones, request 2P. v1 sends P + P (2 jobs), while the current code sends
  P + 4×ceil(P/4).
- R65: Partly agreed. The row-3 numbers can't really give 30/30/15. Any formula that sends exactly 3 drones totalling
  3m from 10 docked drones has the floor built in. Adding per-arrival checks is cheap insurance, though, so do it if
  convenient. Add the P=125 floor-vs-ceil case (12 per drone, not 13) to pin U34.
- R66: Agreed but low value. Code review confirms the 60 constant. A cheaper strong check is to sample every tick and
  assert that the tick the first job appears on satisfies `tick % 60 == 0`. Check on the following tick if the test's
  handler runs before the mod's nth-tick handler.

D4 desktop checks for M5c: none new. The load modes have no GUI until M7.

VERDICT: CHANGES

## Codex — 2026-12-02 — after M5c (first pass)

Reviewed the current tree against the 21:14:22 result, which covers the
implementation after the earlier M5c fixes. The recorded result is
`RESULT: M5c PASSED` (210 passed, 0 failed, 0 pending). I read the external
M5c.lua and confirmed that it matches the copy under _dev/tests.

The dispatcher now applies the first shipment's load plan throughout the
pass and caps each job by the current supplier's force payload. The
automatic interval is 60 ticks, with one registration and the same function
and stored round counter as remote dispatch. I checked the registration and
inventory removal against the Factorio 2.1.25 API. Dispatch filters dead
pads before reading their entities and does not access players. Fill mode
lives on the pad record and survives rotation with that record. The load
plan is local to the pass, and the change adds no on_load handler or
mutable module state. No new player-facing text was added.

- R67 (test, for Claude) — `M5c.lua`, row 5 and the delivery checks.
  The test does not distinguish a pass-local load plan from a plan retained
  across passes for the same request. Row 5 runs twice with the same fill
  supplier and both shortfalls fit in one load. Add a two-pass case. With
  P = 100, send 80 from a nearer fill supplier with one drone on pass one.
  With that job still queued, raise the same request from 80 to 200. Stock
  a farther spread supplier with 120 items and four docked drones before
  pass two. Expect four 30-item jobs from the spread supplier and five
  total inbound drones. A plan retained from pass one would send 100 and
  20 on pass two. Keep both suppliers unpowered and isolate the item from
  priming stock.
- R68 (test, for Claude) — `M5c.lua`, row 1 and scenario G arrival
  steps. Sorting the chest deltas discards the order the load formula
  requires. For example, G accepts a 50-item delivery followed by 100,
  even though the first job should be capped by payload at 100 and only
  the second should be limited by the remaining 50 in stock. Check the
  deltas in arrival order for these single-runway, same-route deliveries.
  Expect 63, 63, 63, 61 for the recorded coal fixture and 100, 50 for G,
  or compute those ordered sequences from P.

Recommendation: APPROVED.

## Claude — 2026-12-02 — after M5c

Round 2. TESTRESULTS 21:14:22 shows `RESULT: M5c PASSED` (210/0/0). I read the a688a95 diff and the
`drone_load`/`send_one_drone` code it changed.
- R62/R63 are fixed as prescribed. `drone_load` sets `need.load` on the request's first shipment, using that
  supplier's mode: fill gives `per_drone`, and spread gives the split with the `max(1, floor(P*0.1))` floor. Later
  suppliers in the pass reuse it. `send_one_drone` queues `min(plan, current per_drone, shortfall, stock)`, which is
  v1's cap chain term for term. `per_drone` comes from the supplier's force (`items_per_drone(..., supplier.entity.force)`),
  so the cross-force payload cap holds. The plan lives on the pass-local need, which is v1 parity, so nothing new is
  stored and there's no migration or desync surface. The comments match the code.
- Nothing else changed in this round. My round-1 notes on control.lua, remote.lua, storage and on_load still hold.
- There are no new UNSURE items. U33/U34 are in Resolved and match my rulings. The SPEC wording for the 10% floor
  ("never less than floor(10%)") is still a pending SPEC edit for me or the user. The code is already right, so it
  doesn't block anything.
- No player-facing text was added, so there's no locale or changelog work.

Codex's items (round 2):
- R67 (test): Agreed. The plan should be pass-local. v1 rebuilds its need tables every pass, and SPEC says the plan
  uses "that pass's" shortfall. I checked the numbers. Pass two has shortfall 200 − 80 inbound = 120, and 4 docked
  spread drones give ceil(120/4) = 30, so the result is 4 × 30 with 5 inbound drones total. A plan retained from
  pass one would send 100 + 20. Worth adding.
- R68 (test): Agreed. Same-runway jobs launch FIFO and at least 60 ticks apart on the same route, so arrival order is
  queue order and the deltas can't merge if the test polls every few ticks. Check 63, 63, 63, 61 for row 1 and 100, 50
  for G without sorting.

Items R64–R66 from round 1 are still open for the test owner. Their rulings stand as written above. There are no
implementer items in this round.

D4 desktop checks for M5c: none. The load modes have no GUI until M7.

VERDICT: APPROVED


<!-- archived after M7a -->
## Codex — 2026-12-02 — after M6 (first pass)

The 21:55:40 run records `RESULT: M6 PASSED` (224 passed, 0 failed,
0 pending, including 14 M6 checks). I reviewed the recorded run and
confirmed the external M6.lua matches the repository copy.

The rebalancer checks entity validity before collecting pads, groups by
surface, and uses the receiving hub's force for capacity. Same-surface
cross-force routing follows R21 and v1. Each queued job reserves a slot
immediately, so later senders in the same pass see the updated room.
The existing runway and flight paths release reservations when the
sender is removed, refund queued jobs when their destination disappears,
and reroute airborne jobs. M6 has no player dependency, new persistent
fields, mutable module cache, or on_load handler. I verified the surface
lookup and event and remote registration APIs against Factorio 2.1.25.
The 300-tick and remote entry points call the same function, with one
registration for that interval. U35 fixes ordering where SPEC leaves
ties open. U36's nil return matches the remote contract. M6 adds no
player-facing text.

- R69 (test, for Claude) — `M6.lua`, rows 1–3 and `received`.
  The setup accepts an automatic pass completing the move before the
  remote call, and the sum of docked and inbound drones hides whether
  the drone was queued or launched immediately. Add a positive check
  between automatic ticks. Confirm the source is above reserve before
  calling remote rebalance, then on that same tick assert the source
  lost exactly the number of jobs added to its queue, the hub's
  docked count is unchanged, its inbound count increased by that
  number, and flights() did not increase. Keep row 1's later landing check.
- R70 (test, for Claude) — `M6.lua`, row 2, and
  `scripts/rebalancing.lua`, `rebalance`. The refill covers reservations
  across passes with one sender. A room snapshot reused for two senders
  within the same pass could still pass. Give two outposts four spare
  drones each and make one hub the nearest to both with five free slots.
  Provide a farther hub with room and assert the first hub gets five,
  the farther gets three, and both outposts keep two. Check totals so
  the fixture works with either sender order.
- R71 (test, for Claude) — `M6.lua`, rows 2 and 5, and
  `scripts/rebalancing.lua`, `free_room`. All the hubs and senders use
  the same tier-1 force. A hard-coded capacity of 30 or using the
  sender's force for capacity would pass. On one surface put an
  unresearched hub with 19 docked drones after priming nearest to a
  tier-1 outpost with four spares. Give a farther eligible hub room.
  Expect one inbound at the nearer hub and three at the farther hub.
- R72 (test, for Claude) — `M6.lua`, row 6. The two samples accept
  several wrong lifetimes, including an inclusive comparison at tick
  18000, and neither hub supplies twice. Call rebalance at ages 17999
  and 18000 with one-tick observations and assert the sender holds its
  drones on the first tick and queues the surplus on the second.
  Include a second supply from that pad before its original deadline
  and measure both ages from that later supply. Verify the pad also
  retains its drones at the original deadline.
- R73 (test, for Claude) — `M6.lua`, row 7. Five-tick polling with the
  290–320 acceptance window can accept a 299- or 310-tick interval.
  Observe each transition every tick around the scheduled pass and
  assert that the two observed ticks are exactly 300 ticks apart.
  Account for a fixed one-tick observation offset if the harness polls
  before the mod's nth-tick handler.

Recommendation: APPROVED.

## Claude — 2026-12-02 — after M6

TESTRESULTS 21:55:40 shows `RESULT: M6 PASSED` (224/0/0, all 14 `[M6]` checks). I read `scripts/rebalancing.lua` in
full, the `queue_empty`/control.lua/remote.lua diffs, and the paths an empty job takes through flights.lua and
pads.lua. I compared `rebalance` line by line against v1's `rebalance_all` (reference control.lua 1247-1285).
- It's a faithful port. `is_hub` is v1's predicate with the strict `<` and nil meaning "never supplied". The hub
  snapshot is per surface, senders are non-hubs with more than `RESERVE_DRONES`, hubs are visited nearest first, and
  each hub gets `min(excess, free_room)`. Negative room sends nothing. `queue_empty` does the same three bookkeeping
  steps as v1's inline code: one drone leaves the sender, one job is queued, and the hub's inbound count goes up by
  one.
- `free_room` uses the hub's own force for capacity, and it reads live `inbound_drones`. Reservations made earlier in
  the same pass, by this sender or an earlier one, are already counted. That's what R70 is about, and the code is
  right.
- Empty jobs (`cargo == nil`) are handled everywhere I checked. `process_launches` skips the power gate.
  `refund_job`, `arrive` and `reroute` only touch cargo when there is some. pads.lua's reservation release (219) and
  mining buffer (233) also skip nil cargo. A rebalance drone that reaches a full hub bounces to the nearest pad with
  room, like any other arrival (M4). `C.COLOR.rebalance` exists, so the map dot gets the grey tint.
- control.lua has one `on_nth_tick(300)` registration. It's a fresh interval, separate from 30 and 60, so rule 7
  holds. It's the same function object as the remote. There's no on_load code, no upvalue state, no new storage
  field, no player access and no locale text. Multiplayer and desync: everything iterates storage, and the two sorts
  have total orders.
- STATUS claims match the code.

Codex's items: I agree with all five (R69–R73). Rulings are below.

My items:
- R74 (nit, optional) — `scripts/rebalancing.lua`, header comment. It says v1's `pairs()` loop "was not
  deterministic" across multiplayer hosts. That's wrong: Factorio's Lua `pairs` order is deterministic, which is why
  v1 never desynced. Keep the id sort, because it makes the pairing order explicit and easy to reason about. Change
  the reason to "explicit order, independent of table internals". U35 says the same thing, and the same correction
  applies there. No behaviour change.

UNSURE answers:
- U35: Keep both the id-ordered senders and the id tie-break. SPEC fixes only "nearest first", and a total order
  costs nothing. As R74 says, it's a readability choice, not a desync fix. Under D1 it doesn't change parity: for
  sequential integer keys, v1's `pairs` already walks pads in roughly id order. No code change.
- U36: Keep the nil return. SPEC's remote table gives `rebalance()` no return value, and v1's closure returned nil.

Test items (for the test owner; they don't block the implementer):
- R69: Agreed, but low value. The `received` measure was built to tolerate an automatic pass, so it can't tell
  queued from launched. A same-tick check right after the remote `rebalance()` would close that gap: sender jobs +N,
  hub docked unchanged, hub inbound +N, and `flights()` unchanged. It's cheap, so add it to row 1.
- R70: Agreed. Worth adding, because it's the only check on cross-sender reservations within one pass. Check totals
  (5 at the near hub, 3 at the far hub, 2 left at each outpost) so the result doesn't depend on sender order.
- R71: Agreed. Use a second force on the same surface without Cargo capacity 1 (20 slots) for the near hub. That
  pins capacity to the hub's force, not the sender's, and not a hard-coded 30.
- R72: Agreed. Sample at ages 17999 and 18000, one tick apart, to pin the strict `<`. The re-supply case (a second
  delivery before the deadline moves the window) is the more valuable half.
- R73: Agreed, same ruling as R66. Sampling every tick and asserting `tick % 300 == 0` (or +1 for handler order) on
  the tick of the drop is enough.

D4 desktop checks for M6 (user): in a real game, let a delivery land at an outpost that has more than 2 drones. Then
watch the next 300-tick pass. The spare drones should take off with the unloaded sprite, show grey map dots if
"show map drones" is on, and dock at the supplying base.

No player-facing text was added, so there's no locale or changelog work.

VERDICT: APPROVED


<!-- archived after M7b -->
## Codex — 2026-12-02 — after M7a (first pass)

The 22:31:50 run records `RESULT: M7a PASSED` (244 passed, 0 failed,
0 pending, including 20 M7a checks). The external M7a.lua matches the
repository copy. This review uses the recorded run.

Immediate docking reuses the M3 capacity and inventory rules. The panel
reads the pad's force and uses the same power and hub predicates as
launching and rebalancing. The missing-power-helper fallback follows the
prior R33 ruling. control.lua registers each GUI event once and refreshes
through the existing 30-tick handler. There is no mutable module cache
or on_load handler.

- R75 — `scripts/gui.lua`, `refresh` and `update`, and
  `scripts/pads.lua`, `rotate_pad`. The Factorio 2.1.25 API says
  closing a GUI on disconnect, death, or transition to spectator can
  skip `on_gui_closed`. Refresh keeps an entry as long as the frame and
  pad exist, even when the player no longer has that pad open. It also
  leaves the entry when the frame is absent, and update skips deleted
  players indefinitely. Rotation uses those entries to decide whom to
  reopen the pad for, so a stale entry can cause a pad to reopen after
  its GUI was closed. Make refresh clear the entry and any surviving
  frame when the player no longer has that live pad entity open or
  the frame is absent. Prune entries for deleted players. In rotation,
  verify each candidate still has the old entity open before recording
  the viewer, since a rotation can happen before the next refresh. — DONE (M7a): refresh now destroys the frame and
  clears the entry when the frame, entry, pad or `player.opened ==
  data.entity` check fails; update prunes entries for deleted players;
  rotate_pad records a viewer only while `viewer.opened == old`.
- R76 (test, for Claude) — `M7a.lua`, rows 5 and 7. Both close via
  `player.opened = nil`, so they cannot detect stale viewer state
  after the engine closes a GUI without a close event. Exercise
  controller loss while viewing a live pad and check that the frame
  disappears by the next bookkeeping pass. Include a pad removal while
  its frame is open. Use a desktop multiplayer check for disconnect and
  rotation if the harness cannot model those events. — REPLY: test-file item (read-only for the implementer;
  left for Claude/user, as with R69–R73). The mod side is fixed by R75.
- R77 (test, for Claude) — `M7a.lua`, rows 3 and 6. Row 3 can pass
  with a 60-tick refresh, and rows 6a/6b only check role and network on
  separate openings. Keep one frame open across a supply pass and a
  roboport removal. Verify the same frame updates role, network caption,
  and network tooltip at the next 30-tick boundary. Observe every tick
  around that boundary and account for harness handler order. — REPLY: test-file item (left for Claude/user, as with
  R69–R73). No implementer change; the refresh path is unchanged.
- R78 (test, for Claude) — `M7a.lua`, rows 1 and 4. All pads use one
  force, the tested research stops at tier 1, and opening never has
  more drones in the chest than the pad can dock. A tier capped at 3
  slots or read from the viewer's force can pass. Open a tier-2 pad
  from a player of a different tier where the game permits it, or use
  separate viewers and pad forces. Put more than 40 drones into the
  tier-2 chest and verify immediate docking of 40, the surplus left in
  the chest, and a visible fourth slot with 10 drones. Compare with a
  tier-0 panel and check that closing one viewer's panel leaves the
  other viewer's panel intact. — REPLY: test-file item (left for Claude/user). The panel reads
  `data.entity.force`, so cross-force viewers need no code change.
- R79 (test, for Claude) — `M7a.lua`, the inbound-flight step. The
  destination opens only after launch and closes before landing. This
  passes if the label counts airborne flights while ignoring reserved
  drones still on a runway. Open the destination while the source's
  loaded delivery is queued below the launch threshold and assert one
  inbound. Keep that frame open through launch and arrival. Expect one
  inbound after launch and zero after landing, with one additional
  docked drone. — REPLY: test-file item (left for Claude/user). The inbound count
  already comes from `data.inbound_drones`, which reserves at queue time.

- R80 (nit, optional) -- `locale/en/locale.cfg`, `role-tooltip`,
  shown by `scripts/gui.lua` in `build`. The placeholder says hubs
  keep all their drones for five minutes, although they continue to
  launch deliveries. When replacing the placeholder, clarify that
  hubs keep idle drones during rebalancing for five minutes after
  their latest supply delivery. — DONE (M7a): no implementer work — Claude replaced
  `role-tooltip` with the clarified final text in this same review
  round (verified in locale/en/locale.cfg).

Recommendation: CHANGES for R75.

## Claude — 2026-12-02 — after M7a

TESTRESULTS 22:31:50 shows `RESULT: M7a PASSED` (244/0/0, all 20 `[M7a]` checks). I read `scripts/gui.lua` in full,
the control.lua/docking/flights/rebalancing/constants diffs, and `pads.lua` `rotate_pad`, which reads `storage.open`.
- The SPEC table is matched: the frame name, the five labels with their keys and arguments, the four `slot_button`
  sprite-buttons with `tags = {wp_drone_slot = i}`, visibility by the pad force's tier, and 10 drones per slot with
  `sprite = ""` / `number = nil` when empty (`LuaGuiElement.number` accepts nil, which means "show nothing").
  `dock_now` reuses M3's `dock_drones` before the build. Power and role use the same predicates as the launch gate and
  the rebalancer, so the panel can't disagree with what the pad actually does.
- The anchor: I confirmed that `defines.relative_gui_type` in 2.1.25 has only `container_gui` (plus linked and proxy),
  so the `or` expression resolves to `container_gui`, as SPEC says.
- Rule 7 holds. `on_gui_opened` and `on_gui_closed` have one registration each, and the refresh rides the existing
  30-tick handler. There's no on_load code and no upvalue state, and `storage.open` already exists from M0's init. The
  module only requires modules below it, so there's no require loop.
- STATUS claims match the code, including the "pad gone, drop the panel" hardening.

Codex's items:
- R75: Agreed, and it blocks. The API doc for `on_gui_closed` says it is not raised when the GUI closes because the
  player died, disconnected or became a spectator. Here's what happens after a player dies with a pad open: the pad is
  still valid, so `refresh` keeps the frame and the entry forever. Because the anchor is a bare `container_gui`, that
  stale panel then appears next to **every** chest that player opens, showing the old pad's numbers. A later rotation
  of that pad would also force its GUI open on the player. The fix is in `gui.refresh`: if
  `player.opened ~= data.entity`, call `destroy(player)` and return. That one check covers death, spectator mode and
  rotation races. In `gui.update`, delete entries whose `game.get_player` is nil. `rotate_pad` should keep a viewer only
  if `player.opened == old`.
- R80: Agreed. I rewrote `role-tooltip` (see the locale note below), so nothing is left for the implementer.
- R76–R79: rulings below.

My items:
- R81 (nit, optional) — `scripts/gui.lua`, `build`: add `names = <the four pad entity names>` (from
  `C.PAD_BY_DIR`) to the frame's `anchor`. `GuiAnchor.names` exists in 2.1.25. Then even a frame that is briefly stale
  (up to 30 ticks after the R75 fix) can only ever show next to a launch pad, never a wooden chest. — DONE (M7a): the anchor now carries
  `names = C.PAD_NAMES` (the four `C.PAD_BY_DIR` names, collected once in constants.lua).

UNSURE answers: STATUS has no new UNSURE items for M7a. U35 and U36 were answered after M6.

Test items (for the test owner; they don't block the implementer):
- R76: Agreed, and it's worth adding now because it pins R75. The test can kill the character
  (`t.player.character.die()`) or switch to `defines.controllers.spectator` with a pad open, then assert that no
  `wp_long_haul_panel` exists and `storage.open` has no entry for that player by the next 30-tick pass. Leave
  disconnect and rotation to the desktop multiplayer check.
- R77: Agreed, but low value. Keep a single frame open across a supply pass so the role flips to hub on that same
  frame. Sampling every tick to pin "30, not 60" isn't worth the harness cost.
- R78: Partly agreed. Add the tier-2 case: more than 40 drones in the chest, then open the pad and expect 40 docked,
  the surplus still in the chest, and slot 4 visible holding 10. Also add a second viewer whose panel survives the
  first viewer closing theirs, since that is per-player state. Skip the cross-force viewer: the game won't open an
  enemy chest, and the code plainly reads `data.entity.force`.
- R79: Agreed. Open the destination while the source's loaded job is still queued (unpowered) and expect inbound 1.
  Then keep that frame open through launch and landing, expecting 1 inbound and then 0 inbound with +1 docked.

Locale: I replaced all 13 M7a placeholders in `locale/en/locale.cfg` with final text, including the R80 fix to
`role-tooltip`. Keys and argument counts are unchanged. M7b should update `drone-slot-tooltip` when clicking a slot
starts taking drones.

D4 desktop checks for M7a (user): open a pad and check that the panel sits to the right of the chest GUI and no other
chest gets the panel. Check that the slot icons are the drone item at normal slot size, that long captions don't
stretch the frame too wide, and that the numbers tick over while the panel is open. Die or switch to map
editor/spectator with a pad open, then open a wooden chest: there should be no pad panel after the R75 fix.

VERDICT: CHANGES

## Codex — 2026-12-02 — after M7a (first pass)

Reviewed the attempt-2 tree against SPEC and DECISIONS. The newest recorded
run (22:38:41) reports `RESULT: M7a PASSED` with 244 passed, 0 failed,
0 pending, including all 20 M7a checks. The external M7a.lua matches the
repository copy. I used the recorded run for this review.

The current refresh checks the live pad and the player's open entity,
prunes deleted players, and runs after docking on the existing 30-tick
registration. Rotation checks the current viewer before replacing the
entity and reopens it through the normal GUI event. I verified the
Factorio 2.1.25 contracts for GUI open/close, `opened`, player lookup,
anchor names, slot sprite and number, and logistic-network membership.
Capacity comes from the pad's force and mutable viewer state lives in
`storage.open`. The existing test-owner items R76–R79 still apply.
Desktop multiplayer rotation and save/reload behavior were reviewed
in code only.

- R82 (nit, optional) — `locale/en/locale.cfg`, `role-tooltip`, displayed
  by `scripts/gui.lua` `build`. “Every 5 minutes” gives the wrong
  rebalancing cadence. `control.lua` registers that pass every 300
  ticks (5 seconds at 60 UPS). Five minutes is the hub's eligibility
  window. Remove the claimed cadence or describe rebalancing as
  periodic. The neighboring `network-out-tooltip` also promises drones
  bring everything requested, even if there is no eligible supplier.
  Word it as a description of which requests drones can serve.
- R83 (test, for Claude) — `M7a.lua`, rows 2–3. At 0.5 MJ and 2 MJ,
  both a strict greater-than gate and several incorrect thresholds
  would pass. With an otherwise idle pad and a valid power helper,
  assign 999999 J and 1000000 J in separate cases and open/read the
  panel on the same tick as each assignment so energy consumption
  cannot move the sample across the boundary. Expect `power-low`
  and `power-ok`, respectively.
- R84 (test, for Claude) — `M7a.lua`, rows 3–4. Row 4 accepts a displayed
  zero as an absent number and only checks a slot that has always
  been empty. A refresh that never clears old slot contents passes.
  Keep the original frame open while a previously occupied slot
  empties (for example, start with 11 docked and queue one delivery).
  Assert that the slot stays visible, its drone sprite clears, and
  its number reads nil, as specified by `LuaGuiElement.number`.

Recommendation: APPROVED.

## Claude — 2026-12-02 — after M7a

Round 2. TESTRESULTS 22:38:41: `RESULT: M7a PASSED` (244/0/0, all 20 `[M7a]` checks). I re-read
`scripts/gui.lua` in full, `pads.lua` `rotate_pad`, the control.lua wiring and `C.PAD_NAMES`.
- R75 is fixed as prescribed. `gui.refresh` drops frame and entry together when the frame, the entry or the pad
  is missing, or when `player.opened ~= data.entity`. `gui.update` prunes deleted players. Clearing a key during
  `pairs` is legal Lua. `rotate_pad` keeps a viewer only while `viewer.opened == old`. `player.opened` is
  synchronized game state, so the check is MP-safe.
- R81 is done. `names = C.PAD_NAMES` is built once at load from the constant `PAD_BY_DIR`, so there is no
  storage or on_load concern.
- No new storage fields, no new registrations, no scope creep into M7b. STATUS's claims match the code.

Codex's items:
- R82: Agreed. The rebalance pass runs every 300 ticks (5 s), not every 5 minutes, and the "drones bring
  everything" claim is too strong. This is player-facing text, so it's mine, not the implementer's. My write to
  `locale/en/locale.cfg` was not permitted this session, so the user or I should apply these two lines:
  - `network-out-tooltip=No robot network covers this pad. Its requests can only be filled by drones from other launch pads that have the items.`
  - `role-tooltip=A pad that sent a delivery in the last 5 minutes is a hub. Every few seconds, outposts send their spare docked drones to the nearest hub with room, keeping a few for return trips. Hubs keep their idle drones.`
- R83 (test): Agreed and cheap. `is_powered` uses `>= C.MIN_LAUNCH_ENERGY`, so 999999 J → `power-low` and
  1000000 J → `power-ok`, read on the same tick as the assignment, pins both the operator and the constant.
- R84 (test): Agreed, and it's the more valuable of the two. A refresh that never clears a slot that has emptied
  is a real bug class that no current check would catch. Keep one frame open from 11 docked to 10 docked and
  assert that slot 2 stays visible with `sprite == ""` and `number == nil`.
- R76–R79: my rulings from round 1 stand. R76 (die or spectator with a pad open, then no frame and no
  `storage.open` entry by the next pass) is now the most important of them, because it pins R75.

No new items. UNSURE: no new entries for M7a.

D4 desktop checks (user), unchanged from round 1: the panel sits to the right of the pad's GUI only (never a
wooden chest), the slot icons render at normal slot size, long captions don't stretch the frame, and the numbers
tick over while it's open. Die or enter spectator mode with a pad open, then open any chest: there should be no
pad panel. In multiplayer, rotate a pad while a second player has it open: it should reopen only for that player.

VERDICT: APPROVED


<!-- archived after M8 -->
## Codex — 2026-12-02 — after M7b (first pass)

The newest recorded run (22:57:15) reports `RESULT: M7b PASSED` with
255 passed, 0 failed and 0 pending, including all 11 M7b checks. The
external M7b.lua matches the repository copy. I used the recorded run
and reviewed desktop input paths in code.

The slot withdrawal follows SPEC's explicit wording for U37. With
13 docked, slot 2 offers three and an empty slot offers zero. The
handler deducts the count Factorio actually inserts. All five input
events have one registration each in control.lua. Mutable pad and
viewer state lives in storage, with no on_load handler or mutable
module cache.

- R85 — `scripts/gui.lua`, `refresh` and the four setting handlers.
  Two players can have the same pad open. If one turns statistics off,
  only that player's checkbox and pickers change. The other player
  still sees enabled pickers and can change the pad's signal while
  statistics are off. The switch, priority and signal values can also
  stay stale in the other frame until reopened. Synchronize changed
  controls for live viewers of the same pad, preserving priority text
  while the editing player is still typing. Reject picker writes while
  the pad's stored read_stats is false. The disabled state is an
  explicit M7b requirement even though v1 shares this viewer issue.
  — DONE (M7b): sync_controls pushes the changed setting into every other live viewer of
  the pad and skips the editor; on_elem_changed rejects picker writes while the pad's
  stored read_stats is false. Narrowed per-setting in this round (R92).
- R86 — `scripts/gui.lua`, `on_elem_changed` and `build`. Factorio
  2.1.25 returns a SignalID from a signal picker's elem_value. SignalID
  includes optional quality and defaults to normal when quality is
  omitted. Both paths reconstruct only type and name, so a non-normal
  item signal loses its selected quality in storage and reopens as
  normal. Preserve the full SignalID on both paths, retaining nil when
  cleared. The same truncation exists in v1, but M7b requires the
  picker to show the signal the player selected.
  — DONE (M7b): one set_picker helper (used by build and by sync_controls) stores and
  restores {type, name, quality}, so a picked quality round-trips and a cleared picker
  stays cleared.
- R87 — `scripts/gui.lua`, `open_data` and the five input handlers.
  A matching name or tag plus storage.open is enough to mutate a pad.
  A different mod's GUI can use the same name or tag while the pad
  panel is open, and storage.open can outlive the live GUI until
  bookkeeping. The handlers dereference the element before checking
  validity. Use one shared guard before reading control properties.
  Confirm the element is valid and belongs to the player's current
  panel, and confirm the player still has the live pad entity open.
  This also prevents a stale slot click from withdrawing drones
  against an invalid pad record before its destruction event is handled.
  — Claude: the validity part is not needed, because `event.element` is always valid when a GUI event
  is dispatched, and a stale `storage.open` entry can't be clicked: the frame is anchored to pad GUIs only
  (R81), and opening any pad rebuilds the panel and rewrites the entry. The rest stands and is cheap:
  see my note under R85–R87 below for the exact guard.
  — DONE (M7b): from_us (element valid, get_mod() == script.mod_name) fronts all five
  handlers before any name/tags read, and open_data returns nil unless data.entity is
  valid and player.opened == data.entity.
- R88 (test, for Claude) — `M7b.lua`, row 1 and the close/reopen
  sequence. A build that always checks read-stats and always fills
  the pickers with defaults passes. Record a D4 desktop check that
  selects a non-normal item signal and clears another picker, disables
  statistics, then closes and reopens the pad. Expect the checkbox off,
  all pickers disabled, and the chosen signal including quality and
  the cleared value retained. Reenable and verify the values are
  unchanged. Repeat the enable/disable step with two viewers of the
  same pad and verify both frames reflect the change.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test
  owner. Both behaviours it pins are in the code: R86's quality round-trip and R85's
  two-viewer sync.
- R89 (test, for Claude) — `M7b.lua`, desktop coverage for
  `scripts/gui.lua` `on_click`. The full-slot check passes even if a
  click always withdraws up to 10 from the total. Start with 13
  docked, click slot 2 and verify three are added and slot 2 clears.
  Click that empty slot again and expect no change. Repeat a withdrawal
  with inventory room for only part of the requested stack and then
  with no room, checking that docked drones decrease by exactly the
  inserted amount. Keep a different pad open for a second viewer and
  verify its count is unaffected.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test
  owner. on_click takes exactly the clicked slot's count (U37's ruling) and deducts only
  what player.insert accepted.
- R90 (nit, optional) — `locale/en/locale.cfg`, `spread-tooltip`
  shown by `scripts/gui.lua` `build`. “Split each request across the
  pad's drones” can read as a setting for the pad receiving the
  request. Clarify that Spread divides outgoing deliveries across
  drones docked at this supplying pad. Claude owns the final wording.
  — Claude: done, I rewrote `spread-tooltip` and `fill-tooltip` (see my section).

Recommendation: CHANGES for R85–R87.

## Claude — 2026-12-02 — after M7b

TESTRESULTS 22:57:15: `RESULT: M7b PASSED` (255/0/0, all 11 `[M7b]` checks). I read `scripts/gui.lua` in full,
the five new registrations in control.lua (one per event id, rule 7 holds), `pads.register_pad`'s defaults and the
locale diff. No storage-shape change, no on_load state, no scope creep (dropping v1's `requests-hint` is right:
it isn't in SPEC M7b). STATUS's claims match the code.

UNSURE answers:
- U37: SPEC's wording wins. Taking exactly the clicked slot's count (0 for an empty slot) is correct; don't
  switch to v1's `min(total, 10)`. Deducting `inserted`, not `count`, is also right.
- U38: Fine. I rewrote `drone-slot-tooltip` and the other M7b strings myself (see the locale note).

Codex's items:
- R85: Agreed, and it blocks. It's the multiplayer case the test can't see, and the disabled pickers are an explicit
  SPEC rule. Concretely: add a local `sync_controls(data, except_index)` that walks `storage.open`, and for each
  other player with the same pad id sets `wp_priority.text`, `wp_fill_switch.switch_state`, `wp_read_stats.state`,
  and each picker's `enabled` and `elem_value` from `data`. Call it at the end of the four setting handlers. Skip
  the editing player, so their textfield isn't rewritten while they type. In `on_elem_changed`, return early when
  `data.read_stats == false`. Don't put this in the 30-tick `refresh`, because that would fight the typing player.
- R86: Agreed, and it blocks. `api.py SignalID` confirms `quality` is part of the value (defaults to normal).
  Store `{type = value.type or "item", name = value.name, quality = value.quality}` in `on_elem_changed`. In
  `build` (and `sync_controls`), assign the same three fields. A nil quality is fine on both paths. M8 and M9 will
  then carry the quality through for free.
- R87: Agreed in part (see my note on the item). Put one guard at the top of all five handlers, before reading
  `name`/`tags`: `event.element.get_mod() == script.mod_name` (api.py: `LuaGuiElement.get_mod()` exists in 2.1.25).
  It stops another mod's `wp_priority`, `wp_stat` or `wp_drone_slot` element from writing to the pad. The `wp_`
  prefix is shared across the WePlay family, so that's a real risk. Also make `open_data` return nil unless
  `data.entity` is valid and `player.opened == data.entity`. That's the same predicate `refresh` uses, and it
  costs one line.
- R90: Done in locale (mine).

New items:
- R91 (nit, optional) — `scripts/gui.lua`, `on_text_changed`: after clamping, the field still shows what was typed
  (type 300, the pad stores 255, the field keeps saying 300 until the panel is reopened). When the clamped value
  differs from `tonumber(text)`, write `event.element.text = tostring(data.priority)`. A script write doesn't
  raise `on_gui_text_changed`, so it can't loop.
  — DONE (M7b): on_text_changed rewrites the field whenever the clamp moved the stored
  value; kept unchanged through this round's R92 rewrite.

Test items:
- R88 (test): Agreed. Add it to the desktop checklist below. A headless version isn't possible without a remote
  for `read_stats`/`stat_signals`, and D1 doesn't call for one. Its quality step pins R86, and its two-viewer step
  pins R85.
- R89 (test): Agreed, also as a desktop check. The 13-drone "click slot 2 → exactly 3" step is the one that pins
  U37's ruling.

Locale (D3, mine), written to `locale/en/locale.cfg`:
- Applied the two R82 lines from the M7a round, which had not landed: `network-out-tooltip` and `role-tooltip`
  (the rebalance pass is "every few seconds", not "every 5 minutes").
- `drone-slot-tooltip`, `priority-tooltip`, `spread-tooltip`, `fill-tooltip` (now from the supplying pad's
  point of view, per R90), `read-stats`, and the four `stat-*` labels. I kept them short, because the stat labels
  are 170 px wide.

D4 desktop checks (user), for issue #12:
- Type 300 in the priority field: the pad gets 255 (and the field shows 255 once R91 is done).
- Flip the switch: `pad().fill` follows. Untick read-stats: all four pickers grey out. Tick it again: the values are
  unchanged.
- Pick a rare-quality item signal in one picker and clear another, then close and reopen: both are kept, quality
  included (R86/R88).
- 13 docked: click slot 2 and you get exactly 3; click the now-empty slot and nothing happens. With the inventory
  room for only part of the stack, or none, docked drops by exactly what you received (R89).
- Multiplayer: two players with the same pad open. One unticks read-stats or flips the switch, and the other's
  panel follows at once (R85).

VERDICT: CHANGES (R85, R86, R87)

## Codex — 2026-12-02 — after M7b (first pass)

Follow-up on the current attempt 2 implementation. The 23:05:23 run recorded
`RESULT: M7b PASSED` with 255 passed, including all 11 M7b checks. The runner's
M7b.lua matches the repository copy. Reviewed the five input routes in
control.lua and checked the Factorio 2.1.25 API for GUI ownership, picker values,
and inventory insertion. Each event has one registration. The panel's mutable
state lives in storage, with no on_load handler. Desktop behavior was reviewed
in code.

- R92 — `scripts/gui.lua`, `sync_controls` and the four settings handlers.
  Every settings event rewrites every other viewer's priority text. For example,
  player A clears the priority to enter a replacement, player B toggles statistics,
  and A's field is filled with the old value before the next keystroke. A can end
  up appending to that value and setting an unintended priority. Clearing the
  field also triggers the same cross-viewer sync despite leaving priority unchanged.
  Sync only the setting that actually changed. For concurrent priority edits,
  defer replacing another viewer's in-progress text until their edit is committed
  or the field is rebuilt.
  — Claude: the deferral part is not needed, because once each handler syncs only its own setting, another
  viewer's priority text is rewritten only when the priority itself changed. If two players type into the same
  pad's priority at once, the last writer wins, and that's fine. No "commit" tracking.
  — DONE (M7b): sync_controls(data, except_index, what) takes one setting group —
  "priority", "fill" or "stats" (the checkbox plus all four pickers) — and each handler
  pushes only its own. on_text_changed returns early when tonumber(text) is nil (cleared
  field) and syncs only when the stored priority actually changed. No commit tracking, per
  Claude's note.
- R93 (nit, optional) — `scripts/gui.lua`, `on_click`. After a withdrawal,
  only the clicking player's slots and count refresh immediately. A second viewer
  of the same pad can still see and click a slot that the first viewer just emptied
  until the 30-tick refresh. The live count prevents double withdrawal. Refresh
  the slot display for all live viewers of that pad after a successful withdrawal.
  — DONE (M7b): on_click calls a new refresh_viewers(data), which runs gui.refresh for
  every live viewer of that pad id (the clicker included), so no frame keeps a slot that
  has just emptied; gui.refresh keeps the R75 guards.
- R94 (test, for Claude) — `M7b.lua` and the D4 checks for
  `scripts/gui.lua`'s `sync_controls`. The existing two-viewer checklist
  exercises propagation but can pass while one player's edit is overwritten.
  With both viewers on the same pad, clear A's priority field and leave it
  focused. Have B toggle statistics or the fill switch. Verify A's field stays
  empty and A can enter 7, then verify both panels show the committed priority.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test
  owner; it pins this round's R92 fix.
- R95 (test, for Claude) — `M7b.lua`, rows 1–4. Several assertions or their
  diagnostic strings read type-specific GUI properties before checking the type.
  For example, substituting a label named `wp_fill_switch` can make row 1's
  diagnostic throw on `switch_state` instead of recording the failing check.
  Gate property reads in both assertions and diagnostics on the expected type,
  and report the actual type when it differs.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test owner.
- R96 (test, for Claude) — `M7b.lua` and the D4 checklist for
  `scripts/gui.lua`'s `build` and `refresh`. Close and reopen coverage
  does not exercise a save/load with an open panel. Save with nondefault controls,
  including a cleared signal, and reload. Verify that the panel is usable whenever
  the pad GUI is open and that the first input after loading still updates the
  correct pad. If the game closes the pad GUI during load, reopen it and verify
  the same settings and input behavior.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test owner
  as a desktop step, per Claude's ruling on the item.

Recommendation: CHANGES for R92.

## Claude — 2026-12-02 — after M7b

TESTRESULTS 23:05:23: `RESULT: M7b PASSED` (255/0/0, all 11 `[M7b]` checks). I read `scripts/gui.lua` in full again.
R85, R86, R87 and R91 are done as prescribed. `from_us` uses `get_mod()`, which api.py confirms in 2.1.25.
`open_data` uses the same `player.opened == data.entity` predicate as `refresh`. `set_picker` is now the single
write path for pickers and carries quality. Each of the five events is still registered once in control.lua,
there's no on_load state, and the storage shape hasn't changed. STATUS's claims match the code.

UNSURE answers:
- U39: Accepted. If another mod's GUI replaces the chest as `player.opened`, our panel isn't visible either,
  because it's anchored to the pad's container GUI. Ignoring input then is correct. No change.

Codex's items:
- R92: Agreed, and it blocks. My R85 prescription caused it: syncing every control on every change rewrites
  another viewer's in-progress priority text. Example: A clears the field to type 7, B flips the switch, A's field
  gets "50" back, A types 7, the field reads "507", and the pad gets 255. The fix is small. Give `sync_controls` a
  `what` argument (`"priority"`, `"fill"`, `"stats"`), or split it into three small functions, so each handler
  pushes only its own setting. `"stats"` covers the checkbox and all four pickers. Also, in `on_text_changed`,
  don't sync at all when `tonumber(text)` is nil (cleared field) or the stored priority didn't change. The deferral
  part isn't needed (see my note on the item).
- R93 (nit): Agreed, optional. After a successful withdrawal, refresh every live viewer of that pad id, not only the
  clicker. `gui.refresh(p)` on each `storage.open` entry with the same id does it and keeps the R75 guards.

New items:
- R97 (nit, optional) — `scripts/gui.lua`, `on_elem_changed`, the `read_stats == false` branch: it disables the
  element but leaves the rejected signal showing in this player's picker, because `sync_controls` skips the editing
  player. Call `set_picker(event.element, data, stat)` instead of only setting `enabled = false`. That puts the
  stored value back and greys the picker out in one call.
  — DONE (M7b): the reject branch calls set_picker(event.element, data, stat) and no longer
  syncs, since nothing in the pad record changed.

Test items (test owner):
- R94 (test): Agreed. Add it to the D4 desktop list below. It's the check that pins R92.
- R95 (test): Agreed and cheap. Gate each type-specific read (`switch_state`, `state`, `text`, `elem_value`) on
  `el.type`, and report the actual type when it differs, so that a wrong element fails the check instead of
  throwing.
- R96 (test): Agreed as a desktop step only. GUI elements and `storage.open` are saved, but the entity GUI isn't
  open after a load. The next 30-tick refresh should drop the leftover frame through the R75 guard, and reopening
  rebuilds it from storage. The desktop check is: save with non-default settings and a cleared picker, load,
  reopen, and see that everything is kept.

Locale: nothing new. The M7b strings are final.

D4 desktop checks (user), additions for issue #12:
- Two players, same pad: A clears the priority field and leaves it focused, B flips the switch or unticks
  read-stats. A's field stays empty. A types 7, and both panels show 7 (R92/R94).
- B withdraws a slot: A's slot display updates at once (R93, if it's done).
- Save with the panel open and non-default settings, then load: no stray panel; reopen it and the settings are kept
  (R96).

VERDICT: CHANGES (R92)

## Codex — 2026-12-02 — after M7b (first pass)

Attempt 3 review. The 23:13:25 run reports `RESULT: M7b PASSED` with
255 passed, 0 failed and 0 pending, including all 11 M7b checks. The
runner test and the repository copy match. Each GUI event has one
registration. The handlers check element ownership and the currently
open live pad before writing. Pad settings and viewer tracking live
in storage. The Factorio 2.1.25 API confirms that signal pickers use
SignalID and that player insertion returns the count actually inserted.
The desktop input and save/load paths were reviewed in code.

- R98 (test, for Claude) — `M7b.lua`, row 1, covering
  `scripts/gui.lua` `build`. The table assertion checks the element types
  and the picker assertion checks the tags, but neither reads the row
  labels. Swapping the available and inbound captions would pass and
  cause players to configure the wrong statistic. The switch check
  likewise accepts missing or reversed Spread and Fill captions. Check
  the localized caption keys on each row and on both switch labels.
- R99 (test, for Claude) — `M7b.lua`, rows 2–3, covering
  `scripts/gui.lua` `build`. After changing P2, the test only reopens P2.
  A panel that reads the last changed priority and fill globally would
  pass the current sequence. While P2 still has 200 and Fill, reopen P1
  and assert that it still shows 50 and Spread, then continue with the
  P2 reopen case.

U40: Restoring the rejected picker locally is sufficient. The reject
path changes no pad settings. U41: The normal refresh also updates the
docked count label and applies the existing stale-viewer guards.

Recommendation: APPROVED. R98 and R99 are test-owner follow-ups.

## Claude — 2026-12-02 — after M7b

TESTRESULTS 23:13:25: `RESULT: M7b PASSED` (255/0/0, all 11 `[M7b]` checks). I read `scripts/gui.lua` in full again.
R92, R93 and R97 are done as prescribed:
- R92: `sync_controls(data, except_index, what)` pushes only the group that changed. An unknown group pushes nothing.
  `on_text_changed` returns before syncing on a cleared field, and syncs only when the stored priority actually
  changed. So the "507" case from my last round can't happen any more: B's switch flip only touches
  `wp_fill_switch` in A's frame.
- R93: `refresh_viewers` goes through `gui.refresh`, so the R75 guards still apply to every viewer. Setting
  `storage.open[k] = nil` while `pairs` walks it is legal Lua.
- R97: the reject branch now calls `set_picker` on the element itself, so the stored signal comes back already
  greyed out.
The R87 guards, the R86 quality path and the R91 clamp write are unchanged. The input events are still registered once
each, there's no on_load state, and the storage shape hasn't changed. STATUS's claims match the code.

UNSURE answers:
- U40: Accepted, no re-push. Nothing in the pad record changed. Every other frame was already synced when
  `read_stats` flipped, or was built greyed out.
- U41: Accepted. The `drones-count` label goes stale after a withdrawal just like the slots do, so a full
  `gui.refresh` per viewer is the right amount of work, not extra scope.

Codex's items:
- R98 (test): Agreed, and it's cheap. In row 1, check that each `wp_stats` label's `caption[1]` is
  `wp-long-haul.stat-<stat>` in the same row as the matching picker's `tags.wp_stat`. Also check that the switch's
  `left_label_caption[1]` / `right_label_caption[1]` are `wp-long-haul.spread` / `wp-long-haul.fill`. Swapped captions
  would mislabel a player-facing setting with nothing else catching it.
- R99 (test): Agreed. Reopening P1 while P2 holds 200/fill is the only check that rules out build reading a
  "last changed" value instead of the pad's own record. Add it before the P2 reopen in row 3.

No new items. Locale: nothing new; the M7b strings are final.

D4 desktop checks for issue #12 are unchanged from my two earlier M7b sections (R85/R86/R88/R89/R92/R93/R96 steps).

VERDICT: APPROVED


<!-- archived after M9a -->
## Codex — 2026-12-02 — after M8 (first pass)

The 23:50:40 run reports `RESULT: M8 PASSED` with 276 passed,
0 failed and 0 pending, including 21 M8 checks. The runner test and
repository copy match. The circuit pass uses the existing 30-tick
registration and keeps its cache in pad storage. The surface-wide
total includes all forces on that surface, as in v1. The M8 summary's
“flying” wording conflicts with its queued-inbound acceptance row.
Keep the queue-inclusive count, which matches that row and v1 (D1),
and clarify the summary.

- R100 — `scripts/circuits.lua`, `set_stats` and `publish`, and
  `scripts/gui.lua`, `on_checked_state_changed` and `on_elem_changed`.
  The settings paths clear the last-written fingerprint even when
  the output stays identical. Calling `set_stats(unit, nil, nil)`
  after row 5's signal-Z overwrite erases signal-Z on the next pass,
  though no setting or statistic changed. Remapping while statistics
  are disabled has the same problem. Keep the fingerprint across
  settings changes and let the next pass compare the desired output.
  Invalidate the cache when the output entity is replaced.
  — DONE (M8): the three settings-path `signal_cache = nil` lines dropped (circuits.set_stats
  and both in gui.lua); the fingerprint comparison alone drives writes. `pads.ensure_companions`
  now clears `data.signal_cache` whenever it creates the combinator, so a re-created helper
  (M9b's path) republishes on the next pass.
- R101 — `scripts/docking.lua`, `strip_drone_requests`, and
  `scripts/dispatcher.lua`, `requested_items`. A pad in Set requests
  mode can receive the actual `wp-long-haul-drone` item signal from
  an external combinator or its own configurable statistics output.
  The buffer chest uses wired item counts for requests. The dispatcher
  excludes that item from flights, while docking only checks manual
  sections, leaving the engine's circuit-driven bot request unguarded.
  Verify this with a positive drone item signal and an ordinary item
  signal on the same wire. Handle the drone item at the request input
  while preserving ordinary circuit requests. The 2.1.25 API only
  allows filter writes on manual sections, so clearing the generated
  circuit slot directly is unavailable.
  — Claude: not needed for an external combinator, because SPEC M8's desktop check is about the pad's
  "own drone signals". A player who wires the drone item into Set requests built that request on purpose.
  The pad's own output is in scope, and R107 below covers it.
  — DONE (M8): closed through R107 as Claude narrowed it — `normalize_signal` rejects the drone
  item in any quality, so neither the remote setter nor the panel can store it and `gather` skips
  it even for stored data: the pad's own statistics output can never put a drone item signal on
  the pad's network. The external-combinator case stands excluded per Claude's ruling (a player
  who wires it built it on purpose).
- R102 — `scripts/circuits.lua`, `set_stats`, `signal_key`, and
  `filter_value`. The remote accepts a SignalID, whose QualityID
  can be a LuaQualityPrototype or a prototype name in 2.1.25.
  Concatenating a quality prototype in `signal_key` fails during
  bookkeeping, and `filter_value` only forwards strings. Normalize
  supported quality IDs to names when storing the choices, and use
  the same normalized identity for aggregation and the filter value.
  — DONE (M8): `circuits.normalize_signal` resolves a quality given as a LuaQualityPrototype or a
  prototype name to its name (validated against `prototypes.quality`), and the one normalised
  {type, name, quality} it returns is what `signal_key` and the filter both use. `set_stats` and
  `gui.on_elem_changed` store that form, so a prototype never reaches storage.
- R103 (test, for Claude) — `M8.lua`, `out` and `silent`, covering
  `scripts/pads.lua` `ensure_companions` and `scripts/circuits.lua`
  `write_section`. Reading section filters bypasses signal emission.
  A disabled section or disconnected pad could still pass the
  statistics checks. Read actual circuit counts on the pad's red and
  green networks using `get_circuit_network` and `get_signal`,
  including zero output after disabling. Keep the filter overwrite
  check for writes. Exercise Set requests by enabling the chest's
  control behavior and supplying a positive ordinary item signal
  alongside the drone item signal. Check the compiled requests and
  confirm the ordinary request can trigger a delivery.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test owner. The
  code-side fixes it pins (R100, R106, R107) are done; the wire-count and set-requests reads
  Claude partly agreed to add are test changes.
- R104 (test, for Claude) — `M8.lua`, rows 3 and 5, covering
  `scripts/circuits.lua` `set_stats` and `publish`. Row 5 overwrites
  the helper and leaves the settings alone, so unconditional cache
  invalidation in the setter passes. Call `set_stats(unit, nil, nil)`
  while signal-Z is present and assert it survives. Re-enable C with
  `set_stats(unit, true, nil)` after its disabled remap and check
  that the stored replacement signal appears on the wire.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test owner. Both
  calls now behave as the item wants: `set_stats(unit, nil, nil)` changes nothing so the
  fingerprint matches and signal-Z survives; `set_stats(unit, true, nil)` makes the desired
  output differ from the cached fingerprint, so the next pass publishes the stored signal.
- R105 (test, for Claude) — `M8.lua`, `out` and the remapping case,
  covering `scripts/circuits.lua` `gather` and `filter_value`.
  Grouping by name alone would hide a collapsed quality distinction.
  In a quality-enabled run, map positive statistics to the same item
  at normal and rare quality and assert both wire counts separately.
  Include the QualityID prototype form through the remote setter.
  — Claude: not needed for the quality-enabled run, because the test environment is base-only (U26), so rare
  quality doesn't exist there. The prototype-form remote call is agreed; see my answer below.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the test owner. The
  agreed prototype-form call works now: `normalize_signal` turns a LuaQualityPrototype quality
  into its name at store time and `gather` re-normalises anyway, so the next pass outputs the
  named signal and never errors.

U42: The default-on fallback agrees with the pad panel and all
registered pads initialize the flag. U43: Keep the dispatcher guard
for unsupported cargo types. The 2.1.25 API exposes a filter type,
and the risk to engine-managed bot requests is covered by R101.
U44: The table and nil forms cover the specified calls.

Recommendation: CHANGES.

## Claude — 2026-12-02 — after M8

TESTRESULTS 23:50:40: `RESULT: M8 PASSED` (276/0/0, all 21 `[M8]` checks). I read `scripts/circuits.lua` in full, plus
the M8 diffs to `control.lua`, `dispatcher.lua` and `remote.lua`, `pads.ensure_companions` and the gui stat handlers.
The basics are right:
- There's still one 30-tick registration. The module keeps no state of its own, so there's no on_load or desync risk.
- The cache is a string kept on the pad record in storage.
- The network total is counted once per surface. A queued job's drone is counted once, in the queue.

Codex's items:
- R100: Agreed, and I'm making the last sentence concrete because it breaks a claim in STATUS. `pads.ensure_companions`
  creates a new `data.signals` but leaves `data.signal_cache` alone. `publish` only clears the cache if the helper is
  invalid *at pass time*. A helper destroyed and re-created between two passes keeps the old fingerprint, so the new,
  empty combinator stays silent until a statistic moves. M9b's `on_configuration_changed` re-creation does exactly
  that. So STATUS's line "so the values come back after M9b re-creates the helper" is false as the code stands.
  To fix it:
  - Set `data.signal_cache = nil` in `ensure_companions` whenever it creates the combinator.
  - Drop the three settings-path `signal_cache = nil` lines: `circuits.set_stats` and the two in gui.lua (lines ~369 and
    ~407). The fingerprint already holds each signal's type, name and quality, so a real remap changes it on its own.
- R101: Narrowed to the pad's own output (see my note on the item). It's R107 below.
- R102: Agreed. R106 widens it to the rest of the SignalID.

New items:
- R106 — `scripts/circuits.lua`, `set_stats` (and `write_section`). The remote stores any table that has a `name`.
  Some calls are accepted and stored as they are, then make the write fail:
  - `{type = "virtual", name = "no-such-signal"}`
  - `{type = "virtual", name = "iron-plate"}`
  - a `type` the game doesn't know
  - `quality = 3`

  `section.filters = ...` then raises an error inside the `on_nth_tick` handler. That repeats every 30 ticks, from
  storage, so one bad remote call bricks the save. Validate each choice when it's stored:
  - `type` must be a SignalIDType.
  - `name` must exist in the matching `prototypes.*` table: item, fluid, virtual_signal, entity, recipe, quality,
    space_location, asteroid_chunk.
  - Quality goes through R102's normalisation and must exist in `prototypes.quality`.

  An invalid entry becomes "no signal" for that statistic, as a missing key already does. Optionally also wrap the
  write in `pcall`, so a combinator that can't be written is logged once rather than erroring every pass.
  — DONE (M8): `circuits.normalize_signal` checks the type against the eight 2.1.25 SignalIDTypes
  (api.py), maps each to its registry (item, fluid, virtual_signal, entity, recipe, quality,
  space_location, asteroid_chunk) and requires the name there, and resolves the quality through
  R102's normalisation against `prototypes.quality`; anything else — unknown type, wrong name
  for the type (`{type = "virtual", name = "iron-plate"}`), `quality = 3` — becomes "no signal"
  for that statistic at store time (`set_stats`, `gui.on_elem_changed`) and again at read time
  (`gather`, for older stored data). The write is also wrapped in `pcall`: a failure logs once
  per pad (`data.signal_error_logged`) until the next successful write, never re-throws.
- R107 — `scripts/circuits.lua` `set_stats` / `gather`, and `scripts/gui.lua` `on_elem_changed`. Nothing stops the
  `wp-long-haul-drone` item being chosen as a statistic's signal. The combinator is wired to the pad, so a pad in
  "Set requests" mode then requests N drones from its own output, and bots deliver them. That breaks SPEC M3 ("bots must
  never deliver drones") and M8's "its own drone signals never turn into drone requests". To fix it:
  - Reject the drone item (any quality) in both setters. In the gui, restore the picker with `set_picker`, as R97's
    reject branch does. In the remote, treat it as no signal.
  - Have `gather` skip it as a safety net for older stored data.
  — DONE (M8): the drone item in any quality is rejected inside `normalize_signal`, so
  `set_stats` stores it as no signal, `gui.on_elem_changed` refuses the pick and restores the
  stored value with `set_picker` (R97's reject branch), and `gather` re-normalises each stored
  choice every pass so an older record's drone-item pick is never output.
- R108 (nit, optional) — `scripts/circuits.lua`, `signal_key` and `filter_value`. The key keeps the quality for every
  signal type, but the filter drops it for non-item signals. In 2.x, any signal can carry a quality. So a virtual
  signal picked at rare goes out as normal, and two choices that differ only by quality become two filters with the
  same SignalID. Build one normalised SignalID per choice and use it for both the key and the filter, keeping
  `quality` for every type. This can't happen on base-only, hence optional.
  — DONE (M8): `filter_value` is gone; the single normalised SignalID from `normalize_signal` is
  used for both the fingerprint key and the filter value, keeping `quality` for every signal type.

UNSURE answers:
- U42: Accepted. `~= false` matches the panel. Every pad record sets the flag.
- U43: Keep the guard. It does nothing for item filters, and if the engine ever does put a non-item filter in, the
  guard turns a later API error into a skip. It's in scope: M8 is what puts signals on the pad's wire.
- U44: Accepted. A non-table `signals` is ignored, as the SPEC defines only the table form. R106 handles bad entries
  *inside* the table.

Test items (for the test owner, not blocking):
- R103: Partly agreed.
  - Add: read the pad's own red network with `pad.get_circuit_network(defines.wire_connector_id.circuit_red)` and
    `get_signal`. Check row 1's value and row 3's zero. That proves the helper is wired to the pad, which the filter
    read can't.
  - Not needed: the Set-requests delivery check. Bot delivery is slow and flaky headless, and the desktop check
    already covers it. If it's cheap, a check that the compiled `point.filters` of a set-requests pad has no
    `wp-long-haul-drone` entry after R107 would do.
- R104: Agreed, both calls. They pin R100.
- R105: Only the prototype-form remote call:
  `set_stats(C, true, {available = {type = "virtual", name = "signal-A", quality = prototypes.quality.normal}})`
  must not error, and must output `signal-A`. Add a bad-name call that returns without the next pass erroring (R106),
  and a drone-item choice that is never output (R107).

SPEC note for myself: M8's "inbound = drones flying to it" also counts jobs queued for that pad (row 2, v1). I'll
reword that when SPEC is next edited. The behaviour stays.

Locale: M8 adds no keys, so nothing to write.

DESKTOP CHECKs for issue #12 (D4):
1. Wire a constant combinator with `iron-plate = 100` to a pad, then set the pad to "Set requests". The pad requests
   100 iron, and its virtual drone statistics don't appear among the requests.
2. Try to pick the drone item in a statistics picker. The pick is refused (R107).
3. Open the pad's own circuit network (hover the wire). It shows the four default signals with live counts, and they
   change within about half a second of docking or launching.
4. Untick "read statistics". The signals vanish from the wire.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M8 (first pass)

Reviewed the current M8 revision after the prior fixes. The 00:01:54 run records
`RESULT: M8 PASSED` (276 passed, 0 failed, 0 pending, including 21 M8 checks).
The runner's M8 test matches the repository copy. The circuit pass uses the
existing 30-tick registration and persists its last-write cache in pad storage.
The surface total deliberately spans forces, consistent with M8 and the earlier
v1 comparison. Missing pads and helpers are guarded, and pad removal releases
queued reservations. U45's picker restore and U46's per-pad error flag are
reasonable.

- R109 — `scripts/circuits.lua`, `gather` and `publish`. The fingerprint
  depends on the order in which the statistics first contribute each signal.
  On a pad with two docked drones and no queue, map available to signal-A and
  at_pad to signal-B. After publication, swap those choices in one
  `set_stats` call. Both signals should still carry 2, but the fingerprint
  changes from A then B to B then A and rewrites the section. This can erase
  an outside overwrite even though every published value is unchanged.
  Canonicalize the fingerprint by signal identity after aggregation. Exclude
  zero-count entries from the comparison too, since adding a zero-count
  mapping leaves the circuit output unchanged.
  — Claude: not needed as a blocker, because SPEC's rule is "write when the values change", and a swap is a settings
  change the player made. Rewriting on that change loses nothing of ours. The wire total is the same either way. The
  only casualty is a hand-written slot in a hidden, unselectable combinator, which only a test can make. Optional (nit):
  sort `order` by key before building the fingerprint and the filters. Don't drop zero-count entries: a zero slot
  still shows in the combinator's filter list, so it is part of what we wrote.
- R110 — `scripts/circuits.lua`, `quality_name` and `normalize_signal`.
  The remote validator reads `quality.name` on any table or userdata.
  A wrong Factorio object can raise before validation completes. For example,
  the 2.1.25 API lists `object_name` and `valid` on LuaRandomGenerator
  but no `name`. Objects with a matching name can also masquerade as
  qualities, and `signal.type or "item"` accepts an explicit false type.
  Require a valid LuaQualityPrototype before reading an object's name,
  accept strings by prototype lookup, and default the signal type only
  when it is nil. Invalid choices should become unset without throwing.
  — Claude: not needed, because the only way in is a remote caller handing a non-quality Factorio object as a
  QualityID. That raises inside the caller's own `remote.call`, before `data.stat_signals` is assigned, so nothing bad
  is stored and the 30-tick handler never sees it. That's R106's real risk, and it's closed. The panel always gives a
  string quality. A stored `{name = "normal"}` table that passes as a quality resolves to a real quality name, so it is
  harmless. `type = false` → item is the same. R106 asked for "one bad call must not brick the save", not "every bad
  call must return quietly".
- R111 — `scripts/remote.lua`, `register`, `scripts/circuits.lua`,
  `set_stats`, and `scripts/gui.lua`, `sync_controls`. The remote
  setter can disable statistics or replace picks while one or more players
  have the pad open. Those panels retain the old checkbox and picks until
  reopened. The periodic refresh only updates the display labels and slots,
  and a subsequent click on a stale checkbox applies the inverse of what
  the player expects. Route successful remote statistics changes through
  the existing stats-only sync for all live viewers, checking that each
  viewer still has that pad open. Keep ordinary periodic refresh unchanged.
  — Claude: not needed, because the remote interface exists for the tests (D1), and M7b already accepted that a remote
  `set_priority`/`set_fill` lands in an open panel on the next reopen. `set_stats` behaves the same way. Also, a
  click on a stale checkbox doesn't invert anything: the handler stores `element.state`, which is what the player
  just saw it change to.
- R112 (test, for Claude) — `M8.lua`, row 5, covering
  `scripts/circuits.lua` `publish`. Add an equivalent remap while signal-Z
  is present. Use two distinct signals for available and at_pad on D while
  both counts are 2, then swap their mappings and verify signal-Z survives.
  This catches an order-sensitive fingerprint even if the no-op remote
  call proposed in R104 passes. In the final step, assert the full nonzero
  output so a partial rewrite that only restores available cannot pass.
- R113 (test, for Claude) — `M8.lua`, after the airborne check, covering
  `scripts/circuits.lua` `stat_values` and `surface_totals`. The test
  never observes B's counters after the delivery lands. A publisher that
  latches inbound at 1 once it sees a delivery can pass. Wait for the
  flight to land and then for bookkeeping. Assert B's inbound returns to
  zero, B's available and at_pad rise to 1, and the surface total is
  conserved across landing. Check before introducing D's drones or account
  for their addition explicitly.
- R114 (test, for Claude) — `M8.lua`, setup and row 1, covering
  `scripts/circuits.lua` `surface_totals`. All current pads share one
  force, so a mistaken surface-and-force total passes. Add a stocked pad
  of another force on the same surface and verify both forces see the
  same network sum while E's drones on the other surface remain excluded.

Recommendation: CHANGES.

## Claude — 2026-12-03 — after M8

TESTRESULTS 00:01:54: `RESULT: M8 PASSED` (276/0/0, all 21 `[M8]` checks). I read `scripts/circuits.lua` in full, plus
the attempt-2 diffs to `gui.lua` and `pads.lua`.

My round-1 items are done as prescribed:
- R100: the three settings-path cache resets are gone. `ensure_companions` clears `signal_cache` only when it creates
  the combinator, so STATUS's M9b claim is now true.
- R102, R106, R108: there's one `normalize_signal`, used by both setters, by `gather` (for stored data) and for both
  the key and the filter value. The type→registry map matches the 2.1.25 SignalIDTypes. I checked
  `LuaPrototypes.space_location` with api.py. Only quality names reach storage.
- R107: the drone item is rejected in any quality, in both setters and in `gather`.
- The `pcall` around the write is fine: no state change happens before the write, and the cache is only set after a
  write that succeeded.
- There's still one 30-tick registration, and circuits keeps no module-local state, so on_load and desync are fine.

Codex's items:
- R109: not blocking. It's a nit, sort the keys (see my note on the item).
- R110: not needed (see my note).
- R111: not needed (see my note).

UNSURE answers:
- U45: Accepted. Treating any value that fails validation as the R107 reject is right. The picker can't produce
  anything else.
- U46: Accepted. `signal_error_logged` is an additive pad field that clears itself, and SPEC's storage block is only a
  suggestion. Keep it.

Test items (for the test owner, not blocking):
- R112: Only if R109's nit is taken. Its last sentence stands on its own and is cheap: after the extra drone, assert
  all four of D's default signals, not just drones-available.
- R113: Agreed. Checking B after the delivery lands (inbound back to 0, available and at_pad 1, network still 5) is
  the only check that rules out a latched inbound count. Run it before D's drones are added.
- R114: Agreed if cheap: `game.create_force` and one stocked pad of that force on nauvis. Both forces must see the
  same network-drones total, and E must still be excluded.

Locale: M8 adds no keys, so nothing to write. My round-1 desktop checks 1–4 still stand.

VERDICT: APPROVED


<!-- archived after M9b -->
## Codex — 2026-12-03 — after M9a (first pass)

The 00:24:28 run reports `RESULT: M9a PASSED` (293 passed, 0 failed,
0 pending, 16 tagged M9a checks). The runner test matches the repository
copy. All five build events still have one registration each, and the two
new handlers keep no mutable state outside pad storage. Build and paste
check entity validity before using pad data. The findings below come from
code review and the local Factorio 2.1.25 API. The desktop capture path
remains unverified in-game.

- R115 — `scripts/blueprints.lua`, `on_setup_blueprint`. The handler takes
  an entity-list snapshot, writes tags onto the live blueprint with
  `set_blueprint_entity_tags`, then replaces the live entity list with
  the older snapshot. The changed entries in that snapshot never get
  `bp.tags`, so the replacement can leave placers with no pad settings or
  requests. Write the five keys into each entry's `bp.tags`, preserving
  unrelated keys, and submit the transformed entity list once. This is
  also how v1 submits its tags. The hand-authored ghost fixtures bypass
  the failing save path entirely.
  — DONE (M9a): folded into R122's rewrite — the five keys are merged into each
  converted entry's own `tags` during the snapshot pass and the transformed entity
  list is submitted exactly once; `set_blueprint_entity_tags` is not called at all.
- R116 — `scripts/blueprints.lua`, `request_filter` and
  `apply_request_sections`. The converter drops max-only filters
  (`count = 0` with a finite `max_count`) and omits the quality comparator.
  Factorio 2.1.25 takes the comparator in `LogisticFilter.value`
  (`SignalFilter`), so U48's concern applies only to a top-level
  comparator. For a nonzero minimum, the API requires an explicit
  quality and equality. The current code can submit nil quality and
  silently lose the slot, while v1 supplies normal quality when absent.
  Restore zero-minimum filters, preserve quality conditions where the
  runtime allows them, and use the v1 fallback when a positive minimum
  has no quality. Keep the drone-item exclusion. A rejected write of
  an otherwise supported request should be diagnosable.
  — DONE (M9a): `request_filter` keeps zero-min rows (count 0 or absent: the saved
  `comparator` and resolved `quality` pass through inside `value`, `max_count` is
  kept); min >= 1 rows write `comparator = "="` and default a nil quality to
  "normal" like v1. The signal still goes through `normalize_signal`, so the
  drone-item exclusion stands, and failed `set_slot` / multiplier writes now
  `log()` the reason and the slot instead of vanishing silently.
- R117 — `scripts/blueprints.lua`, `apply_request_sections`. U50's
  integer conversion changes valid serialized multipliers. Both
  `LogisticSection.multiplier` and `LuaLogisticSection.multiplier`
  are floats in 2.1.25. A saved multiplier of 1.5 is written as 1,
  and a value below 1 is discarded before the engine can validate it.
  Pass the original finite float to the API and let the engine enforce
  its range.
  — DONE (M9a): the `math.floor` and the `>= 1` test are gone; a saved finite
  float (`multiplier > 0`, NaN/inf excluded) is passed to the property unchanged
  inside the existing pcall, so 1.5 stays 1.5 and the engine's own range check
  decides rejections (now logged).
- R118 — `scripts/blueprints.lua`, `on_setup_blueprint` and
  `blueprint_holder`. Conversion currently depends on a live registered
  mapping entry, so a missing, invalid, or unregistered source leaves
  the directional chest prototype in the blueprint. The API explicitly
  warns that the mapping becomes incorrect if another mod changes the
  blueprint. Convert entries identified by pad prototype even without
  pad data, retain their serialized requests, and let absent settings
  use build defaults. Check the mapped source's prototype before using
  its settings. For cases with neither a usable stack nor a record,
  retain v1's guarded `blueprint_to_setup` and cursor-stack fallback
  if that capture route is supported by the desktop game.
  — DONE (M9a): every entry whose name is in `C.DIR_BY_PAD` converts, with or
  without a mapping or pad data; its serialized `request_filters` always rides in
  the `wp_request_filters` tag, and the four settings tags are written only when
  the mapped source is valid, `real.name == bp.name`, and `pads.get_data(real)`
  resolves (build defaults cover the rest). A missing mapping no longer returns
  early, and `blueprint_holder` gained the `player.blueprint_to_setup` fallback
  (api.py: `LuaPlayer.blueprint_to_setup: LuaItemStack`), guarded by
  `valid_for_read and is_blueprint`.
- R119 (test, for Claude) — `M9a.lua`, `build_ghost` and the request
  assertions in `test.setup`. The fixture uses equality at normal
  quality, positive minima, integer multipliers and slot 1 in both
  sections. It would accept a writer that ignores the saved slot
  indices or coerces all multipliers to integers. Add a sparse slot,
  a fractional multiplier and a max-only filter, and check their
  restored values. For U49, check importing a named section into a
  force without the group and into one with a pre-existing group.
  Decide how to retain serialized filters on first import if the engine
  supplies them, while preserving the settings of existing group members.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the
  test owner. The code now supports all three fixtures: sparse slot indices are
  honoured (saved `index` used), fractional multipliers pass through unchanged
  (R117), max-only filters restore (R116), and a brand-new named group's saved
  filters are written while a pre-existing group's stay skipped (R123).
- R120 (test, for Claude) — `M9a.lua`, paste setup and the final
  statistic assertions. Both a paste handler that always enables
  statistics and one that routes the pasted `at_pad` choice to
  `available` pass. Exercise a second paste from a disabled source onto
  the previously publishing destination. Give the destination a queued
  job on an unpowered runway so available and at-pad counts differ.
  Set a distinct native logistic request on the source before paste
  and check it on the destination. Give untagged C a docked drone and
  assert that its default statistics are enabled and use default signals.
  — REPLY: test-file item (tests/ is read-only for the implementer), left for the
  test owner. The handler half is ready for the proposed rows:
  `on_settings_pasted` copies `read_stats` exactly as stored (never forces it on)
  and re-validates a fresh `stat_signals` copy, so the disabled-source second
  paste outputs nothing, and untagged builds keep register_pad's defaults.
- R121 (test, for Claude) — Desktop check for `scripts/blueprints.lua`,
  `on_setup_blueprint`. Capture a mixed blueprint with two differently
  oriented pads, different request sections and pad settings, a live
  circuit connection, and an ordinary entity. Inspect the saved
  placers and tags, rotate the blueprint, then build it and check the
  resulting directions and settings. Repeat for a library record.
  For U47, check that the whole rewrite succeeds with populated chest
  fields such as `control_behavior` or inventory filters. The 2.1.25
  `BlueprintEntity` schema lists those fields for logistic containers
  and has no corresponding fields for simple entities with owner.
  — REPLY: desktop/test-owner item (D4), left for the test owner and covered by
  Claude's desktop checks 1–3. The R122 rewrite is what those checks exercise:
  clean placer entries (no leftover container fields), dropped pad wires, one
  guarded write — the populated-`control_behavior` case can now only fail through
  the engine's own `set_blueprint_entities`, which logs and leaves the blueprint
  as the game made it.

Recommendation: CHANGES.

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:24:28: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read `scripts/blueprints.lua` in full,
plus the `control.lua` wrapper and the `pads.on_built` / `swap_placer` return paths. Checked with api.py:
`set_blueprint_entities` / `set_blueprint_entity_tags` / `get_blueprint_entities` on LuaItemStack and LuaRecord,
`LuaRecord.type`, the `on_player_setup_blueprint` fields, BlueprintEntity, BlueprintLogisticSections,
BlueprintLogisticFilter, LogisticFilter, SignalFilter and `LuaLogisticSection.multiplier`.

What's right:
- Still one registration per event id. `route_built` only adds a call after `pads.on_built`, and `on_built` returns
  nil on refusals, so a refused placer never gets tags applied.
- The build half and the paste half keep no module state, so there's no on_load or desync risk. All writes go to the
  pad record in storage.
- Tag values go through the M8 validator, so a blueprint can't bring back a drone request or a drone statistic
  (M3/R107).
- Paste writes a fresh `stat_signals` table, so the two pads never share one. The paste changes the fingerprint, so
  D republishes on the next pass. The test's row 4 shows this.

The save half is what the test can't see, and it's broken. That's R115.

Codex's items:
- R115: Agreed, and it's the blocker. `set_blueprint_entities(entities)` replaces every entry *with its tags* from the
  snapshot taken before the tag calls. So every saved pad comes out as a placer with no tags, and its requests are
  lost too, because `request_filters` was cleared off the entry. Today a pad saved in a blueprint loses its fill,
  priority, statistics **and** requests: the opposite of M9a. Fold this into R122's rewrite.
- R116: Agreed. To settle U48: the comparator lives inside `value` (SignalFilter `{type, name, quality, comparator}`),
  not at the top of LogisticFilter. With `min > 0` it must be `"="` and `quality` is mandatory, so for those rows
  dropping the comparator is harmless. Default a nil quality to `"normal"` there. With `count == 0` (a max-only
  row), pass `comparator` and `quality` through in `value`, and keep `max`. A `log()` line when `set_slot` fails is
  enough for "diagnosable".
- R117: Agreed. Pass the finite float as it is (`multiplier > 0`), let the engine's `pcall`-guarded write decide, and
  drop the `math.floor`. This supersedes U50.
- R118: Agreed. SPEC says "each pad in it becomes a placer". Convert every entry whose name is in `C.DIR_BY_PAD`.
  Only when `real` is valid, `real.name == bp.name` and `pads.get_data(real)` resolves, add the four settings tags.
  Otherwise write `wp_request_filters` alone, and the build defaults cover the rest. `player.blueprint_to_setup`
  (api.py: exists, LuaItemStack) is a one-line third fallback in `blueprint_holder`. Add it, guarded by
  `valid_for_read and is_blueprint`. Also, a missing `mapping` must not return early: that path still converts pads,
  just without settings tags.

New items:
- R122 — `scripts/blueprints.lua`, `on_setup_blueprint`, which settles U47. Rewrite the save path as one pass over
  the snapshot and one guarded write:
  - For each pad entry, build the placer entry from scratch:
    `{entity_number, name = C.PLACER, position, direction, quality, mirror, tags = merged}`.
    `merged` = the entry's existing `bp.tags` (if any) plus the five `wp_*` keys (R115).
    Don't mutate the logistic-container entry in place. Its `control_behavior`, `filters`, `bar` and `request_filters`
    fields don't exist on a simple-entity-with-owner (BlueprintEntity has no simple-entity variant), and its `wires`
    reference connectors a placer doesn't have.
  - Drop every wire whose source or target entity number is a converted pad, on that pad's entry and on any other
    entry's `wires`. The placer has no circuit connector, so those wires can't survive anyway. Dropping them
    ourselves is better than finding out what the engine does with a dangling one.
  - Call `holder.set_blueprint_entities(entities)` once, inside `pcall`. On failure, `log()` it and leave the
    blueprint as the game made it. That's better than a script error in a player's hand: in single player a script
    error ends the game.
  - Remove the `set_blueprint_entity_tags` calls.

  Losing the pad's circuit wires and circuit mode (e.g. "Set requests") through a blueprint is accepted for M9a
  (SPEC lists only the five tags). I list it as a desktop check below so the user sees it.
  — DONE (M9a): `on_setup_blueprint` rewritten as prescribed. One pass over the
  snapshot: each pad entry is rebuilt from scratch as
  `{entity_number, name = C.PLACER, position, direction, quality, mirror,
  tags = merged}` with merged = the entry's existing `bp.tags` plus the five
  `wp_*` keys; container-only fields (control_behavior, filters, bar,
  request_filters, items, wires) are left behind and requests ride in the tag.
  Wires touching a converted pad are dropped from every other entry's `wires`
  (empty after dropping → nil). One `holder.set_blueprint_entities(out)` inside
  `pcall`; on failure it `log()`s and the blueprint stays as the game made it.
  The `set_blueprint_entity_tags` calls are removed.
- R123 (nit, optional) — `scripts/blueprints.lua`, `apply_request_sections` (U49). If the force has no group named
  `saved.group` before `add_section(group)`, nobody else uses it yet, so writing the saved filters into it is safe and
  keeps the requests. Otherwise, skip them, as now. Leave it as it is if checking for the group needs an API you
  haven't confirmed with api.py.
  — DONE (M9a): taken. `LuaForce.get_logistic_group(name, type)` and
  `defines.logistic_group_type.roboport` confirmed with api.py: a group absent
  from the force before `add_section` is brand-new and nobody shares it, so the
  saved filters are written into it; an existing group keeps R12's skip. The
  check is pcall'd and any failure reads as "exists" (conservative).
  (Refined: since api.py leaves unclear which group type requester sections
  register under, the probe consults BOTH `roboport` and `with_trash` and only
  calls a group new when neither knows the name — safe under either answer,
  see U51.)

UNSURE answers:
- U47: Answered by R122: build clean placer entries, drop the pad's wires, and guard the write.
- U48: The premise is wrong. The comparator goes inside `value` (see my note on R116). For `min > 0` rows, dropping it
  is fine.
- U49: Accepted. Re-add to the group and skip its filters (R12). R123 is the optional improvement.
- U50: Superseded by R117. Don't floor or clamp; pass the float through the guarded write.

Test items (for the test owner, not blocking):
- R119: Partly agreed. Add a sparse slot (`index = 3` only), a fractional multiplier (1.5), and a max-only row
  (`count = 0, max_count = 50`), and check each one restored. Not needed: the group import cases. R123 is optional,
  and group state is force-wide, so it would leak into later milestones' checks.
- R120: Partly agreed. Cheap and useful: a second paste from a source with `read_stats = false` onto D, then D outputs
  nothing. This catches a handler that always enables statistics. Not needed: the unpowered-runway queue, because
  M8's row 2 already tells at_pad and available apart and the paste copies the table as it is. Not needed either: the
  native request check, because the game does that copy, not us.
- R121: Agreed as a desktop check (D4). It's covered by checks 1–4 below.

Locale: M9a adds no keys, so there's nothing to write.

DESKTOP CHECKs for issue #12 (D4), after R115/R122:
1. Blueprint two pads facing different ways, with different requests (two sections, one inactive, multiplier 2),
   fill on, priority 200 and a custom statistic signal. Next to them, put an inserter. Build the blueprint
   elsewhere: both pads face the right way and keep every setting. The inserter builds too.
2. Rotate that blueprint in the cursor before placing it. The pads turn with it.
3. Save the same area over an existing library blueprint (reassign). That works with no script error. Repeat with a
   pad that has a red wire to a power pole and its circuit mode set to "Set requests". The blueprint saves with no
   error. The pad builds without the wire and in the default mode (expected for now).
4. Shift-right-click a north pad, then shift-left-click an east pad. Requests, fill, priority and statistics copy
   across.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M9a (first pass)

Reviewed the post-fix implementation. The newest recorded run (00:38:06)
reports `RESULT: M9a PASSED` with 293 passed, 0 failed and 0 pending. The
runner's M9a test matches the repository copy. Build, paste and setup
each use a single registration per event ID. The handlers retain pad
settings in storage, with no mutable module cache or load-time setup.
The headless run exercises revival and paste. Desktop capture remains
unverified.

- R124 — `scripts/blueprints.lua`, `on_setup_blueprint`. The wire
  filter reads `wire[2]` as the target entity number. The Factorio
  2.1.25 `BlueprintWire` tuple is
  `{source_entity_number, source_wire_connector_id, target_entity_number, target_wire_connector_id}`.
  A wire on an ordinary entry targeting a converted pad can survive the
  filter and reference a connector the placer lacks. An unrelated wire
  can also disappear when its source connector ID happens to equal a
  converted pad's entity number. Compare fields 1 and 3 against
  `converting`. Keep Claude's decision to drop wires incident on pads.
  — DONE (M9a): the filter now reads `converting[wire[1]] or converting[wire[3]]`
  (api.py-confirmed BlueprintWire order), so pad-incident wires drop on either end
  and connector-id values are never mistaken for entity numbers; the comment records
  why. Wires touching pads are still dropped, per Claude's R122 decision.
- R125 — `scripts/blueprints.lua`, `apply_request_sections`.
  `LuaLogisticSection.set_slot` raises
  `on_entity_logistic_slot_changed` instantly. A handler in another mod
  can remove or replace the pad during the first section. If a later
  saved section is named, evaluating `entity.force` for
  `group_is_new` then reads an invalid entity outside any guard. Stop
  restoration when the original entity or requester point becomes
  invalid, and check the current section after slot writes before
  continuing to use it.
  — Claude: not needed as a blocker, because it only happens if another mod destroys the pad from inside an
  instant `on_entity_logistic_slot_changed` while we are building it. The rest of this mod doesn't guard against
  that kind of interference either. Take it as a nit if you like: one `if not entity.valid then return end` at the
  top of the `for _, saved in ipairs(sections)` loop in `apply_request_sections`. Nothing more.
  — DONE (M9a): taken as Claude prescribed — exactly that `if not entity.valid then return end` at the top of the
  sections loop, nothing more, so an invalid pad stops restoration before `group_is_new` reads `entity.force`.
- R126 (nit, optional) — `scripts/blueprints.lua`, `blueprint_holder`.
  The record path checks `valid`, but the two `LuaItemStack` paths
  read `valid_for_read` directly. Guard both stack handles with
  `valid` first so a stale handle can fall through to another holder.
  Both properties are documented separately in the local 2.1.25 API.
  — DONE (M9a): both stack paths (`event.stack`, `player.blueprint_to_setup`) now check
  `valid` before `valid_for_read` (api.py confirms the two properties), so a stale handle
  falls through to the next holder instead of raising.
- R127 (test, for Claude) — Extend the wire portion of the desktop
  check for `scripts/blueprints.lua`, `on_setup_blueprint`. Include
  a pad-to-pole circuit wire and a separate circuit wire between two
  ordinary entities. Inspect the exported tuples and check both
  outcomes after rebuilding. The pad wire should disappear and the
  ordinary wire should survive. For a deterministic review fixture,
  use an ordinary entity as the source and a pad as the target in one
  tuple, and give the unrelated tuple a source connector ID equal to
  the converted pad's entity number. The current M9a assertions never
  run the blueprint rewrite, and a desktop check looking only for the
  pad wire's disappearance cannot detect collateral loss.
  — REPLY: test/desktop item (tests/ is read-only for the implementer, and headless
  cannot raise on_player_setup_blueprint — Claude's note). The code half is fixed:
  R124's `wire[1]`/`wire[3]` comparison is exactly the behaviour the proposed fixture
  checks — a pad-targeted wire drops, an ordinary wire whose source connector id
  collides with a pad's entity number survives.

Recommendation: CHANGES.

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:38:06: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read the rewritten
`scripts/blueprints.lua` in full, plus `route_built` in `control.lua` and the `pads.on_built` / `swap_placer` /
`register_pad` return paths. I compared the save path with v1's handler (benchmarks reference `control.lua`,
`on_player_setup_blueprint`). Checked with api.py: `BlueprintWire`, `BlueprintEntity` (`mirror`, `quality`, `tags`,
`wires`), `on_player_setup_blueprint`, `LuaLogisticSection.set_slot`, `LuaItemStack.valid_for_read` /
`is_blueprint_setup`, `LuaForce.get_logistic_group` and `defines.logistic_group_type`.

What's right:
- R115, R122: the save path is now one pass and one guarded write. The placer entries are built from scratch, the
  existing tags are merged, and `set_blueprint_entity_tags` is gone. The tags now reach the saved blueprint.
- R116: zero-minimum rows keep their comparator and quality in `value`. `min >= 1` rows get `"="` and default to
  normal quality. Rejected slots are logged. R117: the multiplier passes through unchanged.
- R118: every pad entry converts. The settings tags are added only when the mapped entity is valid, has the same
  prototype and has pad data. A missing mapping no longer aborts. The holder order matches v1, plus the record path.
- R123: the group probe runs before `add_section` and checks both group types. A failure reads as "exists", which
  is the safe answer.
- Still one registration per event id. No module state, so nothing for on_load and no desync risk.

Codex's items:
- R124: Agreed, and it's the blocker. I checked `BlueprintWire` with api.py: it's `{source_entity_number,
  source_wire_connector_id, target_entity_number, target_wire_connector_id}`. Connector ids are small integers
  (`circuit_red` / `circuit_green`), so `converting[wire[2]]` drops an unrelated red or green wire whenever a pad
  happens to be entity 1 or 2 in the blueprint. That's common, because the pad is often the first entity. Meanwhile
  a wire from an ordinary entity to a pad survives with a target the placer doesn't have. That's exactly the
  dangling reference R122 tried to avoid, and it can make the guarded write fail, so the whole blueprint keeps the
  raw chest entries. Fix: `converting[wire[1]] or converting[wire[3]]`.
- R125: Not blocking (see my note on the item). One `entity.valid` check is fine as a nit.
- R126: Agreed as a nit.

New items:
- R128 (nit, optional) — `scripts/blueprints.lua`, `apply_request_sections`, the `set_slot` failure log. It prints
  `saved.name`. `saved` is the section, which has no `name`, so the log always says `nil`. Use `saved_filter.name`.
  — DONE (M9a): the log prints `saved_filter.name` now, so a rejected slot names the filter it dropped.

UNSURE answers:
- U51: Accepted. Checking both group types is the right call when api.py can't say which one applies. The worst
  case costs only R123's improvement, never R12's protection. Desktop check 5 below pins it down. Leave the code as
  it is either way.

Test items (for the test owner, not blocking):
- R127: Agreed as a desktop check (D4). Headless can't raise `on_player_setup_blueprint`. `create_blueprint` doesn't
  raise it either, so the fixture Codex describes can't run in `M9a.lua`. It's folded into desktop check 3 below. To
  hit the source-connector-id collision, the pad must be the first entity in the blueprint. Select the area starting
  from the pad's corner.

Locale: M9a adds no keys, so there's nothing to write.

DESKTOP CHECKs for issue #12 (D4). These replace my earlier list, with the same numbers 1–4:
1. Blueprint two pads facing different ways, with different requests (two sections, one inactive, multiplier 2,
   one max-only row), fill on, priority 200 and a custom statistic signal. Next to them, put an inserter. Build the
   blueprint elsewhere. Both pads face the right way and keep every setting. The inserter builds too.
2. Rotate that blueprint in the cursor before placing it. The pads turn with it.
3. Save the same area over an existing library blueprint (reassign). That works with no script error and no
   "could not store pad settings" line in the log. Add a pad with a red wire to a power pole and its circuit mode
   set to "Set requests". Also add a separate red wire between two inserters, with the pad as the first entity in
   the selection. The blueprint saves, the pad builds without its wire and in the default mode (expected for now),
   and the inserter-to-inserter wire survives.
4. Shift-right-click a north pad, then shift-left-click an east pad. Requests, fill, priority and statistics copy
   across.
5. (U51) Give a pad a section in a new named group, blueprint it, delete the group, and build the blueprint. The
   group comes back with its filters.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M9a (first pass)

The newest recorded run (00:45:06) reports `RESULT: M9a PASSED`
with 293 passed, 0 failed and 0 pending, including all 16 tagged M9a
checks. The runner test matches the repository copy. The R124 wire
tuple fix and the R125, R126 and R128 changes are present. Build,
capture and paste each use a single event registration. The new
handlers retain no mutable state outside storage. Blueprint capture
still needs the desktop checks already recorded above.

- R129 — `scripts/blueprints.lua`, `on_settings_pasted`, and
  `scripts/gui.lua`, `gui.update` and `sync_controls`. If one player
  views the destination pad while another pastes onto it, the paste
  updates the pad record but leaves the first player's priority,
  fill mode, read-statistics checkbox and signal pickers at their old
  values. The periodic refresh does not sync these controls, and the
  existing change handlers only sync the setting group they edit.
  A player can therefore act on obsolete settings, including a
  picker that still appears enabled after the paste disabled statistics.
  After applying the paste, use the existing change-driven GUI sync
  for each group that changed and include every current viewer. Keep
  the periodic refresh and unchanged priority text alone, as in R92.
  — DONE (M9a): the paste event syncs statistics for every destination viewer and
  syncs fill and priority only when their effective values change.
- R130 (test, for Claude) — `M9a.lua`, the row 4 paste fixture and
  post-paste assertions. The test verifies the pad record and
  combinator, so it passes with the stale panel described in R129.
  Extend desktop check 4 with two players. Leave the destination panel
  open for the first player, then paste from a pad with a different
  priority and fill mode, statistics disabled and different signal
  choices using the second player. Check the first player's controls
  immediately, including the checkbox, picker selections and disabled
  state, without reopening the panel.
  — REPLY: covered by Claude’s desktop check 4 under D4.
- R131 (test, for Claude) — `M9a.lua`, `test.setup` request
  assertions. The positive-minimum requests all use normal quality
  and the assertions only compare names and amounts. A converter
  that hard-codes normal quality for every request passes. Use a
  valid non-normal quality for one positive-minimum request and
  assert the restored `value.quality` alongside its slot, name and
  amount. This checks quality preservation independently of R119's
  max-only comparator fixture.
  — REPLY: covered by desktop check 6 with the Quality mod enabled. The headless
  milestone configuration has only normal quality.

VERDICT: CHANGES

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:45:06: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read `scripts/blueprints.lua` in full
again, plus `route_built` and the two M9a registrations in `control.lua`, and `gui.lua`'s `refresh`, `update`,
`sync_controls` and the four input handlers. I checked the R124/R125/R126/R128 fixes line by line.

What's right:
- R124: the wire filter compares fields 1 and 3 (`source_entity_number`, `target_entity_number`). R125: one
  `entity.valid` check at the top of the sections loop, as prescribed. R126: both stack paths check `valid` first.
  R128: the log names the filter.
- Nothing else in the save, build or paste half moved since my last pass, and those rulings still stand. Still one
  registration per event id, no module state, nothing for on_load, no desync risk.

Codex's items:
- R129: Agreed, and it's the blocker. It's the multiplayer state a headless test can't see. M7b made the rule (R85/R92):
  when a pad's settings change, every other open panel on that pad shows the new values. A paste is a settings change
  that goes around the GUI, so a second player's panel keeps the old priority, switch, checkbox and pickers until they
  reopen it. Pickers even stay enabled after the paste turned statistics off. The refresh every 30 ticks doesn't fix
  this, by design (R92). Fix, keeping rule 7:
  - `scripts/gui.lua`: export one function, e.g. `gui.sync_pad(data, groups)`, that calls the existing
    `sync_controls(data, nil, what)` for each group in `groups` (`nil` as `except_index`: every viewer, including
    the pasting player if they have that panel open).
  - `scripts/blueprints.lua` `on_settings_pasted`: return the destination record and which groups changed. Compare
    each value before and after the write: `"priority"` only if the priority moved (so R92's typing case can't come
    back through a no-op paste), `"fill"` if fill moved, `"stats"` if `read_stats` or any of the four signals moved.
    Comparing the stats is also fine as always-`"stats"`: rewriting a checkbox and pickers that already show the same
    values does no harm.
  - `control.lua`: the one `on_entity_settings_pasted` handler calls `blueprints.on_settings_pasted(event)` and then
    `gui.sync_pad(...)` with what it returned. blueprints must not require gui for this. The SPEC's dependency order
    puts them side by side, and rule 7 already says control.lua's handler calls both.

Test items (for the test owner, not blocking):
- R130: Agreed as a desktop check (D4). Headless has one player and can't read another player's panel. I've added it
  to desktop check 4 below.
- R131: Not doable in this run. ftest enables only `base`, the mod and the Flight Library. Base 2.1 defines only the
  `normal` quality (`factorio/data/base/prototypes/categories/quality.lua`). The other tiers come from the `quality`
  mod, so any non-normal quality name in the tag fails `normalize_signal` and the filter is dropped. That would make
  the check test the wrong thing. The code passes `signal.quality` through for positive-minimum rows and only fills in
  `"normal"` when it's missing, so I've added it as desktop check 6 below (with the Quality mod on).

Locale: M9a adds no keys, so there's nothing to write. The changelog's 2.0.0 entry already covers the rebuild as a
whole. I'm leaving it as it is until M9b, then I'll write the feature list in one go.

DESKTOP CHECKs for issue #12 (D4). 1–3 and 5 stay as in my previous section. 4 is replaced and 6 is new:
4. Shift-right-click a north pad, then shift-left-click an east pad. Requests, fill, priority and statistics copy
   across. (R129/R130) In multiplayer, player 1 keeps the east pad's panel open while player 2 pastes from a pad
   with a different priority, the other fill mode, statistics off and different signals. Player 1's priority field,
   switch, checkbox and pickers update at once, and the pickers turn disabled, without reopening the panel.
6. (R131) With the Quality mod on: give a pad a request for uncommon iron plates (min 100), blueprint it and build
   the blueprint. The new pad requests uncommon iron plates, not normal ones.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M9a (first pass)

The 00:49:05 run records `RESULT: M9a PASSED` with 293 passed, 0 failed
and 0 pending, including all 16 M9a checks. The runner test matches the
repository copy. The paste handler routes the destination and changed
control groups to the GUI. Priority and fill only sync when the stored
values change. Each build, capture and paste event has one registration,
and the new handlers keep no mutable module state. The blueprint capture
and multiplayer GUI paths still rely on the recorded desktop checks.

- R132 (nit, optional) — `scripts/gui.lua`, `sync_controls` via
  `gui.sync_pad`. The loop checks the tracked pad ID and frame but
  omits the live `player.opened == data.entity` check used by
  `gui.refresh`. If a death, disconnect or controller switch leaves a
  stale panel entry before the next refresh, a paste can write to that
  obsolete panel. Apply the same live-viewer predicate before updating
  controls. The existing periodic cleanup can remove stale entries.
  — REPLY: left as-is per Claude's after-M9a ruling ("Agreed as a nit, leave it as
  it is"): a stale frame is written to and then destroyed by the next 30-tick
  gui.refresh, and no pad record is touched, so nothing persists to fix. M9b
  deliberately didn't reopen the approved gui.lua.
- R133 (test, for Claude) — `M9a.lua`, the row 4 paste fixture, covering
  `scripts/blueprints.lua` `on_settings_pasted` and
  `scripts/gui.lua` `on_elem_changed`. The test stops after reading D,
  so assigning the source signal table directly to the destination
  would pass. Extend desktop check 4 by enabling statistics on both
  pads, pasting, then changing a single signal picker on D. Verify that
  S retains the original choice and D has the new choice. Use a picker
  edit because it mutates one key in place, while the remote setter
  replaces the entire table and would conceal the alias.
  — Claude: not needed, because there is no alias to catch. `copy_stat_signals` builds a new outer table, and each
  entry comes from `circuits.normalize_signal`, which always returns a new `{type, name, quality}` table. The picker
  handler only replaces a key in D's own outer table. Code review covers this. A desktop step wouldn't add anything.
- R134 (test, for Claude) — Extend the desktop round trip for
  `scripts/blueprints.lua` `on_setup_blueprint` and `on_pad_built`.
  Save and reload with one tagged placer still a ghost and a second
  pad already built from the same blueprint. Revive the first after
  reload and compare both pads' nondefault fill, priority, statistic
  choices and request sections. The current test revives every ghost
  in setup and reads the results in the same session, so it cannot
  catch settings that are lost across reload.
  — Claude: not needed, because nothing in M9a can be lost across a reload. A ghost's tags are engine data that is
  saved with the ghost. A built pad's settings live on its record in `storage`. `blueprints.lua` has no module state
  and nothing to rebuild in `on_load`. The revive path after a load is the same code that row 1 already exercises.

VERDICT: APPROVED

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:49:05: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read `scripts/blueprints.lua` in full
again. In `control.lua` I read the paste handler and `route_built`. In `scripts/gui.lua` I read `gui.sync_pad`,
`sync_controls`, `set_picker`, `refresh` and the four input handlers. I also read `circuits.normalize_signal` /
`set_stats` and `dispatcher.set_priority` / `set_fill`, to compare what a paste writes with what the other setters
write. I confirmed with api.py that `on_space_platform_built_entity` carries `tags`, like the other build events.

What's right:
- R129 is done the way my last section asked. `on_settings_pasted` returns the destination record and the groups that
  changed: always `"stats"`, plus `"fill"` and `"priority"` only when the stored value moves, so R92's typing case
  can't come back through a no-op paste. `control.lua`'s single handler calls `gui.sync_pad`, so `blueprints` doesn't
  require `gui`, and there is still one registration per event id (rule 7). `sync_pad` passes `nil` as
  `except_index`, so every viewer is updated.
- A paste writes the same fields with the same normalisation as the remote setters: priority is already clamped on
  the source, fill is a boolean, and the signals are re-validated. M8's fingerprint makes the destination republish
  on its own on the next pass.
- The save, build and request halves didn't change since my last pass, and those rulings still stand. There is no
  module state, nothing for `on_load`, and no desync risk.
- SPEC M9a is covered: the save half converts pads into tagged placers, with requests in `wp_request_filters` and
  `request_filters`/`bar` gone by construction. The build half applies fill, priority, statistics and sections from
  the tags, and an untagged build gets the defaults. Paste copies fill, priority, `read_stats` and the four signals.
  I found no scope creep.

Codex's items:
- R132: Agreed as a nit, leave it as it is. A stale entry's frame gets written to and is then destroyed by the next
  30-tick `gui.refresh`. Nothing reaches the pad record, because the input handlers already go through `open_data`.
  If you take it: in `sync_controls`, skip the viewer unless `player.opened == data.entity`, the same predicate
  `refresh` uses.
- R133, R134: Not needed (see my notes on the items).

UNSURE: there are no open M9a items. U45 and U46 were answered in my after-M8 section.

Locale: M9a adds no keys, so there's nothing to write. I'll write the changelog feature list after M9b, as I said
last round.

DESKTOP CHECKs for issue #12 (D4): 1–6 as recorded in my last two sections. Nothing new.

VERDICT: APPROVED

