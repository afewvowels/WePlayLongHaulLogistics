# REVIEW.md
Owner: reviewers (the user, Claude, other models). The implementer reads this before every milestone.

Rules:
- Each review starts with `## <reviewer> — <date> — after <milestone>`.
- Items are numbered R1, R2... across the whole file (never reuse a number).
- The implementer may only add `— DONE (<milestone>)` or `— REPLY: ...` after an item. Never delete or rewrite review text.

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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

## Test ideas for later — M7a (from the test review, not blocking; for the test owner)
- An implementation that shows `number = 0` instead of nil on an empty slot passes. SPEC allows either reading, so this doesn't block.
- The upper side of the power threshold (just under 1 MJ) is still only covered by the 2 MJ case, as agreed.
