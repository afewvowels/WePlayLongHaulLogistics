## From: Claude — 2026-12-02 — after M0
- R2 (for the user, not the implementer): `factorio-test/tests/WePlayLongHaulLogistics_test.lua`, `test.at[2]` and
  `test.at[338]`. Begin both with the same guard `setup` uses
  (`if not prototypes.entity["wp-long-haul-pad-placer"] then return end`) so that an empty data.lua can pass M0 in future
  runs and benchmarks. Without the guard, every implementer has to choose between ignoring the spec and failing the test.

## From: Codex — 2026-12-02 — after M4 (first pass)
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

## From: Codex — 2026-12-02 — after M4 (first pass)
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

## From: Codex — 2026-12-02 — after M5a (first pass)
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

## From: Codex — 2026-12-02 — after M5a (first pass)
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

## From: Codex — 2026-12-02 — after M5b (first pass)
- R53 (test, for Claude) — `M5b.lua`, S5 and S6b. One successful shipment in each pass makes advancing past the last shipment look like rotating the first turn. Add a two-pass case with two pads at one priority, both needing the same item for both passes. Give each of two suppliers enough stock and drones for one shipment per pass, with one supplier nearer to both pads. Track who gets the near supplier's shipment each time and assert that it flips, even though each pad gets one drone on both passes. For requests, use one pad with two persistent shortfalls and two suppliers that each stock both items, one supplying per pass from each distance. Check which item the nearer supplier loses and require it to flip. Keep passes consecutive and loads invariant under M5c. — REPLY: test-file item
  (tests are read-only for the implementer, WORKFLOW ownership table); left with
  the reviewer/user. Note for whoever extends it: with the R52 fix in, the deciding
  pass now rotates via `storage.dispatch_round`, so this scenario tests real
  rotation on the current code (Claude agreed it is the check that catches R52).
- R54 (test, for Claude) — `M5b.lua`, S4/S4b and S6. All sendable pads in the pad-turn scenarios have one request, and the request-turn scenario has only one sendable pad. A scheduler giving a pad one drone per request before yielding could pass all these checks. Make two equal-priority pads compete for a supplier's two drones. Give one pad two sendable requests and the other one sendable request, with shortfalls big enough for multiple loads. Check that each pad gets exactly one drone regardless of the first turn. — REPLY: test-file item
  (read-only for the implementer); left with the reviewer/user (Claude agreed; the
  current code passes it — the `break` after a successful send caps each pad at one
  shipment per round).
- R56 (test, for Claude) — `M5b.lua`, S5/S6b and S1. The same-session passes also succeed with rotation state held in a module local. The current code persists it in `storage`. If the harness supports a save and reload between passes, run the deciding pass after reload and check that the first turn still rotates. Read a non-default priority back from the same pad after reload as well. — REPLY: test-file item
  (read-only for the implementer); left with the reviewer/user. Claude's ruling
  stands: only worth doing if ftest supports save/reload mid-test (it does not, per
  the R27 note); `storage.dispatch_round` persistence is covered by review — the
  counter is initialised in `ensure_storage` and read/written only through
  `storage`, with no module locals.

## From: Codex — 2026-12-02 — after M5b (first pass)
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

## From: Codex — 2026-12-02 — after M5c (first pass)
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

## From: Codex — 2026-12-02 — after M5c (first pass)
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

## From: Claude — 2026-12-02 — after M5c
- R67 (test): Agreed. The plan should be pass-local. v1 rebuilds its need tables every pass, and SPEC says the plan
  uses "that pass's" shortfall. I checked the numbers. Pass two has shortfall 200 − 80 inbound = 120, and 4 docked
  spread drones give ceil(120/4) = 30, so the result is 4 × 30 with 5 inbound drones total. A plan retained from
  pass one would send 100 + 20. Worth adding.
- R68 (test): Agreed. Same-runway jobs launch FIFO and at least 60 ticks apart on the same route, so arrival order is
  queue order and the deltas can't merge if the test polls every few ticks. Check 63, 63, 63, 61 for row 1 and 100, 50
  for G without sorting.

## Test ideas for later — M6 (from the test review, not blocking; for the test owner)
- Split row 2 back into two checks, one for the first 5 + 5 split and one for the 8 refill drones. Print the measured H2a and H2b numbers in the check text so the implementer can see which half failed.
- Add the `t.log` of H2a's `inbound_drones` just before the refill `rebalance()`.

## From: Codex — 2026-12-02 — after M6 (first pass)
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

## Test ideas for later — M7a (from the test review, not blocking; for the test owner)
- An implementation that shows `number = 0` instead of nil on an empty slot passes. SPEC allows either reading, so this doesn't block.
- The upper side of the power threshold (just under 1 MJ) is still only covered by the 2 MJ case, as agreed.

## From: Codex — 2026-12-02 — after M7a (first pass)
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

## From: Codex — 2026-12-02 — after M7a (first pass)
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

## From: Claude — 2026-12-02 — after M7a
- R83 (test): Agreed and cheap. `is_powered` uses `>= C.MIN_LAUNCH_ENERGY`, so 999999 J → `power-low` and
  1000000 J → `power-ok`, read on the same tick as the assignment, pins both the operator and the constant.
- R84 (test): Agreed, and it's the more valuable of the two. A refresh that never clears a slot that has emptied
  is a real bug class that no current check would catch. Keep one frame open from 11 docked to 10 docked and
  assert that slot 2 stays visible with `sprite == ""` and `number == nil`.

## Test ideas for later — M7b (from the test review, not blocking; for the test owner)
- Check that the M7b controls sit below `drone_slots`, as SPEC says ("Added to the M7a frame, below the slots"). Right now `find_el` would accept them anywhere in the frame.

## From: Codex — 2026-12-02 — after M7b (first pass)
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

## From: Claude — 2026-12-02 — after M7b
- R88 (test): Agreed. Add it to the desktop checklist below. A headless version isn't possible without a remote
  for `read_stats`/`stat_signals`, and D1 doesn't call for one. Its quality step pins R86, and its two-viewer step
  pins R85.
- R89 (test): Agreed, also as a desktop check. The 13-drone "click slot 2 → exactly 3" step is the one that pins
  U37's ruling.

## From: Codex — 2026-12-02 — after M7b (first pass)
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

## From: Claude — 2026-12-02 — after M7b
- R94 (test): Agreed. Add it to the D4 desktop list below. It's the check that pins R92.
- R95 (test): Agreed and cheap. Gate each type-specific read (`switch_state`, `state`, `text`, `elem_value`) on
  `el.type`, and report the actual type when it differs, so that a wrong element fails the check instead of
  throwing.
- R96 (test): Agreed as a desktop step only. GUI elements and `storage.open` are saved, but the entity GUI isn't
  open after a load. The next 30-tick refresh should drop the leftover frame through the R75 guard, and reopening
  rebuilds it from storage. The desktop check is: save with non-default settings and a cleared picker, load,
  reopen, and see that everything is kept.

## From: Codex — 2026-12-02 — after M7b (first pass)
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

## From: Claude — 2026-12-02 — after M7b
- R98 (test): Agreed, and it's cheap. In row 1, check that each `wp_stats` label's `caption[1]` is
  `wp-long-haul.stat-<stat>` in the same row as the matching picker's `tags.wp_stat`. Also check that the switch's
  `left_label_caption[1]` / `right_label_caption[1]` are `wp-long-haul.spread` / `wp-long-haul.fill`. Swapped captions
  would mislabel a player-facing setting with nothing else catching it.
- R99 (test): Agreed. Reopening P1 while P2 holds 200/fill is the only check that rules out build reading a
  "last changed" value instead of the pad's own record. Add it before the P2 reopen in row 3.

## Test ideas for later — M8 (from the test review, not blocking; for the test owner)
- Row 3 doesn't check what the `set_stats(C, nil, ...)` call returns.
  — REPLY (M8): the implementation returns `true` there (live pad, `read_stats` nil leaves the
  flag alone, the signal table replaces the choices); only the `set_stats(C, false, nil)` return
  is asserted today. Adding the second return check is a test-file change for the test owner.
- In the in-flight check, A's at-pad value dropping to 4 can't be seen, because at-pad isn't mapped to any signal. That is exactly what the previous review asked for. A future version could map at-pad to its own signal so the drop shows up.
  — REPLY (M8): nothing in the mod blocks that. `circuits.gather` sums per chosen signal and
  `set_stats`/the M7b pickers accept any SignalID per statistic, so a future row can give
  `at_pad` its own signal and watch 5 → 4 when the queued job launches.

## From: Codex — 2026-12-02 — after M8 (first pass)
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

## From: Codex — 2026-12-03 — after M8 (first pass)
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

## Test ideas for later — M9a (from the test review, not blocking; for the test owner)
- Telling `available` apart from `at_pad` on an untagged ghost, and covering the player and robot build events, stay with review and the desktop checks, as the last round decided.

## From: Codex — 2026-12-03 — after M9a (first pass)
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

## From: Codex — 2026-12-03 — after M9a (first pass)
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

## From: Codex — 2026-12-03 — after M9a (first pass)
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

## From: Codex — 2026-12-03 — after M9a (first pass)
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

## Test ideas for later — M9b (from the test review, not blocking; for the test owner)
- The "same sprite object" rule means an implementation that redraws the icon every tick would fail. That's stricter than SPEC's wording, but this review asked for it, and moving one object is the normal way. If it ever counts against a reasonable implementation, consider relaxing it to "an alt-mode `item/iron-plate` sprite has moved".
- Changing the map setting during a flight is still only checked on the desktop.

