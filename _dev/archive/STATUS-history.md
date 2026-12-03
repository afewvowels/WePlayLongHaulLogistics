
<!-- archived after M5c -->
## Changes per milestone (archived)
### M5b review 1 fixes (2026-12-02, attempt 2)
Fixed the open implementer items from the after-M5b reviews — R52 (blocking, Codex,
Claude agreed), R55 (Claude downgraded to nit and asked the implementer to do it in
the same pass) and R57 (nit, optional, done). R53/R54/R56 are test-file items:
marked `— REPLY` (tests are read-only for the implementer, WORKFLOW ownership
table), left with the reviewer/user with Claude's rulings noted. Files touched:
`scripts/dispatcher.lua` (ordering), `control.lua` (one storage field), REVIEW.md
markers, this file. No new event registrations (rule 7 — the automatic 60-tick pass
stays M5c), no locale, no data/settings change, test files untouched.

- R52 — across-pass rotation now works exactly like v1's `dispatch_all` +
  `serve_level`, replacing attempt 1's persisted "advance past the last shipped
  pad/request" cursors (which repeat the same starter whenever every member ships
  — the common case):
  - `storage.dispatch_round` (persistent, initialised in control.lua's
    `ensure_storage`) is bumped once per `dispatch()` pass, including empty passes.
  - `serve_group(pass, round, members, candidates)`: the pad offset per priority
    group is `round % #members` over the id-sorted members; each pad's request
    cursor is PASS-LOCAL (a plain local table) and starts at `round % #needs`,
    advanced one past each tried request within the pass. Needs are sorted by
    `key` before the offset is applied (v1's order, independent of the compiled
    filter order). The one-drone-per-pad-per-round cap (the `break` on success) is
    preserved; the rounds still stop after one ships nothing.
  - `storage.dispatch_rot`, its `ensure_storage` line and `rotation_state()` are
    deleted (grep: no users left) — this also removes the unbounded
    `rot.need[pad_id]` entries for removed pads. No migration needed (D5); a
    leftover table in a dev save is harmless (Claude's note).
- R55 — `set_priority` now requires a live entity:
  `if not (data and data.entity and data.entity.valid) then return false end`
  (same pattern as `flights.send`), so an orphaned record inside the
  `on_object_destroyed` window is refused.
- R57 — `serve_group` marks `need.stuck = true` on the first failed
  `send_one_drone` and skips it in later rounds of the same pass (v1 does the
  same): within one pass stock and docked drones only go down, so a need that
  cannot find a supplier can never succeed later in that pass. Costs stay at one
  `find_supplier` scan per hopeless need per pass — matters once M5c runs the pass
  every 60 ticks.
- Evidence: `ftest --milestone M5b` run 1 after the fixes: `RESULT: M5b PASSED`
  (pass=188 fail=0 pending=0). All `[M5b]` checks green, incl. the two the old
  cursors only passed by luck of single-shipment passes: S5 (pass A winner p15,
  pass B's restocked drone goes to the skipped p25 — the counter flip decides) and
  S6b (X ships solid-fuel in pass A, Y ships iron-gear-wheel — the OTHER item — in
  pass B); all `[M0]`–`[M5a]` checks still green (168 of them). No error/warning/
  traceback lines in factorio-current.log outside `[TEST]` ("the whole step
  sequence finished").
- FORWARD NOTE for M5c: the automatic 60-tick pass must call the SAME
  `dispatcher.dispatch()` so it bumps the same `storage.dispatch_round` — rotation
  across automatic passes comes free from the counter.

### M5b (2026-12-02, attempt 1)
Open review items first: R51 (the only open implementer item) — `C.item_key(name,
quality)` added to `scripts/constants.lua` as a pure function and used by all three
former copies (dispatcher.lua local deleted, flights.lua `item_key` is now an alias,
pads.lua `release_reservation` calls it). grep proves the key rule now exists once.
R48–R50 are test-file items: marked `— REPLY`, left with the reviewer/user.
Files touched: `scripts/dispatcher.lua` (ordering rewrite + `set_priority`),
`scripts/constants.lua`, `scripts/flights.lua`, `scripts/pads.lua` (R51 only),
`scripts/remote.lua`, `control.lua` (one storage table), REVIEW.md markers, this file.
No new event registrations (rule 7 holds — the automatic 60-tick pass stays M5c), no
locale, no data/settings change, test files untouched.

- `scripts/dispatcher.lua` — M5b "who goes first" (issue #14), replacing the M5a
  drain-one-need-at-a-time loop inside `dispatch()`. Everything decided in M5a is
  reused unchanged as Claude's U27 answer said: `find_supplier`, `stock_of`,
  `remote_shortfall`, `send_one_drone` (incl. the R46 `invalidate_network`), the U25
  per-(item, quality) need merging.
  - `dispatch()` now builds, per surface: needs grouped per pad (pads sorted by id —
    the surface pad lists and member lists are `table.sort`ed, so the round order and
    `find_supplier`'s tie-break are deterministic, no reliance on `pairs` order), then
    a `members_by_priority` map. Priority groups run highest first, and a whole group
    is served before any lower pad gets a drone (S2: both scarce drones go to the
    200-pad; S7: 255 → 50 → 0 across three passes).
  - `serve_group`: within one priority, rounds. Each round visits every member pad
    once starting from the group cursor; a pad loads at most one drone per round;
    within a pad its needs are walked from the pad's own cursor and the walk stops
    after the first need that actually ships (S6: each request gets one load from
    the near supplier before either gets a second). Rounds continue until one ships
    nothing — "until no pad can get another drone" (S4: 4 drones / 3 pads ends
    {1,1,2} with both suppliers drained; S4b: 2 pads share 2 drones 1+1).
  - Rotation across passes (S5/S6b): [SUPERSEDED by attempt 2 / R52 — this was
    `storage.dispatch_rot` with continuing cursors; the shipped mechanism is now the
    persistent `storage.dispatch_round` per-pass counter.]
  - `dispatcher.set_priority(unit_number, p)` (remote, SPEC M5b row): unknown pad or
    non-number/NaN → false; otherwise `data.priority` is set to the value floored and
    clamped to 0-255 and it returns true. `pad()` already reported `priority` since
    M2, so no remote.lua change beyond exposing the function.
- Evidence: `ftest --milestone M5b` run 1: `RESULT: M5b PASSED` (pass=188 fail=0
  pending=0) — all 21 new `[M5b]` checks green on the first run (S1 reporting, S2
  higher-first, S4/S4b turns, S5 pad rotation across passes, S6 request turns, S6b
  request rotation across passes, S7 255/50/0 over three passes, sequence finished),
  and all `[M0]`–`[M5a]` checks still green (the ordering rewrite didn't change the
  M5a totals: the M5a scenarios put ≤1 need per pad, where rounds and the old drain
  order ship the same amounts). No error/warning/traceback lines in
  factorio-current.log outside `[TEST]` ("Test passed at tick 2764").
- Deliberately NOT done (later milestones): fill/spread load modes, the automatic
  60-tick pass and `set_fill` (M5c), rebalance (M6), GUI priority textfield (M7).

### M5a review 1 fixes (2026-12-02, attempt 2)
Fixed the open items from the after-M5a reviews (Codex R39–R45, Claude R46/R47). Files
touched: `scripts/dispatcher.lua`, `scripts/pads.lua` (one field default), REVIEW.md
markers, this file. No tests touched, no new event registrations, no locale.
- R46 (blocking): `send_one_drone` now calls a new `invalidate_network(pass, supplier,
  need, removed, candidates)` after every successful load. It takes
  `pass_network(pass, supplier)` (skips a supplier with no network), and for each other
  same-surface pad whose `pass.net[id]` is that network and whose
  `pass.local_counts[id][need.key]` is cached, subtracts `removed` (floor 0); if that pad
  requests `need.key` (`request_lookup`) and the corrected count is ≤ 0 it sets
  `pass.stock[id][need.key] = 0`. Purely arithmetic — no `get_item_count` re-read, so the
  engine's network-total timing is irrelevant. The supplier itself is skipped by design:
  its chest and the network both drop by `removed`, so "network outside the pad" is
  unchanged for it (its own stock entry is already decremented by the existing line).
  Requester shortfalls are NOT recomputed mid-pass, per Claude's ruling on R39's second
  half (the next pass recomputes from live counts; v1 parity). One implementation choice:
  `pass.stock[id]` may not exist yet for a swept pad, so the code creates the sub-table
  before setting 0 — equivalent because such a pad (requests the item, network holds 0
  outside it) would compute `stock_of` = 0 anyway.
  Evidence: throwaway probe in the scratch dir (folder `m5aprobe/`, deleted after use)
  with R39's exact scenario — roboport network holding ONLY two requesting supplier pads,
  50 iron-plate and one docked drone each; off-network pad requests 100. On the patched
  code: 5/5 PASS (only nearer pA ships; farther pB keeps 50 + its drone; r has exactly 1
  inbound drone; a fresh-cache second pass ships nothing). Stashing dispatcher.lua and
  re-running: the same probe FAILS exactly as R39 predicts (both ship, 100 double-sent),
  so the bug was real and the fix is what closes it.
- R39 (Codex): marked DONE via R46 (first half); the second half (recalculate affected
  request shortfalls mid-pass) ruled not needed by Claude's saved review — recorded in
  the item's `— DONE` marker.
- R40 (nit): `pads.register_pad` no longer pre-fills `last_supply_tick = 0` — the field
  stays nil until the pad's first supply (dispatcher write unchanged; grep: no other
  reader in the mod). FORWARD NOTE for M6: the hub predicate must be
  `data.last_supply_tick and game.tick - data.last_supply_tick < C.HUB_MEMORY` (nil =
  never supplied = not a hub). (M2's "pre-filled M3+ storage fields so later milestones
  need no migration code" still holds for every OTHER field; nil is a valid absent field,
  so no migration is needed for this one either.)
- R41–R45 (test items): marked `— REPLY` — tests are read-only for the implementer
  (WORKFLOW ownership table); left with the reviewer/user with the relevant Claude
  rulings noted. (R42: the current code already re-uses one supplier per pass — the
  dispatch while-loop calls `find_supplier` again, which returns the same pad while it
  still has drones and stock — but no official test exercises two docked drones on one
  supplier.)
- R47 (nit): comment above `requested_items` rewritten: API-nil `quality` means ANY
  quality; treated as "normal" here like v1 (U26). Code unchanged.
- ftest `--milestone M5a`, run 1 after the fixes: `RESULT: M5a PASSED` (pass=168
  fail=0 pending=0); re-run on the final tree (post-marker edits, code identical):
  `RESULT: M5a PASSED` (pass=168 fail=0 pending=0). No error/warning/traceback lines in
  factorio-current.log outside `[TEST]` lines.

### M5a (2026-12-02, attempt 1)
Open review items first: R38 (blocking, D6) — removed both `flights.repath_to(id)`
calls from control.lua's rotate registrations and deleted `flights.repath_to`
(grep: no other users); `pads.on_rotate` keeps returning the pad id, its comment now
cites D6. D4 desktop note for R31 REVERSES: a drone flying to a pad, R pressed while
it is inbound — it must land along its OLD approach (across the new runway is fine).
R37 (nit) — kept the dead-destination branch in `launch_next` with a "safety net only"
comment, no behaviour change. R35/R36 are test-file items: marked `— REPLY`.
Files touched: `scripts/dispatcher.lua` (new), `scripts/flights.lua`,
`scripts/remote.lua`, `control.lua`, `scripts/pads.lua` (one comment), REVIEW.md
markers, this file. No locale keys (dispatch prints nothing), no data/settings,
no new event registrations (rule 7 holds: only remote `dispatch()` runs a pass; the
automatic 60-tick pass is M5c).

- `scripts/dispatcher.lua` (new, the M5a module): one dispatch pass, ported from v1's
  dispatcher sections (main branch, `dispatch_all` 1190ff), cut to M5a scope.
  - `requested_items(entity)` reads the requester point's COMPILED filters
    (`point.filters`, CompiledLogisticFilter: engine folds section multiplier into
    `count`, inactive sections excluded) and skips `wp-long-haul-drone` (S4: a drone
    request set the same tick the pass runs is still in the sections — M3 strips it
    on its own 30-tick pass — and the dispatcher ignores it by name).
  - Shortfall per (pad, item, quality): request − held in pad − `data.inbound[key]`
    (cargo counted at QUEUE time, R24 — so unpowered runway jobs count too, S5, S11)
    − own robot network holdings outside the pad (`network.get_item_count(item)` −
    pad inventory, each subtracted once, S6/S7); ≤ 0 → nothing (S3).
  - Supplier (`find_supplier`): nearest other same-surface pad with `drones > 0` and
    stock, skipping pads on the requester's logistic network (`net == requester_net`;
    a pad with no network always qualifies, S1's off-surface twin is out because
    candidates are grouped per surface). Top-up rule (`stock_of`, v1 1:1): a pad that
    itself requests the item only supplies if its own network holds some outside the
    pad (S8 skip, S9 allow).
  - Sending (`send_one_drone` → `flights.queue_delivery`): while shortfall > 0, load
    min(items per drone, shortfall left, supplier stock) — v1's
    `floor(payload / weight)`, ≥1, stack_size when no weight (S13: 5 of uranium-238,
    not 6) — taken from the supplier's chest, one docked drone, job queued FIFO on
    the supplier's runway, drone+cargo counted inbound at the requester, and
    `last_supply_tick = game.tick` marks the hub (M6). Stops when covered or no
    supplier is left (S11 stock-limit, S12 run-out).
  - Per-call `pass` cache (inventories/networks/stock/lookup) exactly like v1's:
    stock counts down in-cache as drones load (S11: s11a's 30 shipped, then s11b
    covers 70, s11c untouched; a second `dispatch()` in the same tick finds inbound
    = 100 and ships nothing).
- `scripts/flights.lua`: extracted `flights.queue_delivery(origin, dest, name,
  quality, count)` out of `send()` (SPEC: "dispatcher needs flights to queue jobs") —
  the single place a delivery takes cargo + a docked drone, queues the job and
  pre-counts inbound. `send()` keeps its R21/R23 validation and now returns
  `queue_delivery(...) > 0`; dispatcher passes the filter's quality (U21 honoured).
  `repath_to` deleted (R38).
- `scripts/remote.lua`: `dispatch = dispatcher.dispatch` on the `wp-long-haul`
  interface (SPEC remote table, M5a row). Nothing returned (state changes are the
  contract; tests read `pad()`/inventories after).
- Deliberately NOT done (later milestones): priorities/round-robin (M5b — the pass
  drains one need at a time nearest-first; the M5a test keeps ≤ one request item per
  pad so both orders agree), fill/spread load modes and the automatic 60-tick pass
  (M5c), `set_priority`/`set_fill` remotes, rebalance (M6).
- Evidence: `ftest --milestone M5a` run 1: `RESULT: M5a PASSED` (pass=168 fail=0
  pending=0). All 21 new `[M5a]` checks green incl. every scenario S1–S13; all
  `[M0]`–`[M4]` checks still green (the `send()` refactor included — "send() queues
  a delivery/reroute/return" lines pass). Test's own weight log confirms the payload
  maths: uranium-238 50000 g at 250000 g payload → 5/drone. No error/warning lines
  in factorio-current.log ("Test passed at tick 2612" — the sequence finished early,
  `test.finally` green).
- API lookups for this milestone (api.py): `LuaLogisticPoint.filters` =
  array[CompiledLogisticFilter]? [R]; CompiledLogisticFilter {name, quality?, count};
  `LuaLogisticNetwork.get_item_count(item?: ItemWithQualityID, member?)`;
  `LuaInventory.get_item_count(ItemWithQualityID)` and `remove(ItemStackIdentification)`
  accept `{name, quality}`; vanilla weights confirmed in grams at runtime
  (`50*kg` → 50000, test log agrees).

### M4 review 1 fixes (2026-12-02, attempt 2)
Fixed the four items Claude's after-M4 review said the implementer must fix — R19,
R21 (surface half), R22, R23 — plus the three optional nits R29, R30, R31. R20, R24,
R28 untouched per Claude's own notes (v1 parity / static memo); marked `— REPLY`. R25,
R26, R27 are test-file items (WORKFLOW: tests read-only for the implementer); marked
`— REPLY` with notes. Files touched: `scripts/flights.lua`, `scripts/pads.lua`,
`control.lua`, `_dev/REVIEW.md`, this file. No locale, constants, data or settings
change. Test file untouched.
- R19 (`flights.lua`): extracted `refund_job(data, job)` and `job_dest_alive(job)`.
  `process_launches` now drains dead-destination head jobs BEFORE the cooldown and
  energy gates, so an unpowered origin can never be stuck holding a refund-only job;
  `launch_next` returns whether a flight actually started, and the cadence, the 1 MW
  spike and the launch sound are applied only on `true` (sound moved inside
  `launch_next`, on the same condition). Refunds no longer draw a spike or consume the
  pad's one-per-60-ticks slot.
- R21 (`flights.send`): returns false when `origin.entity.surface ~= dest.entity.surface`,
  before anything is taken or counted. No force checks added — v1 is force-blind on
  purpose, per Claude's ruling on the item.
- R22 (`pads.lua`): extracted `release_reservation(job)` out of `pad_contents` and
  called it from `on_object_destroyed` over whatever is still queued when a pad leaves
  the map by script `destroy()` (mining/death already cleared the queue there, so each
  reservation is released exactly once). A phantom inbound count can no longer steal
  `nearest_with_room` slots.
- R23 (`flights.send`): validates before touching anything — `item_name` must be a
  string naming a `prototypes.item` entry; `count` must be a number with `>= 1` (NaN
  fails), `% 1 == 0` (rejects fractions/NaN/inf arithmetic) and `<= 0xFFFFFFFF`
  (uint32). Same bare name for count and remove (both normal quality).
- R29: `refund_job` checks `data.drones < docking.capacity_for(force)`; at capacity it
  inserts the drone item into the chest and spills only if the insert takes 0, the
  same park-or-spill pattern as `arrive`.
- R30: the overflow-return hop in `arrive` plays the launch sound (exact call from the
  item text); still unqueued and unpowered, per the R20 ruling.
- R31: `flights.repath_to(pad_id)` re-runs `Flight.fly_to_pad` (no `from_pad`, like a
  reroute, settings read fresh) for airborne flights bound to that pad;
  `pads.on_rotate` returns the rotated pad's id and control.lua's two rotate
  registrations call `flights.repath_to(id)` after it (rule 7 keeps all registration
  in control.lua). Rotation stays a D4 manual path — see the desktop-check note below.
- Evidence: throwaway probe (scratch `m4fix_probe.lua`, run to 50/50 PASS, then
  deleted) exercised in-engine: R19 unpowered cancellation (queue drained at 0 J,
  cargo+drone refunded, power use stayed 500 kW, next send launched on the following
  tick), R29 refund parking the drone at 20/20 capacity, R21 both cross-surface
  directions refused with inventories untouched (real second surface via
  `game.create_surface`), R23 all eight malformed sends false, R22 script-removing a
  queued unpowered origin dropped the destination's inbound 1 -> 0 and a later airborne
  reroute used the freed pad. Probe also surfaced a timing fact worth knowing (U23).
- `ftest --milestone M4` with the fixes: run 1 `RESULT: M4 PASSED` (pass=128 fail=0
  pending=0); after the probe round-trip (instrumentation added and fully removed),
  final re-run: `RESULT: M4 PASSED` (pass=128 fail=0 pending=0). No error/warning
  lines in factorio-current.log.
- D4 desktop check additions for this round: (1) R31 — fly a drone to a pad, press R
  while it is inbound; it should land down the NEW runway (and with fancy flights off,
  just on top of the pad). (2) The existing M4 checks (culling past 160 tiles, sound,
  settings between launches) are unchanged by these fixes; the new launch sound on the
  overflow-return hop (R30) is best heard by landing a drone at a full pad with another
  pad nearby.

### M4 (2026-12-02, attempt 1)
Open review items first: R16 (`on_configuration_changed` in control.lua is now one
function: `ensure_storage()` + `storage.force_tier = {}`, so a mod change can't leave a
stale tier), R17 (pads.lua uses the dot style `selected.to_be_deconstructed()`), R18
(throwaway probe BEFORE any M4 code: `pairs(section.filters)` keeps empty slot indices
in place — before strip `1=empty, 2=iron-plate, 3=wp-long-haul-drone`, after the docking
pass slot 2 still held iron-plate and slot 3 was gone — so the pairs-index approach in
`strip_drone_requests`/`read_sections` is correct and needs no `get_slot` loop; probe
file deleted). All three marked DONE in REVIEW.md.

- `scripts/flights.lua` (new, the M4 module; registers no events itself, rule 7; state
  only in storage). Ported from v1 control.lua's flight sections (main branch, 1.1.x),
  adapted to the 2.x modules:
  - `send(from_unit, to_unit, item_name, count)` (remote, D1): checks both unit numbers
    are registered pads with valid entities (different pads), count ≥ 1, ≥ 1 docked
    drone, and enough of the item in the origin's chest; `remove`s the cargo and takes
    one docked drone, queues `{dest_id, cargo={name,count}, kind="delivery"}`
    (FIFO, sets `storage.launching`), and pre-counts the destination's
    `inbound_drones`/`inbound[key]` exactly like v1's dispatcher did at queue time
    (so `pad()` reports it before takeoff and `pad_contents` reverses it on mining).
    `false` on any failed check (nothing taken).
  - `flights.on_tick` (control.lua): `process_launches` — one launch per pad per 60
    ticks via `next_launch_tick`; a loaded job's first launch waits while
    `is_powered(data)` is false (buffer ≥ 1 MJ; a pad with no/invalid power helper
    counts as powered, v1), empty jobs launch unpowered. `launch_next` cancels a job
    whose destination vanished before takeoff (re-dock the drone, insert cargo back,
    spill any that doesn't fit). Otherwise: `launch_flight` + launch sound + power
    spike (`power_usage = POWER_LAUNCH`, `spike_until = tick + 60`).
    Then `update_flights` — `Flight.step` for every drone in the air; destination
    checked every 10 ticks and culling every 15 (staggered by flight id); on
    `"landed"`: `destroy_flight` + `arrive` (unload cargo into the destination — spill
    the remainder; release inbound counts; dock if `drones < capacity_for`, else send
    it empty to `nearest_with_room` as kind `"return"`, else park the drone item in the
    inventory, else spill it). Dead surfaces drop the flight. Flying sound loop
    through `Flight.play_sounds` every 28 ticks (clip ~0.46 s, range 48, max 6).
  - `reroute(f)`: destination removed mid-flight → `nearest_with_room` from
    `Flight.ground(f)` (free room = capacity − docked − inbound, which handles
    `capacity − drones` going negative after `on_research_reversed`), count cargo and
    drone inbound there, `kind="reroute"`, retint the map dot, `fly_to_pad` without
    `from_pad` (already airborne). No pad anywhere: spill cargo and drone where it is.
  - Flight Library calls: `Flight.new` + `Flight.fly_to_pad` with the runway takeoff
    (`from_pad`/`from_dir = Flight.dir_vector(data.direction)`) and destination pad
    direction. Settings read fresh every pass (no upvalue cache): fancy flights off →
    `straight = true`; traffic pattern on → `first_turn = last_turn = "R"`; banking off
    → `banking_off = true`. Sprites from the starter graphics: `wp-long-haul-drone-`
    loaded/unloaded (+`-shadow`); mod-data `wp-long-haul` gives banks = 5 (memoised
    lazily, module load never touches prototypes) → `split_banks` mode with the
    `-hull-<n>`/`-shadow-<n>` animations. Map dot `item/wp-long-haul-drone`, tint
    `C.COLOR[kind]`, visible per show-map-drones setting. Culling (160+ tiles from
    every player): render objects parked in `f.held` + `f.hidden` so the library stops
    touching them (map dot keeps moving); restored on redraw with `frame = -1`.
- `control.lua`: requires flights; one `on_event(on_tick, flights.on_tick)`; the single
  `on_nth_tick(30)` registration is now a wrapper calling `docking.update` AND
  `flights.on_bookkeeping` (spike drop-back to 500 kW once `spike_until` passes — v1
  ran it in the same 30-tick pass). Rule 7 still holds (one registration per event id,
  only control.lua registers).
- `scripts/remote.lua`: added `send = flights.send` and `flights = flights.count_in_air`
  to the `wp-long-haul` interface (SPEC remote table, M4 rows).
- `scripts/constants.lua`, `docking.lua`, `pads.lua` (beyond R17), data/settings/
  locale: untouched — M4 needs no new constants outside flights.lua-local v1 timings
  (RENDER_RANGE 160, CULL_INTERVAL 15, DEST_CHECK 10, SOUND_INTERVAL 28/RANGE 48/
  MAX 6) and no new locale keys.
- Deliberate v1 differences, all sanctioned by SPEC/D-files: no `finish_old_flight`
  or `not f.mode` branch (D5, no v1-save compat), no alt-mode cargo icon and no live
  map-dot update for flights already in the air (both are SPEC M9 bullets), remote
  `send()`/`flights()` are new (D1).
- Evidence: `ftest --milestone M4` run 1: `RESULT: M4 PASSED` (pass=128 fail=0
  pending=0). All 15 `[M4]` checks green on the first run: unpowered queueing,
  90-tick power wait (queue stays 1, nothing flies), launch at 1 MW drawn, A→B flight
  landed in 470 ticks with the 50 plates, docking/inbound bookkeeping, idle power back
  after the spike, reroute-to-A with zero spill after B was removed at 60 ticks
  airborne, and the pre-takeoff cancellation re-docking drone and cargo at A.
  No error/warning/traceback lines in factorio-current.log.

### M3 review 1 fixes (2026-12-02, attempt 2)
Fixed R13, R14, R15 from the after-M3 review; touched `scripts/docking.lua`,
`control.lua`, the REVIEW.md markers and this file. No locale change (the reviewer
already wrote `wp-long-haul.drones-not-requestable`).
- R13 `docking.lua` `strip_drone_requests`: the scan now requires
  `section.is_manual and section.active` (an inactive section requests nothing, and
  without the skip the flying text would repeat every 30 ticks). Ungrouped manual
  sections keep the `clear_slot` path. A named-group manual section that requests
  drones gets `section.active = false` instead — per-section, so the force-wide shared
  logistic group is never touched (api.py: `active` is [RW], writable only on manual
  sections; the old `clear_slot` there would silently delete the drone request from
  every other entity AND character using the group). Same flying text either way.
  Rotation already carries `active` (pads.lua `read_sections` snapshots it and
  `write_sections` restores it), so a deactivated section survives R — no pads.lua
  change needed. U15 rewritten to match, per the review.
- R14 `docking.update`: deleted the per-pass `storage.force_tier[force.index] =
  compute_tier(force)`. Every read (dock_drones via `capacity_for`, remote `pad()` via
  `capacity_for`/`payload_for`) now goes through `docking.tier_for`, which computes only
  on cache miss; invalidation is event-driven exactly per SPEC M3. Rewrote the comment
  above `compute_tier` (dropped the "never stale for more than one pass" sentence).
  Re-ran `--milestone M3` (run 1): PASSED — so "capacity rises to 30" + "leftover
  drones dock" now prove `on_research_finished` fires for script `tech.researched =
  true` (the reviewer's U16 answer was right; my hedge in attempt 1 is gone).
- R15 `docking.on_forces_merged(event)` clears `storage.force_tier[event.source_index]`
  (a merged force's index can be reused by a later force); registered in control.lua
  only (rule 7). Event and field confirmed with api.py (`source_index: uint32 - The
  index of the destroyed force`).
- Carried forward from the review's extra note (for M4/M6, not code yet): after
  `on_research_reversed`, `data.drones` can exceed `capacity_for(force)`;
  `dock_drones` handles it (`room <= 0`), and M4's "slots full" and M6's rebalancing
  must treat `capacity - drones` as possibly negative.
- ftest `--milestone M3` run 1 after the fixes: `RESULT: M3 PASSED` (pass=103
  fail=0 pending=0), no error/warning lines in factorio-current.log.

### M3 (2026-12-02, attempt 1)
- Open review items first: R11 (`pads.on_rotate` skips pads marked
  `to_be_deconstructed()` — api.py confirms the method) and R12 (read_sections
  comment rewritten to the shared-logistic-group reason; code untouched). Both
  marked DONE in REVIEW.md. Only these two lines of pads.lua changed.
- `scripts/docking.lua` (new, the M3 module; registers no events itself, rule 7):
  - Tier: `docking.tier_for(force)` reads `storage.force_tier[force.index]`;
    `compute_tier` checks `force.technologies[wp-long-haul-cargo-capacity-1/-2]
    .researched` (two direct lookups, tier 0/1/2). `capacity_for` =
    `TIERS[tier].slots * DRONE_STACK` (20/30/40), `payload_for` = grams
    (100000/250000/500000) — SPEC "Numbers".
  - `docking.on_research_event`: drops the force's cache entry (the research
    events carry `research`, not `force` — used `event.research.force`; the two
    reset events carry `force`; anything else clears the whole table).
  - `docking.update()` (every 30 ticks, control.lua): per pad — refresh the tier
    cache (see U16 backstop), `dock_drones`: `inv.remove({name=DRONE,
    count=room})` reports what it actually took, so `data.drones` can't drift;
    extras stay in the inventory. `strip_drone_requests`: for every **manual**
    section, collect slot indices whose `filter.value.name` is the drone item,
    `clear_slot` them after the iteration, and draw the flying text
    (`rendering.draw_text`, `time_to_live = 180`, only when something was
    stripped). The circuit-controlled section (is_manual false) is left alone —
    M8 covers circuit requests ("drone signals must not become requests").
- `scripts/remote.lua`: `pad()` now returns real `capacity`/`payload` from
  docking (U11 resolved), 0 only if the pad's entity ref is dead.
- `control.lua`: requires constants + docking; adds `on_nth_tick(30,
  docking.update)` and one grouped registration of the four research-family
  events → `docking.on_research_event`. Still the only registering file (rule 7).
- `locale/en/locale.cfg`: APPENDED one placeholder key
  `wp-long-haul.drones-not-requestable` (D3: reviewer rewrites the text).
- No M4 behaviour started (queue/flights untouched; `pad_contents` in pads.lua
  already carried the docked drones, now with real values — that is what the
  [M3] mining/spilling checks exercise).
- ftest `--milestone M3`, run 1: `RESULT: M3 PASSED` (pass=103 fail=0
  pending=0 — every [M0]-[M3] check green: docking 20/5 split, tier 2 → 30
  capacity + leftover drones docking after `tech.researched = true`, request
  stripping, 25 drones back from mining, 7 spilled by a dying pad, helpers and
  registry cleanup unchanged). No error/warning lines in factorio-current.log.

### M2 review 1 fixes (2026-12-02, attempt 2)
R4/R5 were already marked done. Fixed the whole after-M2 review; only `scripts/pads.lua`
changed (+ the REVIEW.md markers). Threw away probes under the scratch dir verified the
engine facts (file deleted after the last run): a `set_requests` buffer chest lists a
`type=circuit_controlled, is_manual=false` section in `point.sections`; `remove_section`
returns false for it, true for manual; read-back filters (with `quality="normal"`,
`comparator`) round-trip through `set_slot`; `destroy()` on a chest leaves 0 items on the
ground; `input_networks`/`output_networks` read as `{red,green}` tables on the pad's
behavior and accept plain-table writes.
- R6: `read_sections` skips `not section.is_manual` sections; `write_sections` fetches
  `point.get_section(i)` and only calls `remove_section` when `is_manual`. The circuit's
  live values can no longer survive a rotation as a manual request; `set_requests`
  restore re-materialises the engine section.
- R7: `pads.on_rotate` uses `if not player.is_cursor_empty() then return end` instead of
  the `cursor_stack.valid_for_read` check, so ghosts and library blueprints block rotation.
- R8: extracted `pad_limit_hit(entity, event)`; `on_built` now applies it in the `is_pad`
  branch too (only the three player/robot/platform events, as before), and `refuse_pad`
  generalised from placers to any entity. Because `destroy()` eats container contents
  (probe), a refused directly-built pad spills its just-built inventory first (marked for
  deconstruction like the refund stack). Script builds/revives still bypass.
- R9: `BEHAVIOR_KEYS` gained `input_networks`/`output_networks`; `read_behavior` snapshots
  them as plain `{red=..., green=...}` copies (defensive against live-view tables; absent
  when nil); reads/writes of all behavior keys are now direct — both `pcall` loops gone.
  `rotate_pad` snapshots the old requester point's `trash_not_requested` and writes it to
  the new pad's point (see U13).
- R10: dropped the `order_deconstruction` loop from `refuse_pad` — `spill_item_stack`'s
  `force` argument already marks the items (api.py doc, quoted by the review).
- ftest `--milestone M2` run 1 (the only run needed): `RESULT: M2 PASSED`
  (pass=92 fail=0 pending=11; every `[M2]` line PASS, no error/warning lines in
  factorio-current.log). Rotation stays a D4 manual path — desktop check per the
  reviewer's U9 note, now extended: "Set requests" ON with a live combinator, plus a
  named-group section and the trash flag, then R / Shift+R.

### M2 (2026-12-02, attempt 1)
- `scripts/constants.lua` (new): names and numbers from SPEC "Fixed names"/"Numbers" — placer/pad
  names + `PAD_BY_DIR`/`DIR_BY_PAD`/`PAD_NAMES` (keys are `defines.direction` values), helper names
  (`wp-long-haul-pad-power`/`-signals`), item/sound/signal/tech names, `DEFAULT_STAT_SIGNALS` +
  `STATS`, the five setting names, `DRONE_STACK`, `TIERS` (2/3/4 slots x 100/250/500 kg),
  `RESERVE_DRONES`, `HUB_MEMORY`, intervals 60/300/30, `LAUNCH_DELAY`, power numbers (J/tick,
  `POWER_BUFFER` 2 MJ, `MIN_LAUNCH_ENERGY` 1 MJ), `DEFAULT_PRIORITY` 50 (0-255), `CIRCUIT_IDS`,
  `COLOR` table, `REMOTE_NAME` `wp-long-haul`.
- `scripts/pads.lua` (new, the M2 module; registers no events itself, rule 7): pad registry on
  `storage.pads`/`by_unit`/`launching`/`open`/`next_id`.
  - Building: `pads.on_built` on all five build events — placer builds `destroy()` the placer and
    `create_entity` the pad for its direction at once (same position/force/quality/`player =
    event.player_index or last_user`, no build smoke) then register; direct pad builds
    (`is_pad` branch, e.g. editor/script via `script_raised_built`) register too. Max-pads check
    only for `on_built_entity`/`on_robot_built_entity`/`on_space_platform_built_entity` (script
    builds and revives bypass): over the limit `refuse_pad` removes the placer, gives the item
    back (player.insert -> local flying text; else `spill_item_stack` + `order_deconstruction` +
    `rendering.draw_text`). v1 parity.
  - Registration: id from `storage.next_id`, `bind` = entity ref + `by_unit[unit_number]=id` +
    `script.register_on_object_destroyed`; `ensure_companions` creates the power interface and
    signal combinator at the pad position (`destructible=false`, power usage/buffer set to the
    prototype values via script) and joins pad<->combinator with red+green script wires
    (`connect_to(b, false, defines.wire_origin.script)`).
  - Removing: `pad_contents` (drones + runway queue cargo, reverses destination inbound counters);
    `on_mined` inserts it into `event.buffer` (player/robot/platform), `on_entity_died` spills it;
    `on_object_destroyed` (unbind-first so rotation never trips it) deletes `by_unit`/`pads`/
    `launching` entries and destroys both helpers.
  - Rotating: `pads.on_rotate(event, reverse)` — only with empty cursor and own-force selection;
    swaps the entity for the next direction (`(dir+4/+12)%16`) keeping inventory (parked in
    `game.create_inventory`), logistic sections (`read_sections`/`write_sections` on the 2.x
    `LuaLogisticPoint.sections` API), health, last_user, player-origin circuit wires (re-`connect_to`
    with `defines.wire_origin.player`) and control-behavior settings; same pad id.
  - Storage entries carry the SPEC fields incl. M3+ ones (`drones=0, queue={}, inbound={},
    inbound_drones=0, priority=50, last_supply_tick=0, next_launch_tick=0, read_stats=true,
    stat_signals` defaults) so later milestones never need migration code.
- `scripts/remote.lua` (new): `remote.add_interface("wp-long-haul", ...)` from
  `M.register()` — `pad(unit_number)` returns the SPEC table (`queue` = `#data.queue`,
  `capacity`/`payload` fixed 0 until M3 per the SPEC note) or nil; `pad_count(force_name)` counts
  registered pads of that force via `pads.count_for_force`. Registered at script-load (top-level
  `mod_remote.register()` in control.lua) so it exists on save loads too.
- `control.lua`: requires `scripts.pads` + `scripts.remote`; keeps `ensure_storage` on
  on_init/on_configuration_changed; adds the registrations listed above (five build events with
  `pads.BUILD_FILTER` = placer + 4 pads, three mine events + `on_entity_died` with
  `pads.PAD_FILTER`, `on_object_destroyed` unfiltered, the two custom-input rotate events).
  Still the only file that registers (rule 7).
- `locale/en/locale.cfg`: appended one new key `pad-limit` under `[wp-long-haul]` (placeholder,
  D3). Note: an intermediate patch accidentally re-marked the reviewer's `effect-payload`/
  `effect-slot` lines; restored them to the reviewer text before commit — `git diff` for this
  milestone is the single added line.
- `data.lua`: R4 (call `util.technology_icon_constant_capacity` directly, drop dead branch) and
  R5 (out-of-date sound comment) — both marked DONE in REVIEW.md.
- ftest `--milestone M2`, run 1 and (after R4/R5) run 2: `RESULT: M2 PASSED`
  (pass=92 fail=0 pending=11 — all 16 `[M2]` checks green, incl. helper counts, `destructible`,
  script wires, and cleanup after mine/die/destroy; 11 `[M3]` checks pending). No
  error/warning/traceback lines in factorio-current.log. Notably run 2 also had
  `[M3] mining a pad gives its 25 docked drones back` PASS early — the harness player does have
  a character (the old "no player character" log in M0/M1 runs came from the same else-branch
  when `pads.east` was nil); the vanilla chest return works and `on_mined` itself inserts
  nothing until M3 adds docked drones.
- Not rewritten: any starter file (D2); no M3+ behaviour added (drones stay 0 until docking).

### M1 (2026-12-02, attempt 1)
- `data.lua`: rewritten (R1). All five M0 `simple-entity-with-owner` placeholders are gone; the file now
  defines the full SPEC "Prototypes" section and starts with `local gfx = require("prototypes.graphics")`
  (starter file, unedited, per D2) so the drone animations + mod-data `wp-long-haul` come from it (test
  line 153). Contents: placer SEwO (`gfx.pad_picture_4way()`, 500 HP, pad boxes, `placeable-player`
  `player-creation` `not-upgradable`, `hidden_in_factoriopedia`, mines into `wp-long-haul-pad` via
  `minable = {mining_time = 0.5, result = ...}`, `localised_name = {"entity-name.wp-long-haul-pad"}`);
  4 `logistic-container` pads (`logistic_mode="buffer"`, `inventory_size=80`, `render_not_in_network_icon=false`,
  `gfx.pad_picture(0..3)`, 500 HP, `corpse="big-remnants"`, `circuit_wire_max_distance=9`,
  `circuit_connector = gfx.circuit_connector()`, only north in factoriopedia); items pad+drone (stack 10,
  subgroup `logistic-network`, drone icon `gfx.DRONE_ICON`); both recipes disabled, exact ingredients,
  `energy_required = 10`; custom inputs `wp-long-haul-rotate`/`-reverse-rotate` (`key_sequence=""`,
  linked rotate/reverse-rotate); sounds launch/flying (0.7/0.35 volume, 0.8/0.6 audible distance);
  hidden helpers `wp-long-haul-pad-power` (electric-energy-interface, secondary-input, 2MJ buffer,
  2MW in, 0W out, 500kW use, pad collision box + empty collision mask, `hidden`, 7 not-* flags,
  empty picture) and `wp-long-haul-pad-signals` (deep copy of vanilla constant-combinator, renamed,
  `minable`/`placeable_by`/`selection_box`/`corpse`/`dying_explosion`/`icons` nil, empty sprites +
  activity_led_sprites, empty collision mask, `draw_circuit_wires=false`, `hidden`); item-subgroup
  `wp-long-haul-signals` in group `signals`; 4 virtual signals (drone icon tinted green/white/amber/blue);
  3 technologies (logistics: prereqs robotics+electric-energy-accumulators+concrete, 150 packs red/green/blue,
  30 s, unlocks both recipes; capacity-1: prereq logistics, upgrade, 300x3, 30 s, `nothing` effects 250 kg/30;
  capacity-2: prereqs capacity-1+production-science-pack, upgrade, 500x4, 45 s, 500 kg/40).
  Data-stage syntax mirrors this build's vanilla 2.1.25 files (`minable.result`, `energy_required`,
  `hidden`, array `unit.ingredients`, `icon_size` only where vanilla sets it) — the test's runtime reads
  (`p.type`, `mineable_properties.products`, `p.energy`) all resolve from it.
- `locale/en/locale.cfg`: APPENDED only (D3): keys the prototypes reference — entity-name/description,
  item-name x2, recipe-name x2, item-subgroup-name, virtual-signal-name x4, technology-name/description x3,
  `wp-long-haul.effect-payload`/`effect-slot` — with short "Placeholder:" values for the reviewer to rewrite.
  The existing mod-setting text was untouched. No locale key was renamed or deleted.
- `control.lua`, `settings.lua`, `info.json`, `scripts/`, `prototypes/*` (starters): untouched. M1 has no
  runtime behaviour: the SPEC remote table starts at M2, so no `scripts/remote.lua` yet (issue #2's
  "where the SPEC lists remote functions" is empty for M1), and nothing new to register.
- ftest `--milestone M1`, run 1: `RESULT: M1 PASSED` (pass=77 fail=0 pending=21; all [M2]/[M3] checks
  correctly PENDING). No game-log errors/warnings outside `[TEST]` lines.

### M0 (2026-12-02, attempt 1)
- `info.json`: new. name `WePlayLongHaulLogistics`, title `WePlay: Long Haul Logistics Drones`,
  version `2.0.0`, factorio_version `2.1`, author `afewvowels`, dependencies
  `base >= 2.1`, `WePlayFlightLib >= 0.1.9` (matches the dep zip in `factorio-test/deps/`).
  `description` is a marked placeholder — final wording is the reviewer's per D3 (see U2).
- `settings.lua`: new. The five SPEC runtime-global settings with exact names, defaults,
  minimums and orders (fancy-flights/banking/traffic-pattern true, show-map-drones false,
  max-pads int default 10 minimum 0).
- `control.lua`: new. Skeleton only: one idempotent `ensure_storage()` creating the SPEC
  storage tables (`pads, by_unit, flights, launching, open, next_id, next_flight_id,
  force_tier`), registered from `script.on_init` and `script.on_configuration_changed`.
  No other file registers events (SPEC rule 7). `or`-guards mean a config change never
  wipes state; M9 will extend this same hook to drop dead pads / register new ones (U3).
- `data.lua`: NOT empty, see U1 — five renamed deep copies of the vanilla hidden helper
  entity `simple-entity-with-owner` under exactly these names: `wp-long-haul-pad-placer`,
  `wp-long-haul-pad-north`, `-east`, `-power`, `-signals`. No SPEC behaviour, no sprites
  of our own, nothing else. M1 must replace this file with the real prototypes.
- No `scripts/remote.lua`: every remote function in the SPEC table is tagged M2+ (issue #1's
  Files line only adds it "where the SPEC lists remote functions" — M0 lists none).
- Run 1 (empty data.lua): all 7 `[M0]` checks PASSED but the verdict was FAILED on two
  untagged harness crashes (`error in at[2]: Unknown entity name: wp-long-haul-pad-placer`,
  same in `at[338]` with `wp-long-haul-pad-power`). Run 2 with the placeholder data.lua:
  `RESULT: M0 PASSED`. Also empirically confirmed: `get_logistic_sections()` /
  `get_requester_point()` return nil (do not throw) on SEwO stubs, so the test's M3-setup
  guard chains in at[2]/at[330] stay safe.


## UNSURE (archived)
1. U1 — **data.lua is not empty at M0.** SPEC/issue #1 say "empty data.lua", but the test
   file calls `find_entities_filtered`/`find_entity`/`t.place` with mod entity names from
   unguarded `test.at[2]`/`test.at[338]` blocks. Factorio 2.x throws "Unknown entity name"
   there, the harness logs it as an UNTAGGED FAIL, and ftest only converts FAILs tagged with
   a later `[Mx]` into PENDING — so `RESULT: M0 PASSED` is provably unreachable with a truly
   empty data stage (verified: run 1, pass=7 fail=2). Tests are read-only for me, so the
   only compliant way to satisfy the issue's primary acceptance criterion ("ftest prints
   RESULT: M0 PASSED") is the minimal five placeholder entities, heavily commented, replaced
   wholesale by M1. A cleaner fix belongs in the test file (mirror the setup guard, or the
   `if not prototypes.entity[...] then return true end` pattern the author used for the M4
   steps in `benchmarks/.../next-test/`) — reviewer/user call. Alternative taken-option was
   reporting M0 as unwinnable and burning all 5 attempts, which felt worse than a flagged
   guess.
2. U2 — `info.json` description is my one-line placeholder (marked as such in the file).
   D3 says the reviewer writes it; I added the key only because a fresh info.json needs it.
3. U3 — `on_configuration_changed` currently only ensures the storage tables exist. SPEC
   assigns it real work in M9 (drop dead pads, register unregistered ones); flagging so M1–M8
   reviewers know the M0 version is deliberately minimal.
4. U4 — no `locale/` and no setting `localised_name`s yet: nothing in the M0 code references
   locale keys, and D3 makes locale text the reviewer's. Settings will show raw names in the
   mod UI until the reviewer adds `mod-setting-name.wp-long-haul-*` keys.
   (Partly resolved: the reviewer added setting keys in M0; M1 appended the prototype keys as
   placeholders — see U5.)
5. U5 — M1 locale values are placeholders marked "Placeholder:" (D3 says the reviewer writes
   the text). Exceptions: `[entity-name] wp-long-haul-pad` I gave the real-looking name
   "Long haul launch pad" because entity tooltips depend on it; rewrite freely.
6. U6 — data-stage format choices for this 2.1.25 build: I used the 1.1-style keys this build's
   own vanilla files use (`minable = {result=...}` rather than `products = {...}`, `energy_required`
   rather than `energy`, `hidden = true`, `custom-input` type with dashes) because the vanilla data
   in `/home/user/projects/factorio/data/base` does; the runtime reads the test checks
   (`mineable_properties.products`, `p.energy`) pass with them. If the reviewer prefers 2.x-style
   `minable.products`/`energy`, flag it and M2 can convert.
7. U7 — the pad items/animations inherit v1's implicit defaults: `wp-long-haul-drone` has no
   explicit `weight` (so the M5 items-per-drone formula uses the 10 kg default — matches v1 and the
   SPEC never lists a weight), and the placer has no `corpse`/`dying_explosion` (v1 behaviour).
8. U8 — sprite correctness can't be proven headless (WORKFLOW ground rule): icon files verified
   as 64x64 (items) and 256x256 (technology) by reading PNG headers, sheet sizes come from the
   starter sprite files. Visual check of pad/drone sprites and the circuit connector variation 26
   offset is left to the user.
9. U9 (M2) — rotating is a D4 manual-only path (custom inputs can't be fired headless). The
   implementation is v1's swap logic ported to 2.x APIs (sections snapshot via `LuaLogisticPoint
   .sections`/`add_section(group)`, control-behavior keys renamed for this build:
   `circuit_condition_enabled, circuit_condition, set_requests, read_contents, read_empty_slots,
   empty_slots_signal`, all pcall-guarded). Two known 2.x wrinkles: (a) `LuaLogisticSection.type`
   (buffer/dump/withdrawal — new chest section kinds in 2.x) is read-only and `add_section` cannot
   recreate it, so if a pad ever carries non-buffer section types they won't survive a rotation;
   (b) `is_manual` is read-only too, but script-created sections are manual by construction.
   Desktop check for M2 is exactly R-style: place a pad, request items, wire it, press R/Shift+R,
   confirm inventory/requests/wires/health/id.
10. U10 (M2) — the max-pads refusal path (`refuse_pad`) is likewise untestable headless (t.place
    uses `raise_built`, which SPEC explicitly excludes from the limit; only player/robot/platform
    builds are limited, script builds pass). Code is v1's, ported 1:1; the only new locale key
    `wp-long-haul.pad-limit` has a placeholder value (D3). Manual check: set the limit to 1 and
    build a second pad as a player — item comes back to the cursor inventory with flying text;
    with a full inventory it spills marked for deconstruction.
11. U11 (M2) — `remote pad()` before M3/M4: I return `capacity = 0` / `payload = 0` literally per
    the SPEC table note, and `queue` as `#data.queue` (number of jobs waiting on the runway).
    `fill`/`priority`/`drones`/`inbound_drones` read real storage values (0/false/50 defaults).
    When M3 lands, `scripts/remote.lua` is the file to change for capacity/payload (it currently
    keeps those two constants so pads.lua stays M2-scoped).
12. U12 (M2) — `register_pad` stores `entity`, `power` and `signals` as LuaEntity refs in
    `storage` (SPEC storage line suggests `entity`; Factorio 2.x persists such refs by id and
    invalidates them on load if gone). v1 (1.1) did the same, and the API page confirms storage
    takes "plain data and LuaObjects". If the reviewer prefers unit numbers + a rebind pass on
    load, say so before M3 builds on it.
    (Resolved by Claude's U12 answer after M2: keep the refs, check `.valid` before every use,
    no rebind pass — which is what the code already does.)
13. U13 (M2 review) — the R9 `trash_not_requested` carry-over is implemented as asked, but
    headless I could not make the flag stick at all: on a freshly created pad (logistics
    researched, a manual request set) writing `point.trash_not_requested = true` read back
    `false` immediately — even without rotating. Possibly the engine only honours it while
    the point is live in a robot network. The rotation code copies whatever value the old
    point reports; if the engine itself drops the flag, that is not the copy's fault.
    Desktop check (add to the reviewer's R6/R7 list): tick "trash items not requested" on a
    working pad, press R, confirm it stays ticked.
14. U14 (M2 review) — probe surprise: 2.x group sections DO carry scriptable filters
    (`add_section("logistics")` then `set_slot` stored the filter), contradicting the
    inherited v1 comment "group sections carry no scriptable filters" that still gates
    `read_sections`. Left unchanged (out of review scope; semantics of a filter on a
    group section are unclear — the GUI treats the group itself as the filter). If the
    desktop check shows a group section with real requests losing them on rotation, fix
    in M3 or drop the `group == ""` condition.
15. U15 (M3, rewritten per R13) — `strip_drone_requests` now distinguishes section
    kinds: ungrouped manual sections get their drone slots `clear_slot`-ed in place;
    named-group manual sections are deactivated as a whole (`section.active = false`),
    because their filters live in the force-wide shared logistic group and clearing
    them would delete the drone request for every other entity/character using that
    group. Already-inactive sections are skipped, so the text appears once per real
    change. Headless only exercises the ungrouped path (the test's section is plain) —
    desktop check (D4): a pad with a named-group section requesting drones + other
    items loses nothing in the group, its section goes inactive with the flying text,
    and reactivating it turns it off again with the text; then press R and confirm the
    section survives rotation still inactive.
16. U16 (M3, resolved per R14 attempt 2) — the per-pass cache refresh was deleted as
    the reviewer ruled: tier invalidation is event-driven only (four research-family
    events + `on_forces_merged`), reads go through `tier_for`. The M3 re-run passing
    the "tier 2 → 30 capacity + leftover drones docking" checks proves the event path
    works for script `tech.researched = true`, as the reviewer said.
17. U17 (M3) — docked drones are a plain count (`data.drones`); `inv.remove` without a
    quality key decides which qualities it consumes (not probed), and mixed qualities
    would dock as identical drones. Matches the SPEC storage sketch and v1 (no quality);
    if M4+ cargo needs per-quality drone slots, that is the point to revisit.
18. U18 (M4) — `send()` deliberately ignores the per-drone payload: 50 iron plates
    (2500 kg) fly on one 250 kg drone. The SPEC M4 row for `send` is "queues one
    delivery (takes the cargo out of the origin's inventory and one docked drone)" with
    no cap, and the M4 checks require exactly this (50 plates land intact on one
    flight); the `floor(payload / weight)` items-per-drone formula belongs to M5's
    dispatcher ("Loads: fill pads send full drones…"). If the reviewer wants send() to
    cap at payload, it's a small change in flights.send.
19. U19 (M4) — the empty "return" hop started by `arrive` (destination slots full)
    launches with no power gate, no launch sound and no 1 MW spike, and does not
    consume the origin's `next_launch_tick` (it calls `launch_flight` directly, not the
    queue). v1 parity (same code path there); flagging so it reads as intentional.
20. U20 (M4) — two M4 bullets are only half-live headless and the rest is M9's by the
    SPEC file layout: alt-mode cargo icons above loaded drones are NOT implemented yet
    (M9 bullet), and map dots honour `show-map-drones` at flight creation but a setting
    flip does not update flights already in the air until M9's `on_runtime_mod_setting_changed`
    handler. Settings otherwise read fresh every pass (nothing cached in upvalues).
21. U21 (M4) — quality carry-over from U17: `send()` cargo is stored without a quality
    field (normal), and docked drones stay a flat count, so a mixed-quality world would
    fly normal drones/cargo regardless of what was taken. Base-only tests; revisit when
    M5's dispatcher reads real inventory stacks.
22. U22 (M4 review) — two small judgement calls in the review fixes: (a) R23 validation
    accepts only a plain string `item_name` (the SPEC remote signature); a
    `LuaItemPrototype` or a `{name=..., quality=...}` table returns false — say if the
    remote should take those too; (b) R19's cancellation drain loops, so a pad holding
    several jobs to the same vanished destination refunds them all in one pass instead
    of one per 60 ticks — nothing in the SPEC says either way, and the official test
    only queues one.
23. U23 (M4 review, for M5 timing) — probe observation, not a bug: with the traffic
    pattern on (first_turn = last_turn = "R"), a destination pad lying straight ahead
    of the origin's runway axis gets a ~330-tile looping path (~850 flight ticks),
    vs ~470 ticks for the perpendicular geometry the official test uses. Same library
    and constraints as v1, so it is parity behaviour, but M5's dispatcher throughput
    maths and any new test steps should budget ~900+ ticks per hop. Confirm parity is
    intended (or that M5 may want to relax `first_turn` for same-axis hops).
24. U24 (M5a) — `requested_items` reads `point.filters` (the engine's COMPILED logistic
    filters) rather than walking `point.sections` by hand: it carries `count` already
    multiplied by the section multiplier, excludes inactive sections (the R13 path), and
    it is what v1's 1.1 `LuaRequestPoint.filters` was. Two consequences worth a reviewer
    glance: (a) a circuit-controlled "Set requests" section (M8) WILL show up here and
    be dispatched on — reading that as SPEC ("each request in a pad's logistic sections");
    (b) if the compiled list ever lags a same-tick `set_slot`, S4/S12 would have failed —
    they pass, so it is live.
25. U25 (M5a) — the same item requested twice on one pad (two sections, or two slots)
    is merged into ONE need (counts summed) before the shortfall is worked out. v1 kept
    separate per-filter "needs"; per-entry shortfalls would each subtract the pad's full
    holdings and could double-ship. M5b's round-robin must keep merging per (item, quality)
    or re-derive this. Flagging because it's a deliberate v1 deviation.
26. U26 (M5a) — `CompiledLogisticFilter.quality` is nil for "any quality" filters; v1's
    line (`f.quality or "normal"`) treats that as normal, so stock of other qualities is
    neither counted (`get_item_count{name, quality}`) nor shipped. Base-only tests; ties
    into U17/U21.
27. U27 (M5a) — pass order: needs are drained one at a time (`while shortfall > 0`),
    nearest supplier first, exactly the SPEC M5a wording; `pairs` iteration order across
    pads/surfaces is unspecified, which the M5a tests can't notice (one item per scenario)
    and which M5b replaces with priority + rotating round-robin. The M5b rewrite should
    reuse `find_supplier`/`stock_of`/`remote_shortfall` as-is (they are v1's).
    (U24–U27 resolved by Claude's after-M5a review: U24 (a)/(b) confirmed, U25 merging
    kept for M5b, U26 "normal" mapping kept (R47 only fixed the comment), U27 M5b will
    replace the order — reuse the three helpers.)
28. U28 (M5b) — rotation mechanism: [RESOLVED by R52, implemented in attempt 2] the
    continuing-cursor design was wrong (it repeats the starter whenever every member
    ships). The shipped code uses the strict per-pass counter as Claude ruled: a
    persistent `storage.dispatch_round` bumped once per `dispatch()` (empty passes
    included), pad offset `round % #members`, pass-local request cursor starting at
    `round % #needs` — a faithful port of v1 `dispatch_all`/`serve_level`.
29. U29 (M5b) — cursor indices: [RESOLVED with R52] indices are computed per pass from
    `storage.dispatch_round` over the current sorted lists, exactly v1's behaviour;
    membership changes between passes shift who goes first, which Claude ruled fine.
    No persisted index can point at a stale list anymore (`storage.dispatch_rot` gone).
30. U30 (M5b) — round model: SPEC says "one drone per pad per round" AND "within a pad,
    its requests take turns the same way". Each PAD gets one drone per round, and inside
    a round the pad walks its needs from its cursor until one ships (a need with no
    supplier doesn't burn the pad's round — and since R57 marks it stuck, it isn't
    retried at all this pass). Confirmed by Claude's U30 answer: v1 does the same (the
    `break` after a successful `send_one_drone`); R54's proposed test would pin it.
31. U31 (M5b) — `set_priority` returns true/false like `send` (SPEC lists no return
    value); non-numbers/NaN rejected, floats floored, out-of-range clamped to 0-255.
    Since attempt 2 it also refuses a pad whose entity is gone (R55). The lazy
    `rotation_state()` is gone with R52; the only M5b state is `storage.dispatch_round`
    (initialised in `ensure_storage`).
32. U32 (M5b attempt 2) — the round counter is GLOBAL to the mod (one counter for all
    surfaces and all priority groups), exactly like v1's single `storage.dispatch_round`.
    Claude's R52 note ("the pad offset is `round % #pads` for each priority group")
    reads that way too, but with multiple surfaces a group's starter now advances with
    dispatches triggered by traffic on ANY surface. v1 parity and rotation is still
    fair within a surface (the same round feeds all groups); flag in case a per-surface
    counter is preferred.


## Resolved (archived)
- (M3) U11: done — `scripts/remote.lua` now takes `capacity`/`payload` from
  `scripts/docking.lua`; pads.lua itself stayed M2-scoped.
- (M1) U1: placeholders are gone — `data.lua` was rewritten with the real M1 prototypes, which is
  what R1 asked for; the "M0 needs placeholders" problem never recurs from here (the file will
  always define at least the placer + pads + helpers from M1 on).

<!-- archived after M6 -->
## Changes per milestone (archived)
### M5c (2026-12-02, attempt 2: review fixes)
Fixed the two blocking implementer items from the M5c review (Codex first
pass + Claude agreement; R64/R65/R66 are test-file items marked REPLY, and
Claude's U33/U34 answers required no code change). File touched:
`scripts/dispatcher.lua` only.
- R62 + R63 (one block, Claude's prescribed v1 port): `drone_load` now sets
  the request's load PLAN on its FIRST shipment whichever mode that
  supplier is in (fill -> `per_drone`, spread -> the once-computed split
  with the floor(P*0.1) minimum) and later suppliers REUSE it — the old
  code returned `per_drone` uncached for fill, so a spread handoff after a
  fill shipment re-split the request (v1-parity break under D1), and a
  fill-after-spread handoff could bypass the plan (R63). `send_one_drone`
  now queues `min(plan, current supplier's per_drone, shortfall left,
  stock)` — the `per_drone` term was missing, letting a lower-tier supplier
  fly over its own payload when a higher-tier spread supplier had set the
  plan (R62). Comments updated to match.
- Evidence: `ftest --milestone M5c` run 1 (this attempt): `RESULT: M5c
  PASSED` (pass=210 fail=0 pending=0). Single-supplier scenarios are
  behaviourally untouched by the fix (within one force `per_drone` equals
  the plan's own cap, and fill's cached plan equals its old per-call
  return), so rows 1-5 and G pass unchanged, as Claude predicted.
- U33/U34: Claude answered both in the review — keep truthiness coercion in
  `set_fill`, keep `floor` for the 10% floor ("never less than 10%" reads
  as "never less than floor(10%)"). Moved to Resolved; no code change.

### M5c (2026-12-02, attempt 1)
Loads and the automatic pass (issue #15). Open review items first: R61 was the
only unmarked implementer item (Claude's after-M5b, nit) — done, see below.
Files touched: `scripts/dispatcher.lua` (load modes, `set_fill`, R61),
`control.lua` (one `on_nth_tick(60)` registration + require), `scripts/remote.lua`
(`set_fill`), REVIEW.md marker, this file. No data/settings/locale change, no
new storage field (`fill` was pre-filled false by M2's `register_pad`, and
`pad()` has reported it since M2), test files untouched. Rule 7 holds: only
control.lua registers; `scripts/dispatcher.lua` registers nothing.

- `scripts/dispatcher.lua` — supplier load modes (SPEC M5c), all in
  `drone_load` (new) + one changed line in `send_one_drone`:
  - "fill" (`set_fill(unit, true)`): load = items per drone — `min(ipd,
    shortfall left, stock)` is exactly the M5a rule, unchanged.
  - "spread" (default, `fill == false`): `load = min(ipd, max(10% of ipd,
    ceil(shortfall / docked)))` worked out ONCE when the request's first drone
    is loaded, stored on the pass-local `need.load` (need tables are rebuilt
    every pass, so the plan always uses that pass's live shortfall and docked
    count); each drone then carries `min(load, shortfall left, stock)`. Row 1's
    delivery check proves the once-not-per-drone semantics: coal P=125, 250 over
    4 drones lands as sorted {61,63,63,63}, not {63,63,62,62}.
  - The 10% floor is `math.max(1, math.floor(per_drone * 0.1))` — floor, and
    min 1 (see U34; for row 3's sulfur P=250 floor and ceil agree).
  - `dispatcher.set_fill(unit_number, on)` (remote, SPEC M5c row): same
    live-entity guard as `set_priority` (R55), coerces `on` through Lua
    truthiness to a strict boolean, returns true/false (U33).
  - R61: `dispatch` now fills `pass.lookup[data.id]` from the merged need keys
    it has already computed (identical key set to the old lazy `request_lookup`
    build), so `request_lookup` never re-reads compiled filters during a pass —
    matters now the pass runs every 60 ticks. The redundant second
    `table.sort(members, ...)` is deleted (members are id-sorted by
    construction; comment says so).
- `control.lua` — `script.on_nth_tick(C.DISPATCH_INTERVAL, dispatcher.dispatch)`
  (interval 60 already in constants). Deliberately the SAME function object as
  the remote `dispatch()`, per the M5b forward note: automatic passes bump the
  same `storage.dispatch_round`, so pad/request rotation carries across
  automatic passes with no extra state.
- `scripts/remote.lua` — `set_fill = dispatcher.set_fill` added to the
  `wp-long-haul` interface (SPEC remote table, M5c row).
- Automatic-pass safety for the earlier files (why 210/210 still passes):
  every M5a/M5b request+`dispatch()` pair runs in one step handler (one tick),
  suppliers there hold one docked drone and stay unpowered, so an extra
  scheduled pass can only re-derive shortfall 0 from the queue-time
  reservations and ship nothing; M5b even comments on the automatic pass in
  S7. M5a/M5b load totals are unchanged by the modes (their shortfalls fit one
  drone's load; the file header says so and M5a S13/S16 re-derive the same
  loads under both modes).
- Evidence: `ftest --milestone M5c` run 1: `RESULT: M5c PASSED` (pass=210
  fail=0 pending=0) — all 22 `[M5c]` checks green first run, incl. row 1's
  once-computed split arrival sequence {61,63,63,63}, row 2's 2 full drones /
  2 still docked, row 3's 10% floor (3 jobs at 25 each, 7 docked), row 4's
  fill-vs-spread under a half load plus `set_fill(..., false)` landing, the
  review's scenario G cap-to-P + stock-term split {50,100}, and row 5's hard
  timing bounds (same tick 0 queued, first automatic job by T+50, state frozen
  through T+55, second job by T+60). No error/warning/traceback lines in
  factorio-current.log; "the whole step sequence finished".
- Deliberately NOT done (later milestones): rebalance/hubs beyond the
  `last_supply_tick` write (M6), GUI switch (M7), blueprint tags `wp_fill`
  (M9).


## Resolved (archived)
- (M5c) U33: Claude's ruling after M5c — KEEP the truthiness coercion in
  `set_fill` ("a two-state mode has no nonsense value worth refusing"; the
  M7 switch always passes a boolean). No code change.
- (M5c) U34: Claude's ruling after M5c — KEEP `math.max(1, math.floor(per_drone * 0.1))`.
  It is v1 parity (v1 line 1133) and the SPEC test plan's `m = floor(P / 10)`
  uses it; "never less than 10%" reads as "never less than floor(10%)".
  Claude will tighten the SPEC wording; R65 asks the TEST to pin this
  (P=125 case), not the mod. No code change.


<!-- archived after M7a -->
## Changes per milestone (archived)
### M6 (2026-12-02, attempt 1)
Rebalancing (issue #7). No open implementer items in REVIEW.md (R62/R63 were
marked DONE last attempt; R64–R68 and the M6 test-ideas section are test-owner
items). Files touched: `scripts/rebalancing.lua` (new), `scripts/flights.lua`
(`queue_empty` primitive), `control.lua` (one `on_nth_tick(300)` registration +
require), `scripts/remote.lua` (`rebalance`), this file. No data/settings/locale
change, no new storage field (`last_supply_tick` has been written by M5a's
`send_one_drone` since then; `register_pad` leaves it nil per R40 and the hub
predicate treats nil as "not a hub"). Rule 7 holds: 300 is a fresh interval, one
registration, in control.lua only.

- `scripts/flights.lua` — `flights.queue_empty(origin, dest, kind)` (new, next
  to `queue_delivery`): a docked drone leaves the origin, an EMPTY job
  `{dest_id, kind}` queues on the runway, the destination counts it inbound at
  queue time (same R24 reservation as deliveries, so `free_room` stays honest).
  No cargo, so `process_launches` skips the 1 MJ gate — empty drones leave
  unpowered pads (M4), which is what the whole test plan rides on.
- `scripts/rebalancing.lua` (new) — `rebalancing.rebalance()`, v1's
  `rebalance_all` ported (reference control.lua 1251-1289):
  - hub = `last_supply_tick ~= nil and game.tick - last_supply_tick <
    C.HUB_MEMORY` (18000; SPEC's exact strict `<`);
  - one snapshot of hubs per surface (hubs never send, so it stays valid);
  - senders: live non-hub pads with `drones > C.RESERVE_DRONES`, sorted by pad
    id; each keeps 2 and sends the surplus to same-surface hubs nearest-first
    (`distance_sq`, tie-break id), `min(excess, free_room(hub))` drones each,
    each one empty "rebalance" job via `flights.queue_empty`. Negative room
    (research reversed) sends 0, like v1's `moved > 0` guard.
  - Two deliberate hardenings over v1 (both flagged, see U35): pad-id-ordered
    sender iteration instead of v1's `pairs()` loop, and an id tie-break in the
    hub distance sort — multiplayer-desync-safe, same results for every case
    the tests cover (single active sender, distinct distances).
- `control.lua` — `script.on_nth_tick(C.REBALANCE_INTERVAL,
  rebalancing.rebalance)` (300 already in constants), the SAME function object
  the remote runs, like the dispatch pair.
- `scripts/remote.lua` — `rebalance = rebalancing.rebalance` (SPEC remote
  table, M6 row; returns nil, like v1's remote closure — U36).
- Evidence: `ftest --milestone M6` run 1: `RESULT: M6 PASSED` (pass=224
  fail=0 pending=0) — all 14 `[M6]` checks green first run: row 5 (full hub
  room 0 + other surface ignored), row 1 (5 → nearest hub only), row 2 (5+5
  split, then all 8 refills to H2b because H2a's inbound reserve its room),
  row 3 (never-supplied N3 skipped), row 4 (hubs keep drones), row 7 (auto
  drop 90 ticks after the hub appears, refill held T1+30…T1+290, second drop
  exactly at T1+300), row 6 (hub at T+17000, expired by T+18060, H6b received
  all 7). M0–M5c still pass with the 300-tick handler live (earlier suites
  keep suppliers ≤2 docked or primed, as their headers anticipated). No
  error/warning/traceback lines in factorio-current.log.
- Deliberately NOT done (later milestones): GUI role label "hub/outpost" (M7),
  network-drones statistics (M8), alt-mode/blueprint side effects (M9).


## UNSURE (archived)
- (M6) U35: the only place v2's rebalancer deviates from v1 is determinism:
  senders iterate pad-id-sorted (v1's `pairs()` order) and the hub sort
  tie-breaks on id. Only observable when two surplus pads compete for the same
  hub room or two hubs sit at exactly one distance — no test check covers
  either, and the SPEC only fixes the nearest-first order. Kept because the
  dispatcher's R52 precedent (fixed iteration order) makes the same call.
- (M6) U36: remote `rebalance()` returns nil (v1's remote closure did; SPEC
  lists no return value for it, unlike `send`). Left as-is unless a test or
  GUI caller ever needs a result.



<!-- archived after M7b -->
## Changes per milestone (archived)
### M7a (2026-12-02, attempt 2 — review fixes)
Fixed the open M7a review items (R75 blocking; R81 nit; R80 verified). No other
files touched; no data/settings/locale/storage-shape changes.

- R75 — stale `storage.open` entries: `on_gui_closed` is not raised when the engine
  closes a GUI on death, disconnect or a controller switch, so the old `refresh`
  (which only checked frame + pad validity) could keep a panel and its entry alive
  for a player who no longer had the pad open — and a bare `container_gui` anchor
  would then show it beside every later chest GUI, while a rotation could force the
  pad open on that player.
  - `scripts/gui.lua` `refresh`: one `destroy(player)` guard now covers four stale
    states — frame absent, entry absent (frame/entry must live and die together),
    pad gone/invalid (the attempt-1 hardening), and `player.opened ~= data.entity`
    (Claude's prescribed check; verified live by the 30-tick refresh passes in rows
    3–4 and 6: entity userdata compares equal across handles in 2.1.25).
  - `scripts/gui.lua` `update`: entries whose `game.get_player` is nil (deleted
    players) are pruned instead of skipped forever.
  - `scripts/pads.lua` `rotate_pad`: a stale entry is recorded as a viewer only if
    `viewer.opened == old`, so a rotation that beats the next refresh pass can't
    reopen a pad for a player who lost the GUI silently.
- R81 — `scripts/gui.lua` `build`: the frame's anchor now carries
  `names = C.PAD_NAMES` (the four `wp-long-haul-pad-*` prototypes, already collected
  once in constants.lua), so the relative frame can only ever appear next to a
  launch pad's GUI, never a wooden chest's.
- R80 — verified only: Claude replaced the `role-tooltip` placeholder with final
  text in the same review round; `locale/en/locale.cfg:66` now says hubs keep
  *idle* drones during rebalancing for five minutes after their latest supply.
- R76–R79 (test, for Claude): marked `— REPLY: test-file item` — tests/ is
  read-only for the implementer (WORKFLOW); left for the test owner like R69–R73.
- Evidence: `ftest --milestone M7a` run 1 (attempt 2): `RESULT: M7a PASSED`
  (pass=244 fail=0 pending=0) — all 20 `[M7a]` checks green, M0–M6 unchanged, no
  script errors or tracebacks in factorio-current.log.

### M7a (2026-12-02, attempt 1)
Pad panel display half (issue #16, part of #8). No open implementer items in
REVIEW.md (R69–R73/R74 are M6/test-owner items; the "Test ideas — M7a" section is
for the test owner). Files touched: `scripts/gui.lua` (new), `scripts/docking.lua`
(`dock_now`), `scripts/flights.lua` (expose `is_powered`), `scripts/rebalancing.lua`
(expose `is_hub`), `scripts/constants.lua` (`C.MAX_SLOTS = 4`), `control.lua`
(require + two GUI event registrations + `gui.update()` inside the existing 30-tick
handler), `locale/en/locale.cfg` (13 new placeholder keys under `[wp-long-haul]`).

- `scripts/gui.lua` (new) — v1's `build_gui`/`refresh_gui`/`destroy_gui` display parts
  (reference control.lua 1287-1352 + 1408-1420), without M7b's controls:
  - `on_opened`: registered pad only — docks chest drones the same tick
    (`docking.dock_now`, SPEC "done right away"), builds the vertical frame
    `wp_long_haul_panel` in `player.gui.relative` anchored
    `{gui = logistic_container_gui or container_gui, position = right}`, records
    `storage.open[player_index]`. Other entities build nothing.
  - `on_closed` destroys the frame; `refresh` (via the shared 30-tick pass, rule 7:
    no second registration for interval 30) rewrites all five captions live from
    storage: drones-count (docked/capacity), traffic (queue count/inbound), power-ok/low
    (`flights.is_powered`, the launch gate's own predicate), network-in/out + tooltips
    (`entity.logistic_network`), role-hub / role-outpost with `RESERVE_DRONES`
    (`rebalancing.is_hub`). Slot buttons `wp_drone_slot_1..4` (style `slot_button`,
    tags `{wp_drone_slot=i}`): visible count from tier (`C.TIERS[tier].slots`), 10 per
    filled slot, empty slot `sprite=""`, `number=nil` (v1's exact choice; the test and
    REVIEW's test-idea allow either).
  - One hardening over v1: `refresh` destroys a panel whose pad left the map without
    raising a close event (v1 left the frame orphaned and stale forever).
- `scripts/docking.lua` — `docking.dock_now(data)` wraps the existing local
  `dock_drones`; no behaviour change on the 30-tick path.
- `scripts/flights.lua`, `scripts/rebalancing.lua` — exposed the existing local
  `is_powered`/`is_hub` on the module tables so the panel reads the same predicates
  the launch gate and the rebalancer use (no logic moved or changed).
- `scripts/constants.lua` — `C.MAX_SLOTS = C.TIERS[2].slots` (4): panel always builds
  four buttons, the tier hides the locked ones.
- Rule 7: `on_gui_opened`/`on_gui_closed` are new event ids with one registration
  each; the 30-tick interval keeps its single registration (the anonymous handler
  now also calls `gui.update()`).
- `defines.relative_gui_type.logistic_container_gui` does NOT exist in 2.1.25 (checked
  the runtime-api defines dump: `container_gui` is what the expression resolves to).
  The v1/SPEC `... or ...` expression is kept verbatim so 1.1-style code and future
  versions both anchor correctly.
- Evidence: `ftest --milestone M7a` run 1: `RESULT: M7a PASSED` (pass=244 fail=0
  pending=0) — all 20 `[M7a]` checks green first run (frame+anchor, 5 labels + 4
  styled tagged buttons + tier visibility, 13-drone same-tick docking + slot fill
  10/3, traffic {1,0} + 12-of-20 + power-low + role-outpost, 30-tick refresh to
  17/20 + 7 + power-ok + traffic cleared, tier-1 research → slot 3 visible + capacity
  30, close destroys the frame, in-flight inbound count {0,1} at P6, hub role +
  network-out (with tooltip) at P3, network-in (with tooltip) at P4, chest → no
  panel, sequence finished). M0–M6 all still pass (244 = 224 + 20). No script
  errors or tracebacks in factorio-current.log.
- Deliberately NOT done (later milestones): the controls row (priority textfield, fill
  switch, read-stats checkbox, stats table, slot click-to-take) = M7b; the
  statistics signals themselves = M8; blueprint/setting-change GUI side effects = M9.


<!-- archived after M8 -->
## Changes per milestone (archived)
### M7b (2026-12-02, attempt 3 — review fixes)
Fixed the open items from the M7b round-2 reviews (R92 blocking; nits R93 and R97,
both agreed by Claude). Only `scripts/gui.lua` changed — no storage-shape, registration,
locale, test or other-file changes; M7a code and `build`/`refresh` untouched.

- R92 — `sync_controls(data, except_index, what)` now takes a setting group and each
  handler pushes ONLY its own, so another viewer's in-progress priority text is never
  rewritten:
  - `"priority"` → only `wp_priority.text` (from `on_text_changed`).
  - `"fill"` → only `wp_fill_switch.switch_state` (from `on_switch_state_changed`).
  - `"stats"` → `wp_read_stats.state` plus every tagged picker's `enabled`/`elem_value`
    (from `on_checked_state_changed` and `on_elem_changed`). An unknown group syncs
    nothing (no default-to-stats fallback, so a typo can't over-sync).
  - `on_text_changed` also returns early when `tonumber(text)` is nil (cleared field) and
    syncs only when the stored priority actually moved, per Claude's note. No "commit"
    tracking / deferral (Claude: the last writer wins, that's fine).
  - Consequence the reviewer asked for: A clears the field and B flips the switch → A's
    field stays empty (B's handler only pushes `"fill"`); A types 7 → only then does B's
    field get "7".
- R93 — new local `refresh_viewers(data)` walks `storage.open` and calls `gui.refresh`
  for every live viewer of that pad id (the clicker included, so `on_click` no longer
  refreshes only the clicker). Going through `gui.refresh` keeps the R75 stale-frame
  guards, and it refreshes the labels too, which is exactly what a shared-state change
  needs. Clearing keys inside the `pairs` loop (destroy) is legal Lua (R75 precedent).
- R97 — `on_elem_changed`'s `data.read_stats == false` branch now calls
  `set_picker(event.element, data, stat)` instead of `event.element.enabled = false`, so
  the rejected pick is replaced by the stored signal in the same call (greyed out and
  truthful). That branch no longer calls `sync_controls` at all: nothing in the pad record
  changed, and the other frames were already pushed when read_stats was switched (and
  `build` greys pickers out from the start). See UNSURE U40.
- Markers re-added in REVIEW.md for the items Claude's round 2 already verified as done in
  attempt 2 (R85, R86, R87, R91 `— DONE (M7b)`; R88, R89 `— REPLY`): the orchestrator's
  restore of REVIEW.md had dropped them. Appends only — `git diff --numstat` shows
  32 insertions / 0 deletions, no review text changed.
- Evidence: `ftest --milestone M7b` run 1 (attempt 3): `RESULT: M7b PASSED`
  (pass=255 fail=0 pending=0) — all 11 `[M7b]` checks green, all 244 earlier checks
  unchanged, no script errors or tracebacks in factorio-current.log. The five input
  handlers are still desktop-only paths (D4), so the headless run cannot exercise R92/R93/
  R97; they are review-verified and pinned by R94/R96's checklist steps.
- Unchanged, on purpose: the R87 guards (`from_us`, `open_data`), the R86 `set_picker`
  quality path, the R91 clamp rewrite, and the 30-tick `refresh`, which still does NOT
  touch the controls (v1 parity; syncing there would fight the typing player).

### M7b (2026-12-02, attempt 2 — review fixes)
Fixed the open M7b review items (R85, R86, R87 blocking; R91 nit; R90 verified only;
R88/R89 are test-owner items marked REPLY). Only `scripts/gui.lua` changed — no
storage-shape, registration, locale or other-file changes; M7a code untouched.

- R87 — shared guard now fronts all five input handlers:
  - `from_us(event)`: `event.element.valid` and `event.element.get_mod() ==
    script.mod_name` (api.py confirms `get_mod()` in 2.1.25) before any name/tags
    read, so another WePlay-family mod's `wp_priority` / `wp_stat` /
    `wp_drone_slot` element can't write to our pads.
  - `open_data(event)` returns nil unless `data.entity` is valid AND
    `player.opened == data.entity` (Claude's exact prescription; same predicate
    `refresh` uses from R75) — a stale `storage.open` entry can no longer mutate a
    pad (e.g. slot click racing the pad's destruction event).
- R85 — `sync_controls(data, except_index)`: walks `storage.open`, and for every
  OTHER live viewer of the same pad id sets `wp_priority.text`,
  `wp_fill_switch.switch_state`, `wp_read_stats.state`, and each tagged picker's
  `enabled`/`elem_value` from `data`. Called at the end of all four setting
  handlers (text, switch, checkbox, elem); the editing player is skipped so their
  textfield isn't rewritten mid-typing. NOT put in the 30-tick refresh (Claude's
  ruling — it would fight the typing player). `on_elem_changed` additionally
  returns early when `data.read_stats == false` (greys that picker back out and
  syncs the other frames), so a stale-enabled picker in viewer B's frame can't
  change the pad's signal while statistics are off.
  Element lookup: named controls are not all direct children of the frame
  (`wp_priority` sits inside the priority row), so sync uses a small recursive
  `named(parent, name)` walker.
- R86 — full SignalID preserved on both paths: `on_elem_changed` stores
  `{type = value.type or "item", name = value.name, quality = value.quality}`
  (nil when cleared — cleared stays nil), and one `set_picker` helper (used by
  `build` AND `sync_controls`) assigns the same three fields back to
  `elem_value`. api.py SignalID confirms `quality` is optional, defaulting to
  normal; a picked rare-quality item signal now round-trips through storage
  instead of silently reopening as normal.
- R91 — `on_text_changed`: when the clamp changed the value
  (`data.priority ~= tonumber(text)`, e.g. type 300 → stored 255) the field is
  rewritten to `tostring(data.priority)`. A script write doesn't raise
  `on_gui_text_changed` (Claude verified), so it can't loop. Values that need no
  clamping leave the field alone ("050" stays as typed while storing 50).
- R90 — verified only: `spread-tooltip` / `fill-tooltip` in
  `locale/en/locale.cfg` already carry Claude's rewrites (supplying pad's point
  of view). No implementer work (reviewer-owned text, D3).
- R88/R89 (test, for Claude): marked `— REPLY: test-file item` — tests/ is
  read-only for the implementer; both are already covered by Claude's M7b
  desktop checklist (quality + two-viewer steps, 13-drone slot-2 step).
- Evidence: `ftest --milestone M7b` run 1 (attempt 2): `RESULT: M7b PASSED`
  (pass=255 fail=0 pending=0) — all 11 `[M7b]` checks green, all 244 earlier
  checks unchanged, no script errors or tracebacks in factorio-current.log.

### M7b (2026-12-02, attempt 1)
Panel controls (issue #17, part of #8). Files touched: `scripts/gui.lua`,
`control.lua` (five registrations), `locale/en/locale.cfg` (11 new placeholder
keys + the `drone-slot-tooltip` sentence Claude's M7a locale note asked for).
No storage-shape change: pads already carry `priority`, `fill`, `read_stats`,
`stat_signals` (M2/M5); `data.signal_cache` is only ever written here for M8.

- `scripts/gui.lua` `build` — below `drone_slots`, ported from v1 control.lua
  1353–1397, minus the `requests-hint` label (M8/M9 wording, not in SPEC M7b):
  - flow row: label + textfield `wp_priority` (`numeric`, `allow_decimal=false`,
    `allow_negative=false`, `text = tostring(priority or C.DEFAULT_PRIORITY)`,
    `style.width = 60`).
  - `line`, switch `wp_fill_switch` (`switch_state = fill and "right" or "left"`,
    spread/fill labels + tooltips), `line`.
  - checkbox `wp_read_stats` (`state = read_stats ~= false`, `default-bold`).
  - table `wp_stats` (`column_count = 2`, `horizontal_spacing = 12`): for each of
    `C.STATS` in order (ipairs, not v1's pairs) a label `stat-<stat>` (width 170)
    + choose-elem-button `elem_type = "signal"`, `tags = {wp_stat = <stat>}`,
    `enabled = read_stats`. v1 passed the value with the legacy `signal=` create
    key; here the button is created and `elem_value = {type, name}` is assigned
    (documented [RW] in 2.1.25), skipped when the stat has no signal.
- `scripts/gui.lua` — five input handlers + `open_data(event)` (v1's 1422–1473):
  text→priority clamped `C.MIN_PRIORITY..C.MAX_PRIORITY` with `math.floor`,
  switch→`data.fill`, checkbox→`data.read_stats` + enables/disables the pickers,
  elem→copies `{type, name}` into `data.stat_signals[stat]` (nil when cleared),
  click→takes the clicked slot's drones. Handlers guard on element name/tags and
  on `storage.open[player_index]`, so events from other GUIs are ignored.
  `data.signal_cache = nil` on stat changes (M8's write-only-on-change cache).
- Deviations from v1, deliberate:
  - Slot click takes *that slot's* count — `clamp(drones - (i-1)*10, 0, 10)`,
    i.e. exactly the number on the button (SPEC M7b: "that slot's drones (up to
    10)"); v1 took `min(total, 10)` whatever was clicked, so clicking an empty
    slot still pulled 10. See UNSURE U37.
  - The 30-tick `refresh` does NOT touch the controls (v1 parity: labels/slots
    only). The test plan only reads control values right after (re)build; a
    remote `set_priority` while a panel is open lands on the next reopen.
- Rule 7: `on_gui_text_changed`, `on_gui_switch_state_changed`,
  `on_gui_checked_state_changed`, `on_gui_elem_changed`, `on_gui_click` each get
  their first registration in control.lua; no module registers events.
- "Controls sit below `drone_slots`" (REVIEW.md test-idea) holds by child order.
- Verified `column_count` is a valid `table` create parameter and `vertical_align`,
  `font`, `horizontal_spacing`, `width` are valid runtime style props in 2.1.25
  (docs + api.py); M7a behaviour unchanged (anchor/R75/R81 code untouched).
- DESKTOP CHECKs for issue #12 (D4, not headless-testable): typing 300 lands 255
  (and the text self-corrects only on the next refresh-free rebuild — v1 same);
  the switch changes the mode (`pad().fill`); unticking read-stats disables the
  four pickers; picking/clearing a signal changes `stat_signals`; clicking a
  full slot gives 10 drones into the inventory (nothing when the inventory is
  full — `player.insert` returns 0 and the count is not deducted).
- Evidence: `ftest --milestone M7b` run 1: `RESULT: M7b PASSED`
  (pass=255 fail=0 pending=0) — all 11 `[M7b]` checks green first run
  (defaults 50/left/true, 2-column 8-child stats table, 4 tagged enabled pickers
  with the default virtual signals in order, set_priority(200)/set_fill(true)
  mirrored, close→change→reopen shows 7/left, numeric field flags), all 244
  earlier checks still green, no script errors in factorio-current.log.


## Resolved (archived)
- U41 (M7b attempt 3): answered by Codex in the M7b round-3 review — "The normal refresh also
  updates the docked count label and applies the existing stale-viewer guards." Kept as is;
  Claude approved the milestone (VERDICT: APPROVED).
- U40 (M7b attempt 3): answered by Codex in the M7b round-3 review — "Restoring the rejected
  picker locally is sufficient. The reject path changes no pad settings." No re-push added;
  Claude approved the milestone (VERDICT: APPROVED).
- U39 (M7b): answered by Claude after M7b — accepted. If another mod's GUI replaces the chest
  as `player.opened`, our panel isn't visible either (it's anchored to the pad's container GUI),
  so ignoring input then is correct. No change.
- U37 (M7b): answered by Claude after M7b — SPEC's wording wins; taking exactly the
  clicked slot's count (0 for an empty slot) and deducting `inserted` is correct. No
  change; `gui.on_click` keeps the attempt-1 behaviour.
- U38 (M7b): answered by Claude after M7b — Claude rewrote `drone-slot-tooltip` and the
  other M7b strings himself; nothing owed.


<!-- archived after M9a -->
## Changes per milestone (archived)
### M8 (2026-12-02, attempt 2 — review fixes)
Fixed the open items from the M8 review round (R100, R102, R106, R107 blocking; R108 nit,
done; R101 closed through R107 per Claude's narrowing; R103/R104/R105 are test-owner items
marked REPLY). Files: `scripts/circuits.lua` (main), `scripts/gui.lua`, `scripts/pads.lua`.
No new event registrations, no locale keys, no prototype or test changes.

- R100 — settings paths no longer drop the last-written fingerprint: the
  `data.signal_cache = nil` lines in `circuits.set_stats` and both in gui.lua (the checkbox
  handler and the picker handler) are gone, so the fingerprint comparison alone drives writes.
  `set_stats(unit, nil, nil)` after an outside overwrite now writes nothing on the next pass
  (nothing changed); a remap that moves the desired output still lands, because the
  fingerprint differs on its own. `pads.ensure_companions` clears `data.signal_cache`
  whenever it creates the combinator, so a re-created helper (M9b's path) republishes — this
  is the fix for the gap Claude pointed out in attempt 1's STATUS claim ("the cache is
  cleared … so the values come back after M9b re-creates the helper"), false as the code stood.
- R102 + R106 + R108 — one new validator/normaliser, `circuits.normalize_signal(signal)`,
  returns `{type, name, quality}` or nil:
  - `type` must be one of the eight 2.1.25 SignalIDTypes (api.py), mapped to its runtime
    registry — item, fluid, virtual_signal, entity, recipe, quality, space_location,
    asteroid_chunk (every table confirmed against api.py LuaPrototypes).
  - `name` must exist in that registry (so `{type = "virtual", name = "iron-plate"}` and
    `no-such-signal` are invalid), quality (a name string or a LuaQualityPrototype — both
    forms, R102) must resolve into `prototypes.quality` (`quality = 3` is invalid).
  - Anything invalid makes the WHOLE choice "no signal" for that statistic (R106), at store
    time in both setters (`set_stats`, `gui.on_elem_changed`) and again at read time in
    `gather` — a bad remote call can never reach `section.filters` and brick the save.
  - The one normalised table is used for both the fingerprint key (`signal_key`) and the
    filter value; `filter_value` is deleted, and quality is kept for every signal type, not
    just items (R108). Prototype qualities never reach storage (they are not
    saveable-object-safe), only their names.
  - The write is additionally wrapped in `pcall` (R106's optional clause): a combinator that
    cannot be written is logged once per pad (new additive field
    `data.signal_error_logged`, cleared on the next successful write) instead of raising from
    the 30-tick handler forever. See U46.
- R107 — the `wp-long-haul-drone` item is rejected as a statistic signal in every quality,
  inside `normalize_signal`: the remote stores "no signal" for that statistic, the panel
  picker refuses the pick and is restored through `set_picker` (R97's reject branch), and
  `gather` re-normalises stored choices every pass, so data saved before this fix never
  outputs it either. The pad's own statistics therefore cannot put a drone item signal on
  the pad's network, so a "Set requests" pad cannot turn them into bot drone requests
  (SPEC M3/M8). R101's in-scope half (the pad's own output) is closed by this; the external
  combinator half stands excluded by Claude's ruling.
- gui.lua now `require`s `scripts.circuits` for the shared normaliser (acyclic: circuits
  requires only constants + pads; gui was already downstream of pads).
- Evidence: `ftest --milestone M8` run 1 (attempt 2): `RESULT: M8 PASSED`
  (pass=276 fail=0 pending=0) — all 21 `[M8]` checks green (row 3's silent remap, row 4's
  add-up and row 5's unchanged-pass overwrite survival all hold with the fingerprint no
  longer force-cleared), all 255 earlier checks unchanged, no script errors or tracebacks in
  factorio-current.log. The new validation/reject paths are remote/GUI paths M8.lua does not
  exercise with bad data (those checks are R103–R105 for the test owner); they are
  review-verified.

### M8 (2026-12-02, attempt 1)
Circuit network (issue #9). Files: `scripts/circuits.lua` (new), `control.lua` (one call
added to the existing 30-tick bookkeeping handler), `scripts/remote.lua` (`set_stats`),
`scripts/dispatcher.lua` (the two-line `is_shippable` guard, see U43). No storage-shape
change: pads already carry `signals`, `read_stats`, `stat_signals` (M2/M5) and
`signal_cache` (written by M7b's handlers, first used here). No locale keys, no prototype
changes, no new event registrations.

- `scripts/circuits.lua` `update()` — the 30-tick pass (SPEC M8). Per pad: available =
  `data.drones`, at_pad = docked + `#data.queue` (jobs still waiting on the runway),
  inbound = `data.inbound_drones` (drones flying here), network = every drone on the pad's
  surface. `surface_totals()` computes the network number once per surface per pass
  (docked + waiting at every pad on that surface + every flight in the air on it), so a
  pad on another surface (E in the test plan) is never counted — same shape as v1's
  `script.on_nth_tick(30)` totals. Drones parked in a chest (over capacity) are inventory
  items, not network drones (v1 parity).
- Statistics are summed per chosen signal in `C.STATS` order, so two statistics on one
  signal add up (row 4: available + network = 9 on signal-A), a statistic with no signal is
  not output, and `read_stats` off produces an empty set ("outputs nothing").
- Write-only-on-change (SPEC: "the pad remembers what it last wrote"): a fingerprint
  (`type|name|quality=count;…`) lives in `data.signal_cache`; the combinator is rewritten
  only when it moves. `nil` means "must write" — gui's checkbox/picker handlers already set
  it to nil, and so does `set_stats` and a pad whose combinator has gone missing (so the
  values come back after M9b re-creates the helper). The cache is updated only after a
  successful write, so a pad that could not be written is retried next pass.
- `write_section` writes the first section of the pad's hidden `wp-long-haul-pad-signals`
  combinator (created by `pads.ensure_companions`, M2, script-wired to the pad):
  `section.filters = {…}` (assigning replaces the section's filters in 2.1.25), then a sweep
  clears any index we did not write. The sweep is belt-and-braces for the same outcome, and
  it is what makes an empty write silent. Verified by row 5: an outside `signal-Z = 99`
  survives a 30-tick pass while the values are unchanged, and the whole section is replaced
  once they move.
- Quality rides through (R86: "M8 and M9 will then carry the quality through for free"):
  an item signal picked at a non-normal quality is written with that quality and is a
  separate fingerprint key; virtual signals are written without a quality (which reads as
  normal anyway).
- `set_stats(unit_number, read_stats, signals)` (SPEC remote table): `false` unless the unit
  number is a live registered pad (the same guard `dispatcher.set_priority`/`set_fill`
  use); `read_stats` nil leaves the flag alone (row 3's second call); a `signals` table
  REPLACES all four choices, and a missing or nameless entry means that statistic gets no
  signal. Values are stored as full SignalIDs, so the panel's pickers and the wire agree.
- control.lua: `circuits.update()` runs inside the existing `BOOKKEEPING_INTERVAL` handler
  (rule 7: still one registration for that interval, now four modules), after
  `docking.update` so drones that just docked reach the wire in the same pass, and before
  `gui.update` so a live panel and the wire agree.
- `scripts/dispatcher.lua` `requested_items` now ignores compiled request filters that are
  not item signals (`is_shippable`), because M8 is what puts drone statistics on a pad's own
  circuit network and a pad in "Set requests" mode compiles its requests from that network.
  `items_per_drone` and the inventory/network `get_item_count` reads take an item name, so a
  virtual signal sneaking into the need list would be chased as cargo and then rejected by
  the API. Flagged as U43 (it touches an M5 file).
- DESKTOP CHECKs for issue #12 (D4, not headless-testable): a pad set to "Set requests" from
  a circuit still takes item requests from the wire, and its own drone statistics never turn
  into drone requests. Why the code is safe to read that way: the four default statistics are
  virtual signals (never the `wp-long-haul-drone` item), M3's `strip_drone_requests` removes
  a hand-made drone request from manual sections, the dispatcher ignores non-item filters
  (U43), and M8 writes only to the combinator — the requester point's circuit-controlled
  section is not `is_manual`, so a script cannot edit it by design (2.1.25 docs) and we never
  try.
- Evidence: `ftest --milestone M8` run 1: `RESULT: M8 PASSED` (pass=276 fail=0 pending=0)
  first run; run 2 after the U43 guard: `RESULT: M8 PASSED` (pass=276 fail=0 pending=0). All
  21 `[M8]` lines green (rows 1–5: defaults with another surface excluded, waiting job +
  inbound + network total, `read_stats` off silent and `nil` preserving off, two statistics
  on one signal = 9, non-pad returns false, in-flight values, signal-Z surviving an unchanged
  pass and being replaced after a change, whole sequence finished), all 255 earlier checks
  unchanged, no script errors or tracebacks in factorio-current.log.


## UNSURE (archived)
- U45 (M8 attempt 2): `gui.on_elem_changed` treats any elem_value that fails
  `normalize_signal` the same way as the drone item (R107's path): the pick is refused,
  restored through `set_picker`, nothing changes. With a 2.1.25 signal picker only the
  drone item can realistically fail validation (the picker offers existing prototypes, and
  its quality form is exactly what R102 normalises), so distinguishing "rejected by policy"
  from "impossible value" (e.g. logging the latter) seemed like dead weight. One branch if a
  reviewer wants it.
- U46 (M8 attempt 2): `data.signal_error_logged` is a new pad-record field I invented for
  R106's optional `pcall` clause ("logged once rather than erroring every pass"). SPEC's
  Storage block is explicitly a suggestion and the field is additive and self-clearing on
  the next successful write; remove it (log every failed pass instead) if that reads as
  scope creep.



## Resolved (archived)
- U42 (M8): answered by Claude in the after-M8 review — accepted (`~= false` matches the
  panel; every pad record sets the flag). No change.
- U43 (M8): answered by Claude — keep the `is_shippable` guard ("It does nothing for item
  filters... It's in scope: M8 is what puts signals on the pad's wire"). No change; and
  R107's drone-item rejection now closes the real request-poisoning route.
- U44 (M8): answered by Claude — accepted; a non-table `signals` is ignored, R106 handles
  bad entries *inside* the table (implemented this round).


<!-- archived after M9b -->
## Changes per milestone (archived)
### M9a (escalation)

- R129 — `scripts/blueprints.lua` returns the destination pad and the setting
  groups to sync. The existing paste event in `control.lua` passes them to
  `gui.sync_pad` in `scripts/gui.lua`, which uses the existing controls sync for
  every viewer of the destination pad.
- A paste always refreshes the statistics checkbox, signals and picker enabled
  state. Fill and priority refresh only when their effective values change,
  preserving draft priority text when the stored priority stays the same.
- The M9a suite passed with 293 checks, including all 16 M9a checks.
  R130 (multiplayer panel update) and R131 (non-normal request quality) remain
  unverified desktop checks 4 and 6 under D4.

### M9a (2026-12-03, attempt 3 — review fixes)
Fixed the open items of the second after-M9a round (Codex first pass: R124 blocker,
R125/R126 nits; Claude: R128 nit, and rulings that R125 collapses to one `entity.valid`
line and R127 is a desktop/test-owner item). Files: `scripts/blueprints.lua` only.
No new registrations, no locale keys, no other module touched.

- **R124 (blocker) — `on_setup_blueprint` wire filter**: the tuple test now reads
  `converting[wire[1]] or converting[wire[3]]`. Verified with api.py: the 2.1.25
  `BlueprintWire` concept is `{source_entity_number, source_wire_connector_id,
  target_entity_number, target_wire_connector_id}`, so the old `wire[2]` read a
  connector id (small ints 1/2) as an entity number — an unrelated red/green wire
  died whenever a pad was blueprint entity 1 or 2 (pads are often first), while a
  wire *targeting* a pad survived with a connector the placer lacks, which could
  make the single guarded `set_blueprint_entities` write fail and leave the whole
  blueprint with raw chest entries. Both entity-number fields are compared now;
  pad-incident wires are still dropped per Claude's R122 decision.
- **R125 (nit, Claude's exact one-line form)** — `apply_request_sections`:
  `if not entity.valid then return end` at the top of the
  `for _, saved in ipairs(sections)` loop. `set_slot` raises
  `on_entity_logistic_slot_changed` instantly (api.py confirms), so another mod
  could destroy the pad mid-loop and `group_is_new(entity.force, …)` would then
  read an invalid entity outside any guard. Nothing more, as Claude prescribed.
- **R126 (nit)** — `blueprint_holder`: both `LuaItemStack` paths (`event.stack`,
  `player.blueprint_to_setup`) check `valid` before `valid_for_read` (api.py
  documents the two properties separately), so a stale handle falls through to the
  next holder instead of raising.
- **R128 (nit)** — the `set_slot` failure log prints `saved_filter.name` (the
  filter's signal name); `saved` is the section and has no `name`, so the old line
  always logged `nil`.
- **R127** (test/desktop item for the test owner) marked REPLY; headless cannot
  raise `on_player_setup_blueprint` (Claude's own note), and the R124 fix is
  exactly the behaviour the proposed fixture checks.
- Evidence: `ftest --milestone M9a` run after the fixes: `RESULT: M9a PASSED`
  (pass=293 fail=0 pending=0) — all 16 `[M9a]` checks green, all 277 earlier
  checks unchanged, no script errors or tracebacks in factorio-current.log.
  The save half itself remains review + desktop only (D4); Claude's desktop
  checks 1–5 stand.

### M9a (2026-12-03, attempt 2 — review fixes)
Fixed the open items of the after-M9a round (R115, R116, R117, R118 blocking; R122
the prescribed rewrite, which absorbs R115; R123 nit, taken; R119–R121 are test-owner
items marked REPLY). Files: `scripts/blueprints.lua` only — `control.lua`'s routing
and every other module are untouched, so the event registrations, M8's approved code
and all earlier checks stand as reviewed. No locale keys, no new registrations.

- **R122 (and R115) — `on_setup_blueprint` rewritten** as one pass over the
  snapshot plus one guarded write. Each entry whose name is in `C.DIR_BY_PAD` is
  rebuilt from scratch as `{entity_number, name = C.PLACER, position, direction,
  quality, mirror, tags = merged}`; `merged` copies the entry's existing `bp.tags`
  first and then sets the five `wp_*` keys (fill/priority/read_stats/stat_signals
  only when the pad record resolves — R118; `wp_request_filters` always from
  `bp.request_filters`). The container-only fields (`control_behavior`, filters,
  `bar`, `request_filters`, `items`, `wires`) are left behind — BlueprintEntity has
  no simple-entity variant carrying them — and SPEC's "clear request_filters and
  bar" is satisfied by construction. Non-pad entries are kept, with every wire
  tuple touching a converted pad dropped from their `wires` (nil if that empties
  the list). The whole list is submitted once through
  `pcall(holder.set_blueprint_entities, ...)`; a failure `log()`s and leaves the
  blueprint exactly as the game made it. All `set_blueprint_entity_tags` calls are
  gone, which kills R115's snapshot-overwrites-tags bug. If no entry converts the
  handler writes nothing at all.
- **R118 — `blueprint_holder`** gained the third fallback
  `player.blueprint_to_setup` (api.py: `LuaPlayer.blueprint_to_setup:
  LuaItemStack`), guarded by `valid_for_read and is_blueprint`; a missing/unusable
  `event.mapping` no longer aborts the conversion — pads still become placers
  carrying their serialized requests, and the settings tags are written only when
  `real.valid and real.name == bp.name and pads.get_data(real)` all hold.
- **R116 — `request_filter`** (build side): zero-minimum filters are restored.
  `count >= 1` writes `min` and takes `comparator = "="` with quality defaulted to
  `"normal"` when absent (v1's fallback; 2.1.25 makes both mandatory there).
  `count == 0`/absent passes the saved `comparator` (when a string) and the
  resolved `quality` through inside `value` and keeps `max_count` as `max`.
  U48's premise was wrong (the comparator lives inside the SignalFilter, not at
  the LogisticFilter top level) — the code and its comment now say so. The signal
  still goes through `circuits.normalize_signal` (unknown prototype / bad quality /
  drone item → filter dropped), so M3/R107 holds either way. Rejected
  `set_slot`/multiplier writes are `log()`ged with the reason — "diagnosable".
- **R117 — multiplier**: the `math.floor(multiplier)`/`>= 1` coercion is gone. A
  saved finite float (`== itself`, `> 0`, `~= math.huge`) is assigned to
  `section.multiplier` as it is (1.5 stays 1.5, 0.5 reaches the engine's own
  range check) inside the existing pcall.
- **R123 (optional, taken)**: `group_is_new(force, name)` calls
  `force.get_logistic_group(name, type)` (api.py-confirmed) for BOTH
  `defines.logistic_group_type.roboport` and `.with_trash`.
  `apply_request_sections` writes a named-group section's saved
  filters only when the group did not exist on the force before `add_section`
  (brand-new group, sole member, nobody shared to disturb); existing groups keep
  R12's skip, and a failing/absent check reads conservative ("exists" → skip).
  Note the group probe runs *after* the pad's manual sections were cleared, so a
  group this pad was the last member of correctly counts as new (it is
  re-created). Flagged as U51 (group-type ambiguity).
- Test items R119–R121 (for the test owner, non-blocking per Claude) marked
  REPLY; the code is ready for the fixtures they propose (sparse slot indices,
  fractional multipliers, max-only rows, new-group filter import, disabled-source
  second paste). R121 maps onto Claude's desktop checks 1–3.
- Evidence: `ftest --milestone M9a` runs 1 and 2 (run 2 after the both-group-type
  probe refinement): `RESULT: M9a PASSED`
  (pass=293 fail=0 pending=0) — all 16 `[M9a]` lines green (row 1 east pad with
  both sections, multiplier 2 and the silent combinator, rows 2–4 unchanged), all
  277 earlier checks unchanged, no Error/traceback lines in factorio-current.log.
  The rewritten save half itself stays review + desktop only (D4): headless
  Factorio cannot set up a player blueprint, exactly why R115's bug survived the
  first green run.

### M9a (2026-12-03, attempt 1)
Blueprints and settings paste (issue #18). Files: `scripts/blueprints.lua` (new),
`scripts/pads.lua` (pads.on_built / swap_placer now *return* the registered pad record —
no behaviour change), `control.lua` (the five build registrations go through one
`route_built` wrapper that also calls blueprints; two new event registrations:
`on_player_setup_blueprint`, `on_entity_settings_pasted`). No locale keys, no prototype
or settings changes, no new nth_tick intervals (rule 7 holds: one handler per event id).

- **Building**: every build/revive event carries `tags` (2.1.25: `on_built_entity`,
  `on_robot_built_entity`, `on_space_platform_built_entity`, `script_raised_revive` —
  not `script_raised_built`, which has no tags field). `route_built` takes the record
  `pads.on_built` now returns and hands it the raw tags: `wp_fill` (Lua truthiness),
  `wp_priority` (number, floored, clamped 0–255 like `dispatcher.set_priority`),
  `wp_read_stats` (Lua truthiness), `wp_stat_signals` (REPLACES all four choices, each
  through `circuits.normalize_signal` — same R106 validation and R107 drone-item
  rejection as remote `set_stats`), and `wp_request_filters` (BlueprintLogisticSections
  shape): all manual sections of the fresh pad are removed and the saved ones re-added
  in order with their filters, `multiplier` and `active` flag (clear-then-rewrite as
  `pads.write_sections` does for rotation). Each filter's signal goes through
  `normalize_signal` (unknown prototype / bad quality / the drone item → the filter is
  dropped, so a blueprint can never put a drone request on a pad, SPEC M3), `count` →
  `min`, `max_count` → `max`. `trash_not_requested` is applied when boolean. Without
  tags the M2 defaults stand (row 3). Section writes are pcall-guarded: a hand-made
  bad tag costs that section, not the build.
- **Copy-paste**: `on_entity_settings_pasted` copies `fill`, `priority`, `read_stats`
  and a fresh plain `stat_signals` table (re-validated, so D never aliases S's table)
  from source to destination; both ends must resolve to registered pads, and the game
  itself carries the logistic requests and circuit settings.
- **Saving** (`on_player_setup_blueprint`, review + desktop only per D4): holder is
  `event.stack` when it is a blueprint, else `event.record` (the docs say the record
  being reassigned is writable even from the "my blueprints" shelf). For each entry
  whose name is a pad prototype, `event.mapping.get()` (entity_number → real entity)
  resolves the storage record; the entry gets
  `set_blueprint_entity_tags{wp_fill, wp_priority, wp_read_stats, wp_stat_signals,
  wp_request_filters = bp.request_filters (as the blueprint stored them)}`, becomes the
  placer with the pad's direction, and its `request_filters` and `bar` are cleared;
  then `set_blueprint_entities(entities)` writes the set back. The pads themselves are
  untouched.
- Review items: the after-M8 round is APPROVED with no open blockers. R109 (sort the
  fingerprint keys) is Claude's optional nit; left undone deliberately — circuits.lua is
  an approved M8 file and a write-order change there could churn M8's passing checks
  without fixing anything the SPEC requires. R110/R111 are closed by Claude's rulings,
  R103–R105/R112–R114 are test-owner items.
- Evidence: `ftest --milestone M9a` run 1 and run 2 (after the item/fluid type guard):
  `RESULT: M9a PASSED` (pass=293 fail=0 pending=0) — all 16 `[M9a]` lines green (row 1
  tagged east pad incl. both sections and the silent combinator, row 2 tagged signals
  only, row 3 defaults, row 4 paste + pasted statistics on the wire), all 277 earlier
  checks unchanged, no script errors or tracebacks in factorio-current.log.


## Resolved (archived)
- U51 (M9a attempt 2): answered by Claude in the second after-M9a round — accepted,
  "checking both group types is the right call... Leave the code as it is either way."
  Desktop check 5 (his new one) pins which group type requester sections register
  under; until then the both-type probe stays.
- U47 (M9a): answered by Claude's R122 — build clean placer entries from scratch,
  drop the pad's wires, one guarded `set_blueprint_entities`. Implemented in attempt 2
  (no leftover container fields at all, so the "engine tolerates them?" question is
  moot; the guarded write logs instead of erroring).
- U48 (M9a): premise was wrong per Claude's R116 answer — the comparator lives inside
  `value` (SignalFilter), not at the LogisticFilter top level. Attempt 2 passes it
  there: "=" (mandatory) for min >= 1 rows, saved comparator for zero-min rows.
- U49 (M9a): answered — accepted, and improved by R123 (taken in attempt 2): a
  brand-new force group's saved filters are now written (nobody shares it yet);
  pre-existing groups keep the skip. See U51 for the group-type caveat.
- U50 (M9a): superseded by R117 — no floor, no clamp to 1; the saved finite float
  goes to the property unchanged inside the pcall and the engine enforces its range.

