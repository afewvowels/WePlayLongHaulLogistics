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
