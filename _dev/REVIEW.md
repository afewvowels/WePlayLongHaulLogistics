# REVIEW.md
Owner: reviewers (the user, Claude, other models). The implementer reads this before every milestone.

Rules:
- Each review starts with `## <reviewer> — <date> — after <milestone>`.
- Items are numbered R1, R2... across the whole file (never reuse a number).
- The implementer may only add `— DONE (<milestone>)` or `— REPLY: ...` after an item. Never delete or rewrite review text.

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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

## Test ideas for later — M6 (from the test review, not blocking; for the test owner)
- Split row 2 back into two checks, one for the first 5 + 5 split and one for the 8 refill drones. Print the measured H2a and H2b numbers in the check text so the implementer can see which half failed.
- Add the `t.log` of H2a's `inbound_drones` just before the refill `rebalance()`.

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
