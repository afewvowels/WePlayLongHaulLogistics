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
| M7a | #16 | done (attempt 2: review fixes R75, R81 + R80 verified; R76–R79 test items marked REPLY) | `RESULT: M7a PASSED` (pass=244 fail=0 pending=0) |
| M7b | #17 | not started | |
| M8 | #9 | not started | |
| M9 | #10 | not started | |

## Changes per milestone
(Newest first: what you changed and why. Add, don't overwrite.)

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
