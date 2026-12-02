# STATUS.md
Owner: the implementing model. Update at the end of every milestone.

Model: qwen/qwen3.8-flash (via Hermes junior profile)
Started: 2026-12-02

## Milestones
| Milestone | Issue | State | Last RESULT line |
|---|---|---|---|
| M0 | #1 | done (attempt 1, run 2) | `RESULT: M0 PASSED` (pass=19 fail=0 pending=51) |
| M1 | #2 | done (attempt 1, run 1) | `RESULT: M1 PASSED` (pass=77 fail=0 pending=21) |
| M2 | #3 | done (attempt 2: review fixes R6–R10, run 1) | `RESULT: M2 PASSED` (pass=92 fail=0 pending=11) |
| M3 | #4 | done (attempt 2: review fixes R13–R15, run 1) | `RESULT: M3 PASSED` (pass=103 fail=0 pending=0) |
| M4 | #5 | done (attempt 2: review fixes R19, R21-surface, R22, R23 + nits R29-R31) | `RESULT: M4 PASSED` (pass=128 fail=0 pending=0) |
| M5a | #13 | done (attempt 2: review fixes R46, R40, R47 + R39 split; R38/R37 in attempt 1) | `RESULT: M5a PASSED` (pass=168 fail=0 pending=0) |
| M5b | #14 | done (attempt 2: review fixes R52, R55, R57; R53/R54/R56 test items marked REPLY) | `RESULT: M5b PASSED` (pass=188 fail=0 pending=0) |
| M5c | #15 | done (attempt 2: review fixes R62, R63; R64/R65/R66 test items marked REPLY) | `RESULT: M5c PASSED` (pass=210 fail=0 pending=0) |
| M6 | #7 | done (attempt 1, run 1) | `RESULT: M6 PASSED` (pass=224 fail=0 pending=0) |
| M7 | #8 | not started | |
| M8 | #9 | not started | |
| M9 | #10 | not started | |

## Changes per milestone
(Newest first: what you changed and why. Add, don't overwrite.)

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

## UNSURE
- (M6) U35: the only place v2's rebalancer deviates from v1 is determinism:
  senders iterate pad-id-sorted (v1's `pairs()` order) and the hub sort
  tie-breaks on id. Only observable when two surplus pads compete for the same
  hub room or two hubs sit at exactly one distance — no test check covers
  either, and the SPEC only fixes the nearest-first order. Kept because the
  dispatcher's R52 precedent (fixed iteration order) makes the same call.
- (M6) U36: remote `rebalance()` returns nil (v1's remote closure did; SPEC
  lists no return value for it, unlike `send`). Left as-is unless a test or
  GUI caller ever needs a result.

## Resolved
- (M5c) U33: Claude's ruling after M5c — KEEP the truthiness coercion in
  `set_fill` ("a two-state mode has no nonsense value worth refusing"; the
  M7 switch always passes a boolean). No code change.
- (M5c) U34: Claude's ruling after M5c — KEEP `math.max(1, math.floor(per_drone * 0.1))`.
  It is v1 parity (v1 line 1133) and the SPEC test plan's `m = floor(P / 10)`
  uses it; "never less than 10%" reads as "never less than floor(10%)".
  Claude will tighten the SPEC wording; R65 asks the TEST to pin this
  (P=125 case), not the mod. No code change.

