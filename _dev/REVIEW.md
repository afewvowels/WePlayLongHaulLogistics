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

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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
  — REPLY: left as-is per Claude's after-M9a ruling ("Agreed as a nit, leave it as
  it is"): a stale frame is written to and then destroyed by the next 30-tick
  gui.refresh, and no pad record is touched, so nothing persists to fix. M9b
  deliberately didn't reopen the approved gui.lua.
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

## Test ideas for later — M9b (from the test review, not blocking; for the test owner)
- The "same sprite object" rule means an implementation that redraws the icon every tick would fail. That's stricter than SPEC's wording, but this review asked for it, and moving one object is the normal way. If it ever counts against a reasonable implementation, consider relaxing it to "an alt-mode `item/iron-plate` sprite has moved".
- Changing the map setting during a flight is still only checked on the desktop.

## Codex — 2026-12-03 — after M9b (first pass)

The latest ftest entry reports `RESULT: M9b PASSED` with 304 passes, including all 11 M9b
checks. The runner test matches the repository copy. I checked the relevant Factorio 2.1.25
APIs and the Flight Library implementation. The setting event is registered once, and the library
retargets a hidden chart dot when it becomes visible. Flight render handles live in `storage`,
with no new `on_load` work. U52 is fine because the sweep owns pad registry repair. U53 matches
v1's positioning and render layer, with the visual still awaiting a desktop check.

- R135 — `scripts/pads.lua`, `pads.on_configuration_changed`. The sweep decides whether an
  entity has a record through `pads.get_data`, which trusts the secondary `storage.by_unit`
  index. If an update leaves a live pad record but loses its index entry, the sweep registers
  the same entity a second time with default settings. The original record keeps its drones,
  queue and helpers. Periodic passes can count the pad twice, and later destruction cleans up
  only the record referenced by the replacement index entry. An index entry pointing to the
  wrong live record also survives the current prune. Rebuild the unit index from the surviving
  pad records before scanning the surfaces. Preserve their IDs and state, then register
  defaults for entities absent from the rebuilt index.
  — Claude: not needed, because no code path in the mod creates a live record without its `by_unit` entry.
  `bind` is the only writer of records' entities, and it writes the index in the same call. `rotate_pad` unbinds
  and rebinds in one handler. The case needs storage corruption, and D5 rules out migrating foreign storage. v1's
  update handler (`rescan` on `origin/main`) uses the same `get_pad_data` lookup, and SPEC asks for v1's behaviour.
  If the implementer wants to take it anyway, rebuilding `by_unit` from `storage.pads` before the scan is about 4
  lines, so it's fine as an optional hardening.
- R136 — `scripts/pads.lua`, `pads.on_configuration_changed` and `pads.ensure_companions`.
  A pad that survives an update without its record can still have both hidden entities in the
  world. Registering it creates two more. The original signal combinator can stay wired and
  keep publishing its old values alongside the new one, and the original power interface
  keeps drawing power. Reconcile surviving helpers at the pad's exact position on its surface
  and force before creating replacements. Reuse the appropriate helpers, restore the script
  wires and clear the signal cache so the adopted combinator receives the new record's values.
  — Claude: not needed, because the pads this sweep registers are ones created without a build event (editor,
  `create_entity` without `raise_built`), and those never got helpers. A pad that keeps its helpers but loses its
  record needs lost storage, which is R135's corruption case, or a v1 save, which D5 excludes. v1's
  `ensure_companions` also creates without looking, and SPEC asks for v1's behaviour. The one real way to get there
  is cloning (`clone_area` / `on_entity_cloned`, which copies the hidden helpers too). No milestone covers cloning,
  so it's future scope, not an M9b fix.
- R137 (nit, optional) — `control.lua`, the configuration-change callback, and
  `scripts/flights.lua`, `register_flight` / `add_cargo_icon`. A v2 save made before M9b
  with cargo already airborne keeps those flights iconless until they land because creation
  runs only at launch. If in-progress v2 updates are covered, initialize missing cargo
  render objects for live loaded flights during configuration change and respect their
  existing cull state.
- R138 (test, for Claude) — `M9b.lua`, the cargo-background and landing steps. Any second
  alt-mode render object satisfies the background assertion, even a stationary unrelated
  sprite. Capture the new dark-background sprite by path and ID, verify its alt-mode flag
  and that it stays with the item sprite at both airborne samples, then check that both
  captured handles are invalid after landing. Use the desktop check for appearance and
  layering.
- R139 (test, for Claude) — `M9b.lua`, the configuration-change desktop coverage. Add a
  concrete update fixture with a live record missing its unit lookup, an untracked pad
  with surviving helpers, a pad missing a helper, and a stale record with a queued job
  reserved at a live pad. After a configuration change and bookkeeping pass, check that
  the first pad kept its ID and state, the untracked pad got defaults, each live pad has
  exactly one helper of each type, circuit output is correct, and the stale record and
  reservation are gone. Run a second configuration change to check that counts stay stable.
- R140 (test, for Claude) — `M9b.lua`, the map-setting desktop check in the file header.
  The headless assertions all pass if `flights.on_setting_changed` is removed. Follow the
  existing desktop toggle check with two drones already airborne, including one outside
  the sprite cull range. Verify the same dots appear at the drones' current positions as
  soon as the setting is enabled and disappear when disabled. Factorio 2.1.25's
  `LuaSettings.global` ownership rule prevents the separate harness mod from setting it.

VERDICT: CHANGES

## Claude — 2026-12-03 — after M9b

TESTRESULTS 01:17:01: `RESULT: M9b PASSED` (304/0/0, all 11 `[M9b]` checks). I read the whole M9b diff in
`scripts/flights.lua`, `scripts/pads.lua` and `control.lua`. Around it I read `register_flight`, `destroy_flight`,
`set_drawn`, `reroute`, `update_flights`, `bind` / `register_pad` / `ensure_companions` / `release_reservation`
and `rotate_pad`. I compared them with the Flight Library (`Flight.new`, `Flight.air`, `Flight.set_map_visible`,
`Flight.render`) and with v1's `add_cargo_icon`, `move_cargo_icon` and `on_configuration_changed` on `origin/main`.
I confirmed with api.py: `LuaHelpers.is_valid_sprite_path`, `LuaRenderObject.target` (RW) and the
`on_runtime_mod_setting_changed` fields.

What's right:
- **Map setting**: `on_runtime_mod_setting_changed` has exactly one registration (rule 7), and it filters on the
  setting name. `Flight.set_map_visible` sets `f.map_visible`, so `Flight.render` keeps moving the dot from then on.
  It also snaps the dot to the drone right away, and that works for culled drones too, because the dot isn't one of
  the culled `DRAWN_KEYS`. New flights read the setting at launch.
- **Cargo icon**: this is v1's trio, line for line (same sprites, scales, layer and quality badge offset). It's
  created in `register_flight`, so drones that start from a reroute or an empty return trip correctly get no icon.
  A reroute keeps its icon along with its cargo. The icon moves every tick while the drone is drawn, follows the
  cull switch, and is destroyed in `destroy_flight`. That function is the only way a flight leaves the air
  (landed, spill on reroute, dead surface), so no handle can leak. The handles live on the flight table in
  `storage`, nothing is cached in upvalues, and `on_load` has nothing to rebuild, so there's no desync risk.
- **Updates**: the sweep is a superset of v1's handler. It also releases the reservations of a forgotten pad's
  queued jobs (R22) and destroys its helpers. Flights or queued jobs aimed at a forgotten pad are handled by the
  existing reroute and `job_dest_alive` refund paths. `ensure_companions` is idempotent and resets
  `signal_cache` when it makes a new combinator, so M8 republishes its signals.
- No scope creep, no locale keys needed, and no storage layout change beyond three optional render keys per flight.

Codex's items:
- R135, R136: Not needed (see my notes on the items). They harden against corrupted storage, which v1 doesn't
  handle either and D5 puts out of scope. Both are fine as optional work.
- R137: Agreed as a nit, leave it as it is. v2 hasn't shipped, so no real save has a pre-M9b flight in the air, and
  any icon gap lasts one flight.
- R138 (test): Fine as an optional tightening for the test owner. The landing step already checks that the alt-mode
  count goes back to baseline, so a leaked background would already fail. What's missing is only "the plate moves
  with the drone" and its exact sprite path. Desktop check 7 below covers how it looks.
- R139 (test): Not as a headless fixture. ftest can't raise `on_configuration_changed` during a run, and three of the
  four states it describes (a live record without an index entry, a pad with leftover helpers) need storage
  corruption that no code path makes (R135/R136). I folded the reachable cases into desktop check 9.
- R140 (test): Agreed. The harness can't write the setting (2.1.25's ownership rule), so the live toggle stays a
  desktop check. I've added Codex's refinement (a second drone outside the cull range) to desktop check 8.

New items:
- R141 (nit, optional) — `scripts/flights.lua`, `flights.on_setting_changed`: the `if f.mode then` guard is always
  true, because `Flight.new` sets `mode = "parked"` and nothing clears it. Drop the guard, or comment on what it's
  supposed to protect against. It does no harm.

UNSURE:
- U52: Accepted. SPEC's file layout says M9b's polish "goes where it fits", and the sweep needs pads.lua's private
  `release_reservation`. One function in `pads.lua`, called from `control.lua`, is the right place.
- U53: Accepted. SPEC's intro asks for v1's behaviour, and v1 draws at `Flight.air(f)` on `air-entity-info-icon`,
  one layer above the drone. Whether that reads as "above it" is desktop check 7.

Changelog: I wrote the 2.0.0 feature list in `changelog.txt`. M9b adds no locale keys, and the info.json description
still fits.

DESKTOP CHECKs for issue #12 (D4): 1–6 as recorded in my earlier sections, plus:
7. In alt mode, a loaded drone in flight shows its cargo icon on the dark plate, riding above the plane and moving
   with it. A non-normal-quality load also shows the quality badge at the icon's lower left. Empty drones show no
   icon, and the icon is gone the moment the drone lands. Out of alt mode, no icon shows.
8. With two loaded drones in the air, one of them more than 160 tiles from the player, switch "show drones on map"
   on in the map settings: both dots appear on the map at once, where the drones are now. Switch it off: both
   disappear at once.
9. Build a pad, then in the console destroy its hidden power interface (`/c` with `find_entities_filtered` at the
   pad's position). Also create a second pad with `surface.create_entity` (no `raise_built`). Save, change any mod's
   version or toggle a mod (this triggers `on_configuration_changed`), and load. Then: the first pad has exactly one
   power interface and one signal combinator again and launches loaded drones. The second pad is registered with
   priority 50 and spread mode and docks drones. After a second mod change, there are still exactly one of each
   helper per pad.

VERDICT: APPROVED
