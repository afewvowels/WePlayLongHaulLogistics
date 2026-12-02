# REVIEW.md
Owner: reviewers (the user, Claude, other models). The implementer reads this before every milestone.

Rules:
- Each review starts with `## <reviewer> — <date> — after <milestone>`.
- Items are numbered R1, R2... across the whole file (never reuse a number).
- The implementer may only add `— DONE (<milestone>)` or `— REPLY: ...` after an item. Never delete or rewrite review text.

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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

## Test ideas for later — M7b (from the test review, not blocking; for the test owner)
- Check that the M7b controls sit below `drone_slots`, as SPEC says ("Added to the M7a frame, below the slots"). Right now `find_el` would accept them anywhere in the frame.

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
