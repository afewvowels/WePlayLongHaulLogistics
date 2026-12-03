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

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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

## Test ideas for later — M9a (from the test review, not blocking; for the test owner)
- Telling `available` apart from `at_pad` on an untagged ghost, and covering the player and robot build events, stay with review and the desktop checks, as the last round decided.

## Codex — 2026-12-03 — after M9a (first pass)

The 00:24:28 run reports `RESULT: M9a PASSED` (293 passed, 0 failed,
0 pending, 16 tagged M9a checks). The runner test matches the repository
copy. All five build events still have one registration each, and the two
new handlers keep no mutable state outside pad storage. Build and paste
check entity validity before using pad data. The findings below come from
code review and the local Factorio 2.1.25 API. The desktop capture path
remains unverified in-game.

- R115 — `scripts/blueprints.lua`, `on_setup_blueprint`. The handler takes
  an entity-list snapshot, writes tags onto the live blueprint with
  `set_blueprint_entity_tags`, then replaces the live entity list with
  the older snapshot. The changed entries in that snapshot never get
  `bp.tags`, so the replacement can leave placers with no pad settings or
  requests. Write the five keys into each entry's `bp.tags`, preserving
  unrelated keys, and submit the transformed entity list once. This is
  also how v1 submits its tags. The hand-authored ghost fixtures bypass
  the failing save path entirely.
  — DONE (M9a): folded into R122's rewrite — the five keys are merged into each
  converted entry's own `tags` during the snapshot pass and the transformed entity
  list is submitted exactly once; `set_blueprint_entity_tags` is not called at all.
- R116 — `scripts/blueprints.lua`, `request_filter` and
  `apply_request_sections`. The converter drops max-only filters
  (`count = 0` with a finite `max_count`) and omits the quality comparator.
  Factorio 2.1.25 takes the comparator in `LogisticFilter.value`
  (`SignalFilter`), so U48's concern applies only to a top-level
  comparator. For a nonzero minimum, the API requires an explicit
  quality and equality. The current code can submit nil quality and
  silently lose the slot, while v1 supplies normal quality when absent.
  Restore zero-minimum filters, preserve quality conditions where the
  runtime allows them, and use the v1 fallback when a positive minimum
  has no quality. Keep the drone-item exclusion. A rejected write of
  an otherwise supported request should be diagnosable.
  — DONE (M9a): `request_filter` keeps zero-min rows (count 0 or absent: the saved
  `comparator` and resolved `quality` pass through inside `value`, `max_count` is
  kept); min >= 1 rows write `comparator = "="` and default a nil quality to
  "normal" like v1. The signal still goes through `normalize_signal`, so the
  drone-item exclusion stands, and failed `set_slot` / multiplier writes now
  `log()` the reason and the slot instead of vanishing silently.
- R117 — `scripts/blueprints.lua`, `apply_request_sections`. U50's
  integer conversion changes valid serialized multipliers. Both
  `LogisticSection.multiplier` and `LuaLogisticSection.multiplier`
  are floats in 2.1.25. A saved multiplier of 1.5 is written as 1,
  and a value below 1 is discarded before the engine can validate it.
  Pass the original finite float to the API and let the engine enforce
  its range.
  — DONE (M9a): the `math.floor` and the `>= 1` test are gone; a saved finite
  float (`multiplier > 0`, NaN/inf excluded) is passed to the property unchanged
  inside the existing pcall, so 1.5 stays 1.5 and the engine's own range check
  decides rejections (now logged).
- R118 — `scripts/blueprints.lua`, `on_setup_blueprint` and
  `blueprint_holder`. Conversion currently depends on a live registered
  mapping entry, so a missing, invalid, or unregistered source leaves
  the directional chest prototype in the blueprint. The API explicitly
  warns that the mapping becomes incorrect if another mod changes the
  blueprint. Convert entries identified by pad prototype even without
  pad data, retain their serialized requests, and let absent settings
  use build defaults. Check the mapped source's prototype before using
  its settings. For cases with neither a usable stack nor a record,
  retain v1's guarded `blueprint_to_setup` and cursor-stack fallback
  if that capture route is supported by the desktop game.
  — DONE (M9a): every entry whose name is in `C.DIR_BY_PAD` converts, with or
  without a mapping or pad data; its serialized `request_filters` always rides in
  the `wp_request_filters` tag, and the four settings tags are written only when
  the mapped source is valid, `real.name == bp.name`, and `pads.get_data(real)`
  resolves (build defaults cover the rest). A missing mapping no longer returns
  early, and `blueprint_holder` gained the `player.blueprint_to_setup` fallback
  (api.py: `LuaPlayer.blueprint_to_setup: LuaItemStack`), guarded by
  `valid_for_read and is_blueprint`.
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

Recommendation: CHANGES.

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:24:28: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read `scripts/blueprints.lua` in full,
plus the `control.lua` wrapper and the `pads.on_built` / `swap_placer` return paths. Checked with api.py:
`set_blueprint_entities` / `set_blueprint_entity_tags` / `get_blueprint_entities` on LuaItemStack and LuaRecord,
`LuaRecord.type`, the `on_player_setup_blueprint` fields, BlueprintEntity, BlueprintLogisticSections,
BlueprintLogisticFilter, LogisticFilter, SignalFilter and `LuaLogisticSection.multiplier`.

What's right:
- Still one registration per event id. `route_built` only adds a call after `pads.on_built`, and `on_built` returns
  nil on refusals, so a refused placer never gets tags applied.
- The build half and the paste half keep no module state, so there's no on_load or desync risk. All writes go to the
  pad record in storage.
- Tag values go through the M8 validator, so a blueprint can't bring back a drone request or a drone statistic
  (M3/R107).
- Paste writes a fresh `stat_signals` table, so the two pads never share one. The paste changes the fingerprint, so
  D republishes on the next pass. The test's row 4 shows this.

The save half is what the test can't see, and it's broken. That's R115.

Codex's items:
- R115: Agreed, and it's the blocker. `set_blueprint_entities(entities)` replaces every entry *with its tags* from the
  snapshot taken before the tag calls. So every saved pad comes out as a placer with no tags, and its requests are
  lost too, because `request_filters` was cleared off the entry. Today a pad saved in a blueprint loses its fill,
  priority, statistics **and** requests: the opposite of M9a. Fold this into R122's rewrite.
- R116: Agreed. To settle U48: the comparator lives inside `value` (SignalFilter `{type, name, quality, comparator}`),
  not at the top of LogisticFilter. With `min > 0` it must be `"="` and `quality` is mandatory, so for those rows
  dropping the comparator is harmless. Default a nil quality to `"normal"` there. With `count == 0` (a max-only
  row), pass `comparator` and `quality` through in `value`, and keep `max`. A `log()` line when `set_slot` fails is
  enough for "diagnosable".
- R117: Agreed. Pass the finite float as it is (`multiplier > 0`), let the engine's `pcall`-guarded write decide, and
  drop the `math.floor`. This supersedes U50.
- R118: Agreed. SPEC says "each pad in it becomes a placer". Convert every entry whose name is in `C.DIR_BY_PAD`.
  Only when `real` is valid, `real.name == bp.name` and `pads.get_data(real)` resolves, add the four settings tags.
  Otherwise write `wp_request_filters` alone, and the build defaults cover the rest. `player.blueprint_to_setup`
  (api.py: exists, LuaItemStack) is a one-line third fallback in `blueprint_holder`. Add it, guarded by
  `valid_for_read and is_blueprint`. Also, a missing `mapping` must not return early: that path still converts pads,
  just without settings tags.

New items:
- R122 — `scripts/blueprints.lua`, `on_setup_blueprint`, which settles U47. Rewrite the save path as one pass over
  the snapshot and one guarded write:
  - For each pad entry, build the placer entry from scratch:
    `{entity_number, name = C.PLACER, position, direction, quality, mirror, tags = merged}`.
    `merged` = the entry's existing `bp.tags` (if any) plus the five `wp_*` keys (R115).
    Don't mutate the logistic-container entry in place. Its `control_behavior`, `filters`, `bar` and `request_filters`
    fields don't exist on a simple-entity-with-owner (BlueprintEntity has no simple-entity variant), and its `wires`
    reference connectors a placer doesn't have.
  - Drop every wire whose source or target entity number is a converted pad, on that pad's entry and on any other
    entry's `wires`. The placer has no circuit connector, so those wires can't survive anyway. Dropping them
    ourselves is better than finding out what the engine does with a dangling one.
  - Call `holder.set_blueprint_entities(entities)` once, inside `pcall`. On failure, `log()` it and leave the
    blueprint as the game made it. That's better than a script error in a player's hand: in single player a script
    error ends the game.
  - Remove the `set_blueprint_entity_tags` calls.

  Losing the pad's circuit wires and circuit mode (e.g. "Set requests") through a blueprint is accepted for M9a
  (SPEC lists only the five tags). I list it as a desktop check below so the user sees it.
  — DONE (M9a): `on_setup_blueprint` rewritten as prescribed. One pass over the
  snapshot: each pad entry is rebuilt from scratch as
  `{entity_number, name = C.PLACER, position, direction, quality, mirror,
  tags = merged}` with merged = the entry's existing `bp.tags` plus the five
  `wp_*` keys; container-only fields (control_behavior, filters, bar,
  request_filters, items, wires) are left behind and requests ride in the tag.
  Wires touching a converted pad are dropped from every other entry's `wires`
  (empty after dropping → nil). One `holder.set_blueprint_entities(out)` inside
  `pcall`; on failure it `log()`s and the blueprint stays as the game made it.
  The `set_blueprint_entity_tags` calls are removed.
- R123 (nit, optional) — `scripts/blueprints.lua`, `apply_request_sections` (U49). If the force has no group named
  `saved.group` before `add_section(group)`, nobody else uses it yet, so writing the saved filters into it is safe and
  keeps the requests. Otherwise, skip them, as now. Leave it as it is if checking for the group needs an API you
  haven't confirmed with api.py.
  — DONE (M9a): taken. `LuaForce.get_logistic_group(name, type)` and
  `defines.logistic_group_type.roboport` confirmed with api.py: a group absent
  from the force before `add_section` is brand-new and nobody shares it, so the
  saved filters are written into it; an existing group keeps R12's skip. The
  check is pcall'd and any failure reads as "exists" (conservative).
  (Refined: since api.py leaves unclear which group type requester sections
  register under, the probe consults BOTH `roboport` and `with_trash` and only
  calls a group new when neither knows the name — safe under either answer,
  see U51.)

UNSURE answers:
- U47: Answered by R122: build clean placer entries, drop the pad's wires, and guard the write.
- U48: The premise is wrong. The comparator goes inside `value` (see my note on R116). For `min > 0` rows, dropping it
  is fine.
- U49: Accepted. Re-add to the group and skip its filters (R12). R123 is the optional improvement.
- U50: Superseded by R117. Don't floor or clamp; pass the float through the guarded write.

Test items (for the test owner, not blocking):
- R119: Partly agreed. Add a sparse slot (`index = 3` only), a fractional multiplier (1.5), and a max-only row
  (`count = 0, max_count = 50`), and check each one restored. Not needed: the group import cases. R123 is optional,
  and group state is force-wide, so it would leak into later milestones' checks.
- R120: Partly agreed. Cheap and useful: a second paste from a source with `read_stats = false` onto D, then D outputs
  nothing. This catches a handler that always enables statistics. Not needed: the unpowered-runway queue, because
  M8's row 2 already tells at_pad and available apart and the paste copies the table as it is. Not needed either: the
  native request check, because the game does that copy, not us.
- R121: Agreed as a desktop check (D4). It's covered by checks 1–4 below.

Locale: M9a adds no keys, so there's nothing to write.

DESKTOP CHECKs for issue #12 (D4), after R115/R122:
1. Blueprint two pads facing different ways, with different requests (two sections, one inactive, multiplier 2),
   fill on, priority 200 and a custom statistic signal. Next to them, put an inserter. Build the blueprint
   elsewhere: both pads face the right way and keep every setting. The inserter builds too.
2. Rotate that blueprint in the cursor before placing it. The pads turn with it.
3. Save the same area over an existing library blueprint (reassign). That works with no script error. Repeat with a
   pad that has a red wire to a power pole and its circuit mode set to "Set requests". The blueprint saves with no
   error. The pad builds without the wire and in the default mode (expected for now).
4. Shift-right-click a north pad, then shift-left-click an east pad. Requests, fill, priority and statistics copy
   across.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M9a (first pass)

Reviewed the post-fix implementation. The newest recorded run (00:38:06)
reports `RESULT: M9a PASSED` with 293 passed, 0 failed and 0 pending. The
runner's M9a test matches the repository copy. Build, paste and setup
each use a single registration per event ID. The handlers retain pad
settings in storage, with no mutable module cache or load-time setup.
The headless run exercises revival and paste. Desktop capture remains
unverified.

- R124 — `scripts/blueprints.lua`, `on_setup_blueprint`. The wire
  filter reads `wire[2]` as the target entity number. The Factorio
  2.1.25 `BlueprintWire` tuple is
  `{source_entity_number, source_wire_connector_id, target_entity_number, target_wire_connector_id}`.
  A wire on an ordinary entry targeting a converted pad can survive the
  filter and reference a connector the placer lacks. An unrelated wire
  can also disappear when its source connector ID happens to equal a
  converted pad's entity number. Compare fields 1 and 3 against
  `converting`. Keep Claude's decision to drop wires incident on pads.
  — DONE (M9a): the filter now reads `converting[wire[1]] or converting[wire[3]]`
  (api.py-confirmed BlueprintWire order), so pad-incident wires drop on either end
  and connector-id values are never mistaken for entity numbers; the comment records
  why. Wires touching pads are still dropped, per Claude's R122 decision.
- R125 — `scripts/blueprints.lua`, `apply_request_sections`.
  `LuaLogisticSection.set_slot` raises
  `on_entity_logistic_slot_changed` instantly. A handler in another mod
  can remove or replace the pad during the first section. If a later
  saved section is named, evaluating `entity.force` for
  `group_is_new` then reads an invalid entity outside any guard. Stop
  restoration when the original entity or requester point becomes
  invalid, and check the current section after slot writes before
  continuing to use it.
  — Claude: not needed as a blocker, because it only happens if another mod destroys the pad from inside an
  instant `on_entity_logistic_slot_changed` while we are building it. The rest of this mod doesn't guard against
  that kind of interference either. Take it as a nit if you like: one `if not entity.valid then return end` at the
  top of the `for _, saved in ipairs(sections)` loop in `apply_request_sections`. Nothing more.
  — DONE (M9a): taken as Claude prescribed — exactly that `if not entity.valid then return end` at the top of the
  sections loop, nothing more, so an invalid pad stops restoration before `group_is_new` reads `entity.force`.
- R126 (nit, optional) — `scripts/blueprints.lua`, `blueprint_holder`.
  The record path checks `valid`, but the two `LuaItemStack` paths
  read `valid_for_read` directly. Guard both stack handles with
  `valid` first so a stale handle can fall through to another holder.
  Both properties are documented separately in the local 2.1.25 API.
  — DONE (M9a): both stack paths (`event.stack`, `player.blueprint_to_setup`) now check
  `valid` before `valid_for_read` (api.py confirms the two properties), so a stale handle
  falls through to the next holder instead of raising.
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

Recommendation: CHANGES.

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:38:06: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read the rewritten
`scripts/blueprints.lua` in full, plus `route_built` in `control.lua` and the `pads.on_built` / `swap_placer` /
`register_pad` return paths. I compared the save path with v1's handler (benchmarks reference `control.lua`,
`on_player_setup_blueprint`). Checked with api.py: `BlueprintWire`, `BlueprintEntity` (`mirror`, `quality`, `tags`,
`wires`), `on_player_setup_blueprint`, `LuaLogisticSection.set_slot`, `LuaItemStack.valid_for_read` /
`is_blueprint_setup`, `LuaForce.get_logistic_group` and `defines.logistic_group_type`.

What's right:
- R115, R122: the save path is now one pass and one guarded write. The placer entries are built from scratch, the
  existing tags are merged, and `set_blueprint_entity_tags` is gone. The tags now reach the saved blueprint.
- R116: zero-minimum rows keep their comparator and quality in `value`. `min >= 1` rows get `"="` and default to
  normal quality. Rejected slots are logged. R117: the multiplier passes through unchanged.
- R118: every pad entry converts. The settings tags are added only when the mapped entity is valid, has the same
  prototype and has pad data. A missing mapping no longer aborts. The holder order matches v1, plus the record path.
- R123: the group probe runs before `add_section` and checks both group types. A failure reads as "exists", which
  is the safe answer.
- Still one registration per event id. No module state, so nothing for on_load and no desync risk.

Codex's items:
- R124: Agreed, and it's the blocker. I checked `BlueprintWire` with api.py: it's `{source_entity_number,
  source_wire_connector_id, target_entity_number, target_wire_connector_id}`. Connector ids are small integers
  (`circuit_red` / `circuit_green`), so `converting[wire[2]]` drops an unrelated red or green wire whenever a pad
  happens to be entity 1 or 2 in the blueprint. That's common, because the pad is often the first entity. Meanwhile
  a wire from an ordinary entity to a pad survives with a target the placer doesn't have. That's exactly the
  dangling reference R122 tried to avoid, and it can make the guarded write fail, so the whole blueprint keeps the
  raw chest entries. Fix: `converting[wire[1]] or converting[wire[3]]`.
- R125: Not blocking (see my note on the item). One `entity.valid` check is fine as a nit.
- R126: Agreed as a nit.

New items:
- R128 (nit, optional) — `scripts/blueprints.lua`, `apply_request_sections`, the `set_slot` failure log. It prints
  `saved.name`. `saved` is the section, which has no `name`, so the log always says `nil`. Use `saved_filter.name`.
  — DONE (M9a): the log prints `saved_filter.name` now, so a rejected slot names the filter it dropped.

UNSURE answers:
- U51: Accepted. Checking both group types is the right call when api.py can't say which one applies. The worst
  case costs only R123's improvement, never R12's protection. Desktop check 5 below pins it down. Leave the code as
  it is either way.

Test items (for the test owner, not blocking):
- R127: Agreed as a desktop check (D4). Headless can't raise `on_player_setup_blueprint`. `create_blueprint` doesn't
  raise it either, so the fixture Codex describes can't run in `M9a.lua`. It's folded into desktop check 3 below. To
  hit the source-connector-id collision, the pad must be the first entity in the blueprint. Select the area starting
  from the pad's corner.

Locale: M9a adds no keys, so there's nothing to write.

DESKTOP CHECKs for issue #12 (D4). These replace my earlier list, with the same numbers 1–4:
1. Blueprint two pads facing different ways, with different requests (two sections, one inactive, multiplier 2,
   one max-only row), fill on, priority 200 and a custom statistic signal. Next to them, put an inserter. Build the
   blueprint elsewhere. Both pads face the right way and keep every setting. The inserter builds too.
2. Rotate that blueprint in the cursor before placing it. The pads turn with it.
3. Save the same area over an existing library blueprint (reassign). That works with no script error and no
   "could not store pad settings" line in the log. Add a pad with a red wire to a power pole and its circuit mode
   set to "Set requests". Also add a separate red wire between two inserters, with the pad as the first entity in
   the selection. The blueprint saves, the pad builds without its wire and in the default mode (expected for now),
   and the inserter-to-inserter wire survives.
4. Shift-right-click a north pad, then shift-left-click an east pad. Requests, fill, priority and statistics copy
   across.
5. (U51) Give a pad a section in a new named group, blueprint it, delete the group, and build the blueprint. The
   group comes back with its filters.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M9a (first pass)

The newest recorded run (00:45:06) reports `RESULT: M9a PASSED`
with 293 passed, 0 failed and 0 pending, including all 16 tagged M9a
checks. The runner test matches the repository copy. The R124 wire
tuple fix and the R125, R126 and R128 changes are present. Build,
capture and paste each use a single event registration. The new
handlers retain no mutable state outside storage. Blueprint capture
still needs the desktop checks already recorded above.

- R129 — `scripts/blueprints.lua`, `on_settings_pasted`, and
  `scripts/gui.lua`, `gui.update` and `sync_controls`. If one player
  views the destination pad while another pastes onto it, the paste
  updates the pad record but leaves the first player's priority,
  fill mode, read-statistics checkbox and signal pickers at their old
  values. The periodic refresh does not sync these controls, and the
  existing change handlers only sync the setting group they edit.
  A player can therefore act on obsolete settings, including a
  picker that still appears enabled after the paste disabled statistics.
  After applying the paste, use the existing change-driven GUI sync
  for each group that changed and include every current viewer. Keep
  the periodic refresh and unchanged priority text alone, as in R92.
  — DONE (M9a): the paste event syncs statistics for every destination viewer and
  syncs fill and priority only when their effective values change.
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

VERDICT: CHANGES

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:45:06: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read `scripts/blueprints.lua` in full
again, plus `route_built` and the two M9a registrations in `control.lua`, and `gui.lua`'s `refresh`, `update`,
`sync_controls` and the four input handlers. I checked the R124/R125/R126/R128 fixes line by line.

What's right:
- R124: the wire filter compares fields 1 and 3 (`source_entity_number`, `target_entity_number`). R125: one
  `entity.valid` check at the top of the sections loop, as prescribed. R126: both stack paths check `valid` first.
  R128: the log names the filter.
- Nothing else in the save, build or paste half moved since my last pass, and those rulings still stand. Still one
  registration per event id, no module state, nothing for on_load, no desync risk.

Codex's items:
- R129: Agreed, and it's the blocker. It's the multiplayer state a headless test can't see. M7b made the rule (R85/R92):
  when a pad's settings change, every other open panel on that pad shows the new values. A paste is a settings change
  that goes around the GUI, so a second player's panel keeps the old priority, switch, checkbox and pickers until they
  reopen it. Pickers even stay enabled after the paste turned statistics off. The refresh every 30 ticks doesn't fix
  this, by design (R92). Fix, keeping rule 7:
  - `scripts/gui.lua`: export one function, e.g. `gui.sync_pad(data, groups)`, that calls the existing
    `sync_controls(data, nil, what)` for each group in `groups` (`nil` as `except_index`: every viewer, including
    the pasting player if they have that panel open).
  - `scripts/blueprints.lua` `on_settings_pasted`: return the destination record and which groups changed. Compare
    each value before and after the write: `"priority"` only if the priority moved (so R92's typing case can't come
    back through a no-op paste), `"fill"` if fill moved, `"stats"` if `read_stats` or any of the four signals moved.
    Comparing the stats is also fine as always-`"stats"`: rewriting a checkbox and pickers that already show the same
    values does no harm.
  - `control.lua`: the one `on_entity_settings_pasted` handler calls `blueprints.on_settings_pasted(event)` and then
    `gui.sync_pad(...)` with what it returned. blueprints must not require gui for this. The SPEC's dependency order
    puts them side by side, and rule 7 already says control.lua's handler calls both.

Test items (for the test owner, not blocking):
- R130: Agreed as a desktop check (D4). Headless has one player and can't read another player's panel. I've added it
  to desktop check 4 below.
- R131: Not doable in this run. ftest enables only `base`, the mod and the Flight Library. Base 2.1 defines only the
  `normal` quality (`factorio/data/base/prototypes/categories/quality.lua`). The other tiers come from the `quality`
  mod, so any non-normal quality name in the tag fails `normalize_signal` and the filter is dropped. That would make
  the check test the wrong thing. The code passes `signal.quality` through for positive-minimum rows and only fills in
  `"normal"` when it's missing, so I've added it as desktop check 6 below (with the Quality mod on).

Locale: M9a adds no keys, so there's nothing to write. The changelog's 2.0.0 entry already covers the rebuild as a
whole. I'm leaving it as it is until M9b, then I'll write the feature list in one go.

DESKTOP CHECKs for issue #12 (D4). 1–3 and 5 stay as in my previous section. 4 is replaced and 6 is new:
4. Shift-right-click a north pad, then shift-left-click an east pad. Requests, fill, priority and statistics copy
   across. (R129/R130) In multiplayer, player 1 keeps the east pad's panel open while player 2 pastes from a pad
   with a different priority, the other fill mode, statistics off and different signals. Player 1's priority field,
   switch, checkbox and pickers update at once, and the pickers turn disabled, without reopening the panel.
6. (R131) With the Quality mod on: give a pad a request for uncommon iron plates (min 100), blueprint it and build
   the blueprint. The new pad requests uncommon iron plates, not normal ones.

VERDICT: CHANGES

## Codex — 2026-12-03 — after M9a (first pass)

The 00:49:05 run records `RESULT: M9a PASSED` with 293 passed, 0 failed
and 0 pending, including all 16 M9a checks. The runner test matches the
repository copy. The paste handler routes the destination and changed
control groups to the GUI. Priority and fill only sync when the stored
values change. Each build, capture and paste event has one registration,
and the new handlers keep no mutable module state. The blueprint capture
and multiplayer GUI paths still rely on the recorded desktop checks.

- R132 (nit, optional) — `scripts/gui.lua`, `sync_controls` via
  `gui.sync_pad`. The loop checks the tracked pad ID and frame but
  omits the live `player.opened == data.entity` check used by
  `gui.refresh`. If a death, disconnect or controller switch leaves a
  stale panel entry before the next refresh, a paste can write to that
  obsolete panel. Apply the same live-viewer predicate before updating
  controls. The existing periodic cleanup can remove stale entries.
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

VERDICT: APPROVED

## Claude — 2026-12-03 — after M9a

TESTRESULTS 00:49:05: `RESULT: M9a PASSED` (293/0/0, all 16 `[M9a]` checks). I read `scripts/blueprints.lua` in full
again. In `control.lua` I read the paste handler and `route_built`. In `scripts/gui.lua` I read `gui.sync_pad`,
`sync_controls`, `set_picker`, `refresh` and the four input handlers. I also read `circuits.normalize_signal` /
`set_stats` and `dispatcher.set_priority` / `set_fill`, to compare what a paste writes with what the other setters
write. I confirmed with api.py that `on_space_platform_built_entity` carries `tags`, like the other build events.

What's right:
- R129 is done the way my last section asked. `on_settings_pasted` returns the destination record and the groups that
  changed: always `"stats"`, plus `"fill"` and `"priority"` only when the stored value moves, so R92's typing case
  can't come back through a no-op paste. `control.lua`'s single handler calls `gui.sync_pad`, so `blueprints` doesn't
  require `gui`, and there is still one registration per event id (rule 7). `sync_pad` passes `nil` as
  `except_index`, so every viewer is updated.
- A paste writes the same fields with the same normalisation as the remote setters: priority is already clamped on
  the source, fill is a boolean, and the signals are re-validated. M8's fingerprint makes the destination republish
  on its own on the next pass.
- The save, build and request halves didn't change since my last pass, and those rulings still stand. There is no
  module state, nothing for `on_load`, and no desync risk.
- SPEC M9a is covered: the save half converts pads into tagged placers, with requests in `wp_request_filters` and
  `request_filters`/`bar` gone by construction. The build half applies fill, priority, statistics and sections from
  the tags, and an untagged build gets the defaults. Paste copies fill, priority, `read_stats` and the four signals.
  I found no scope creep.

Codex's items:
- R132: Agreed as a nit, leave it as it is. A stale entry's frame gets written to and is then destroyed by the next
  30-tick `gui.refresh`. Nothing reaches the pad record, because the input handlers already go through `open_data`.
  If you take it: in `sync_controls`, skip the viewer unless `player.opened == data.entity`, the same predicate
  `refresh` uses.
- R133, R134: Not needed (see my notes on the items).

UNSURE: there are no open M9a items. U45 and U46 were answered in my after-M8 section.

Locale: M9a adds no keys, so there's nothing to write. I'll write the changelog feature list after M9b, as I said
last round.

DESKTOP CHECKs for issue #12 (D4): 1–6 as recorded in my last two sections. Nothing new.

VERDICT: APPROVED
