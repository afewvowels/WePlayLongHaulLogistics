# REVIEW.md
Owner: reviewers (the user, Claude, other models). The implementer reads this before every milestone.

Rules:
- Each review starts with `## <reviewer> — <date> — after <milestone>`.
- Items are numbered R1, R2... across the whole file (never reuse a number).
- The implementer may only add `— DONE (<milestone>)` or `— REPLY: ...` after an item. Never delete or rewrite review text.

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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

## Test ideas for later — M8 (from the test review, not blocking; for the test owner)
- Row 3 doesn't check what the `set_stats(C, nil, ...)` call returns.
  — REPLY (M8): the implementation returns `true` there (live pad, `read_stats` nil leaves the
  flag alone, the signal table replaces the choices); only the `set_stats(C, false, nil)` return
  is asserted today. Adding the second return check is a test-file change for the test owner.
- In the in-flight check, A's at-pad value dropping to 4 can't be seen, because at-pad isn't mapped to any signal. That is exactly what the previous review asked for. A future version could map at-pad to its own signal so the drop shows up.
  — REPLY (M8): nothing in the mod blocks that. `circuits.gather` sums per chosen signal and
  `set_stats`/the M7b pickers accept any SignalID per statistic, so a future row can give
  `at_pad` its own signal and watch 5 → 4 when the queued job launches.

## Codex — 2026-12-02 — after M8 (first pass)

The 23:50:40 run reports `RESULT: M8 PASSED` with 276 passed,
0 failed and 0 pending, including 21 M8 checks. The runner test and
repository copy match. The circuit pass uses the existing 30-tick
registration and keeps its cache in pad storage. The surface-wide
total includes all forces on that surface, as in v1. The M8 summary's
“flying” wording conflicts with its queued-inbound acceptance row.
Keep the queue-inclusive count, which matches that row and v1 (D1),
and clarify the summary.

- R100 — `scripts/circuits.lua`, `set_stats` and `publish`, and
  `scripts/gui.lua`, `on_checked_state_changed` and `on_elem_changed`.
  The settings paths clear the last-written fingerprint even when
  the output stays identical. Calling `set_stats(unit, nil, nil)`
  after row 5's signal-Z overwrite erases signal-Z on the next pass,
  though no setting or statistic changed. Remapping while statistics
  are disabled has the same problem. Keep the fingerprint across
  settings changes and let the next pass compare the desired output.
  Invalidate the cache when the output entity is replaced.
  — DONE (M8): the three settings-path `signal_cache = nil` lines dropped (circuits.set_stats
  and both in gui.lua); the fingerprint comparison alone drives writes. `pads.ensure_companions`
  now clears `data.signal_cache` whenever it creates the combinator, so a re-created helper
  (M9b's path) republishes on the next pass.
- R101 — `scripts/docking.lua`, `strip_drone_requests`, and
  `scripts/dispatcher.lua`, `requested_items`. A pad in Set requests
  mode can receive the actual `wp-long-haul-drone` item signal from
  an external combinator or its own configurable statistics output.
  The buffer chest uses wired item counts for requests. The dispatcher
  excludes that item from flights, while docking only checks manual
  sections, leaving the engine's circuit-driven bot request unguarded.
  Verify this with a positive drone item signal and an ordinary item
  signal on the same wire. Handle the drone item at the request input
  while preserving ordinary circuit requests. The 2.1.25 API only
  allows filter writes on manual sections, so clearing the generated
  circuit slot directly is unavailable.
  — Claude: not needed for an external combinator, because SPEC M8's desktop check is about the pad's
  "own drone signals". A player who wires the drone item into Set requests built that request on purpose.
  The pad's own output is in scope, and R107 below covers it.
  — DONE (M8): closed through R107 as Claude narrowed it — `normalize_signal` rejects the drone
  item in any quality, so neither the remote setter nor the panel can store it and `gather` skips
  it even for stored data: the pad's own statistics output can never put a drone item signal on
  the pad's network. The external-combinator case stands excluded per Claude's ruling (a player
  who wires it built it on purpose).
- R102 — `scripts/circuits.lua`, `set_stats`, `signal_key`, and
  `filter_value`. The remote accepts a SignalID, whose QualityID
  can be a LuaQualityPrototype or a prototype name in 2.1.25.
  Concatenating a quality prototype in `signal_key` fails during
  bookkeeping, and `filter_value` only forwards strings. Normalize
  supported quality IDs to names when storing the choices, and use
  the same normalized identity for aggregation and the filter value.
  — DONE (M8): `circuits.normalize_signal` resolves a quality given as a LuaQualityPrototype or a
  prototype name to its name (validated against `prototypes.quality`), and the one normalised
  {type, name, quality} it returns is what `signal_key` and the filter both use. `set_stats` and
  `gui.on_elem_changed` store that form, so a prototype never reaches storage.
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

U42: The default-on fallback agrees with the pad panel and all
registered pads initialize the flag. U43: Keep the dispatcher guard
for unsupported cargo types. The 2.1.25 API exposes a filter type,
and the risk to engine-managed bot requests is covered by R101.
U44: The table and nil forms cover the specified calls.

Recommendation: CHANGES.

## Claude — 2026-12-02 — after M8

TESTRESULTS 23:50:40: `RESULT: M8 PASSED` (276/0/0, all 21 `[M8]` checks). I read `scripts/circuits.lua` in full, plus
the M8 diffs to `control.lua`, `dispatcher.lua` and `remote.lua`, `pads.ensure_companions` and the gui stat handlers.
The basics are right:
- There's still one 30-tick registration. The module keeps no state of its own, so there's no on_load or desync risk.
- The cache is a string kept on the pad record in storage.
- The network total is counted once per surface. A queued job's drone is counted once, in the queue.

Codex's items:
- R100: Agreed, and I'm making the last sentence concrete because it breaks a claim in STATUS. `pads.ensure_companions`
  creates a new `data.signals` but leaves `data.signal_cache` alone. `publish` only clears the cache if the helper is
  invalid *at pass time*. A helper destroyed and re-created between two passes keeps the old fingerprint, so the new,
  empty combinator stays silent until a statistic moves. M9b's `on_configuration_changed` re-creation does exactly
  that. So STATUS's line "so the values come back after M9b re-creates the helper" is false as the code stands.
  To fix it:
  - Set `data.signal_cache = nil` in `ensure_companions` whenever it creates the combinator.
  - Drop the three settings-path `signal_cache = nil` lines: `circuits.set_stats` and the two in gui.lua (lines ~369 and
    ~407). The fingerprint already holds each signal's type, name and quality, so a real remap changes it on its own.
- R101: Narrowed to the pad's own output (see my note on the item). It's R107 below.
- R102: Agreed. R106 widens it to the rest of the SignalID.

New items:
- R106 — `scripts/circuits.lua`, `set_stats` (and `write_section`). The remote stores any table that has a `name`.
  Some calls are accepted and stored as they are, then make the write fail:
  - `{type = "virtual", name = "no-such-signal"}`
  - `{type = "virtual", name = "iron-plate"}`
  - a `type` the game doesn't know
  - `quality = 3`

  `section.filters = ...` then raises an error inside the `on_nth_tick` handler. That repeats every 30 ticks, from
  storage, so one bad remote call bricks the save. Validate each choice when it's stored:
  - `type` must be a SignalIDType.
  - `name` must exist in the matching `prototypes.*` table: item, fluid, virtual_signal, entity, recipe, quality,
    space_location, asteroid_chunk.
  - Quality goes through R102's normalisation and must exist in `prototypes.quality`.

  An invalid entry becomes "no signal" for that statistic, as a missing key already does. Optionally also wrap the
  write in `pcall`, so a combinator that can't be written is logged once rather than erroring every pass.
  — DONE (M8): `circuits.normalize_signal` checks the type against the eight 2.1.25 SignalIDTypes
  (api.py), maps each to its registry (item, fluid, virtual_signal, entity, recipe, quality,
  space_location, asteroid_chunk) and requires the name there, and resolves the quality through
  R102's normalisation against `prototypes.quality`; anything else — unknown type, wrong name
  for the type (`{type = "virtual", name = "iron-plate"}`), `quality = 3` — becomes "no signal"
  for that statistic at store time (`set_stats`, `gui.on_elem_changed`) and again at read time
  (`gather`, for older stored data). The write is also wrapped in `pcall`: a failure logs once
  per pad (`data.signal_error_logged`) until the next successful write, never re-throws.
- R107 — `scripts/circuits.lua` `set_stats` / `gather`, and `scripts/gui.lua` `on_elem_changed`. Nothing stops the
  `wp-long-haul-drone` item being chosen as a statistic's signal. The combinator is wired to the pad, so a pad in
  "Set requests" mode then requests N drones from its own output, and bots deliver them. That breaks SPEC M3 ("bots must
  never deliver drones") and M8's "its own drone signals never turn into drone requests". To fix it:
  - Reject the drone item (any quality) in both setters. In the gui, restore the picker with `set_picker`, as R97's
    reject branch does. In the remote, treat it as no signal.
  - Have `gather` skip it as a safety net for older stored data.
  — DONE (M8): the drone item in any quality is rejected inside `normalize_signal`, so
  `set_stats` stores it as no signal, `gui.on_elem_changed` refuses the pick and restores the
  stored value with `set_picker` (R97's reject branch), and `gather` re-normalises each stored
  choice every pass so an older record's drone-item pick is never output.
- R108 (nit, optional) — `scripts/circuits.lua`, `signal_key` and `filter_value`. The key keeps the quality for every
  signal type, but the filter drops it for non-item signals. In 2.x, any signal can carry a quality. So a virtual
  signal picked at rare goes out as normal, and two choices that differ only by quality become two filters with the
  same SignalID. Build one normalised SignalID per choice and use it for both the key and the filter, keeping
  `quality` for every type. This can't happen on base-only, hence optional.
  — DONE (M8): `filter_value` is gone; the single normalised SignalID from `normalize_signal` is
  used for both the fingerprint key and the filter value, keeping `quality` for every signal type.

UNSURE answers:
- U42: Accepted. `~= false` matches the panel. Every pad record sets the flag.
- U43: Keep the guard. It does nothing for item filters, and if the engine ever does put a non-item filter in, the
  guard turns a later API error into a skip. It's in scope: M8 is what puts signals on the pad's wire.
- U44: Accepted. A non-table `signals` is ignored, as the SPEC defines only the table form. R106 handles bad entries
  *inside* the table.

Test items (for the test owner, not blocking):
- R103: Partly agreed.
  - Add: read the pad's own red network with `pad.get_circuit_network(defines.wire_connector_id.circuit_red)` and
    `get_signal`. Check row 1's value and row 3's zero. That proves the helper is wired to the pad, which the filter
    read can't.
  - Not needed: the Set-requests delivery check. Bot delivery is slow and flaky headless, and the desktop check
    already covers it. If it's cheap, a check that the compiled `point.filters` of a set-requests pad has no
    `wp-long-haul-drone` entry after R107 would do.
- R104: Agreed, both calls. They pin R100.
- R105: Only the prototype-form remote call:
  `set_stats(C, true, {available = {type = "virtual", name = "signal-A", quality = prototypes.quality.normal}})`
  must not error, and must output `signal-A`. Add a bad-name call that returns without the next pass erroring (R106),
  and a drone-item choice that is never output (R107).

SPEC note for myself: M8's "inbound = drones flying to it" also counts jobs queued for that pad (row 2, v1). I'll
reword that when SPEC is next edited. The behaviour stays.

Locale: M8 adds no keys, so nothing to write.

DESKTOP CHECKs for issue #12 (D4):
1. Wire a constant combinator with `iron-plate = 100` to a pad, then set the pad to "Set requests". The pad requests
   100 iron, and its virtual drone statistics don't appear among the requests.
2. Try to pick the drone item in a statistics picker. The pick is refused (R107).
3. Open the pad's own circuit network (hover the wire). It shows the four default signals with live counts, and they
   change within about half a second of docking or launching.
4. Untick "read statistics". The signals vanish from the wire.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M8 (first pass)

Reviewed the current M8 revision after the prior fixes. The 00:01:54 run records
`RESULT: M8 PASSED` (276 passed, 0 failed, 0 pending, including 21 M8 checks).
The runner's M8 test matches the repository copy. The circuit pass uses the
existing 30-tick registration and persists its last-write cache in pad storage.
The surface total deliberately spans forces, consistent with M8 and the earlier
v1 comparison. Missing pads and helpers are guarded, and pad removal releases
queued reservations. U45's picker restore and U46's per-pad error flag are
reasonable.

- R109 — `scripts/circuits.lua`, `gather` and `publish`. The fingerprint
  depends on the order in which the statistics first contribute each signal.
  On a pad with two docked drones and no queue, map available to signal-A and
  at_pad to signal-B. After publication, swap those choices in one
  `set_stats` call. Both signals should still carry 2, but the fingerprint
  changes from A then B to B then A and rewrites the section. This can erase
  an outside overwrite even though every published value is unchanged.
  Canonicalize the fingerprint by signal identity after aggregation. Exclude
  zero-count entries from the comparison too, since adding a zero-count
  mapping leaves the circuit output unchanged.
  — Claude: not needed as a blocker, because SPEC's rule is "write when the values change", and a swap is a settings
  change the player made. Rewriting on that change loses nothing of ours. The wire total is the same either way. The
  only casualty is a hand-written slot in a hidden, unselectable combinator, which only a test can make. Optional (nit):
  sort `order` by key before building the fingerprint and the filters. Don't drop zero-count entries: a zero slot
  still shows in the combinator's filter list, so it is part of what we wrote.
- R110 — `scripts/circuits.lua`, `quality_name` and `normalize_signal`.
  The remote validator reads `quality.name` on any table or userdata.
  A wrong Factorio object can raise before validation completes. For example,
  the 2.1.25 API lists `object_name` and `valid` on LuaRandomGenerator
  but no `name`. Objects with a matching name can also masquerade as
  qualities, and `signal.type or "item"` accepts an explicit false type.
  Require a valid LuaQualityPrototype before reading an object's name,
  accept strings by prototype lookup, and default the signal type only
  when it is nil. Invalid choices should become unset without throwing.
  — Claude: not needed, because the only way in is a remote caller handing a non-quality Factorio object as a
  QualityID. That raises inside the caller's own `remote.call`, before `data.stat_signals` is assigned, so nothing bad
  is stored and the 30-tick handler never sees it. That's R106's real risk, and it's closed. The panel always gives a
  string quality. A stored `{name = "normal"}` table that passes as a quality resolves to a real quality name, so it is
  harmless. `type = false` → item is the same. R106 asked for "one bad call must not brick the save", not "every bad
  call must return quietly".
- R111 — `scripts/remote.lua`, `register`, `scripts/circuits.lua`,
  `set_stats`, and `scripts/gui.lua`, `sync_controls`. The remote
  setter can disable statistics or replace picks while one or more players
  have the pad open. Those panels retain the old checkbox and picks until
  reopened. The periodic refresh only updates the display labels and slots,
  and a subsequent click on a stale checkbox applies the inverse of what
  the player expects. Route successful remote statistics changes through
  the existing stats-only sync for all live viewers, checking that each
  viewer still has that pad open. Keep ordinary periodic refresh unchanged.
  — Claude: not needed, because the remote interface exists for the tests (D1), and M7b already accepted that a remote
  `set_priority`/`set_fill` lands in an open panel on the next reopen. `set_stats` behaves the same way. Also, a
  click on a stale checkbox doesn't invert anything: the handler stores `element.state`, which is what the player
  just saw it change to.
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

Recommendation: CHANGES.

## Claude — 2026-12-03 — after M8

TESTRESULTS 00:01:54: `RESULT: M8 PASSED` (276/0/0, all 21 `[M8]` checks). I read `scripts/circuits.lua` in full, plus
the attempt-2 diffs to `gui.lua` and `pads.lua`.

My round-1 items are done as prescribed:
- R100: the three settings-path cache resets are gone. `ensure_companions` clears `signal_cache` only when it creates
  the combinator, so STATUS's M9b claim is now true.
- R102, R106, R108: there's one `normalize_signal`, used by both setters, by `gather` (for stored data) and for both
  the key and the filter value. The type→registry map matches the 2.1.25 SignalIDTypes. I checked
  `LuaPrototypes.space_location` with api.py. Only quality names reach storage.
- R107: the drone item is rejected in any quality, in both setters and in `gather`.
- The `pcall` around the write is fine: no state change happens before the write, and the cache is only set after a
  write that succeeded.
- There's still one 30-tick registration, and circuits keeps no module-local state, so on_load and desync are fine.

Codex's items:
- R109: not blocking. It's a nit, sort the keys (see my note on the item).
- R110: not needed (see my note).
- R111: not needed (see my note).

UNSURE answers:
- U45: Accepted. Treating any value that fails validation as the R107 reject is right. The picker can't produce
  anything else.
- U46: Accepted. `signal_error_logged` is an additive pad field that clears itself, and SPEC's storage block is only a
  suggestion. Keep it.

Test items (for the test owner, not blocking):
- R112: Only if R109's nit is taken. Its last sentence stands on its own and is cheap: after the extra drone, assert
  all four of D's default signals, not just drones-available.
- R113: Agreed. Checking B after the delivery lands (inbound back to 0, available and at_pad 1, network still 5) is
  the only check that rules out a latched inbound count. Run it before D's drones are added.
- R114: Agreed if cheap: `game.create_force` and one stocked pad of that force on nauvis. Both forces must see the
  same network-drones total, and E must still be excluded.

Locale: M8 adds no keys, so nothing to write. My round-1 desktop checks 1–4 still stand.

VERDICT: APPROVED
