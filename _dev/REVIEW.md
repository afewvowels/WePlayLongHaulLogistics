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
