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

