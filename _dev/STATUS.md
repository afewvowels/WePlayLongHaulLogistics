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
| M7b | #17 | done (attempt 3: review fixes R92 + nits R93, R97; R94/R95/R96 test items marked REPLY) | `RESULT: M7b PASSED` (pass=255 fail=0 pending=0) |
| M8 | #9 | done (attempt 2: review fixes R100, R102, R106, R107 + nit R108; R101 closed via R107 per Claude's narrowing; R103–R105 test items marked REPLY) | `RESULT: M8 PASSED` (pass=276 fail=0 pending=0) |
| M9a | #18 | done (escalation, R129 fixed, R130/R131 desktop checks) | `RESULT: M9a PASSED` (pass=293 fail=0 pending=0) |
| M9b | #19 | done (attempt 1, run 1) | `RESULT: M9b PASSED` (pass=304 fail=0 pending=0) |

## Changes per milestone
(Newest first: what you changed and why. Add, don't overwrite.)

### M9b (2026-12-03, attempt 1)
Polish (issue #19). Three SPEC bullets. Files: `scripts/flights.lua` (alt-mode cargo icon
+ live map-dot update), `scripts/pads.lua` (the configuration-change pad sweep),
`control.lua` (route `on_runtime_mod_setting_changed` and extend `on_configuration_changed`).
No locale keys added (the cargo icon needs none; it reuses `item/<name>` sprites). No new
event registrations were duplicated (rule 7: `on_runtime_mod_setting_changed` gets its one
handler; `on_configuration_changed` was extended in place).

- **Map setting applies at once** (SPEC bullet 1): new `flights.on_setting_changed(event)`
  — on `wp-long-haul-show-map-drones` it loops `storage.flights` and calls
  `Flight.set_map_visible(f, value)` for each drone already in the air. That flag both
  shows/hides the chart sprite and re-targets it to `f.pos` on the way back on (the library
  skips moving a hidden dot, so it would otherwise be stale). `control.lua` registers this
  one handler. New flights already read the setting at launch through `flight_options`, and
  the other map settings need no handler (every pass reads `read_cfg` fresh).
- **Alt-mode cargo icon** (SPEC bullet 2): `add_cargo_icon(f)` in `register_flight` (v1's
  trio: `utility/entity_info_dark_background` plate at scale 0.5, the cargo's `item/<name>`
  sprite at 0.45, and a `quality/<name>` badge at 0.2 lower-left for non-normal cargo), all
  `only_in_alt_mode = true`, `render_layer = "air-entity-info-icon"`, target
  `Flight.air(f)`. `move_cargo_icon(f)` re-targets them to the drone every tick in the
  update loop (skipped while culled; `set_drawn` toggles their visibility and snaps them
  back on un-hide). `destroy_flight` destroys all three keys — this is the one place a
  flight leaves the air (landed loop + surface-dead + reroute-no-pad spill), so the icons
  always go when the drone lands. The `entity_info_dark_background` sprite path was checked
  with a runtime `helpers.is_valid_sprite_path` guard at creation (it exists in vanilla base
  in 2.1.25; the guard keeps the icon without a plate if a mod ever removes it).
  - The test checks the *same* iron-plate sprite object moves ≥ 2 tiles in flight, so the
    implementation moves one persistent object each tick rather than redraw.
- **Updates** (SPEC bullet 3): `pads.on_configuration_changed()` — forget pad records whose
  entity is gone (releasing queued-job reservations + destroying stranded helpers, the same
  cleanup as `on_object_destroyed`), drop orphan `storage.by_unit` entries, register pad
  entities with no record on any surface via `register_pad` (defaults), and `ensure_companions`
  every live pad to re-create missing hidden helpers (idempotent; forgets the M8 signal
  fingerprint on a fresh combinator so statistics republish). Called from `control.lua`'s
  extended `on_configuration_changed`, after the existing `ensure_storage` + tier-cache reset.
  Rationale: `flights.on_setting_changed` is the live map-dot pass; the pad sweep belongs in
  pads.lua (it owns the registry), so `control.lua` reaches into `pads`, not `flights`, for it.
- **Evidence**: `ftest --milestone M9b` run 1: `RESULT: M9b PASSED` (pass=304 fail=0
  pending=0). All 11 `[M9b]` checks green (alt-mode iron-plate sprite exists, a second
  alt-mode object is the plate, the same sprite moves in flight, exactly one hidden chart
  dot added, and after landing both cargo render objects are gone with the alt-mode count
  back to baseline). All 293 earlier checks unchanged; no script errors in factorio-current.log.
- **REVIEW.md**: R132 (gui.lua live-viewer predicate, optional nit) marked REPLY — left
  as-is per Claude's after-M9a ruling. The M9b "test ideas for later" (same-object rule;
  mid-flight setting change) are satisfied / are desktop-only (D4).

### M9a (escalation)

- R129 — `scripts/blueprints.lua` returns the destination pad and the setting
  groups to sync. The existing paste event in `control.lua` passes them to
  `gui.sync_pad` in `scripts/gui.lua`, which uses the existing controls sync for
  every viewer of the destination pad.
- A paste always refreshes the statistics checkbox, signals and picker enabled
  state. Fill and priority refresh only when their effective values change,
  preserving draft priority text when the stored priority stays the same.
- The M9a suite passed with 293 checks, including all 16 M9a checks.
  R130 (multiplayer panel update) and R131 (non-normal request quality) remain
  unverified desktop checks 4 and 6 under D4.

### M9a (2026-12-03, attempt 3 — review fixes)
Fixed the open items of the second after-M9a round (Codex first pass: R124 blocker,
R125/R126 nits; Claude: R128 nit, and rulings that R125 collapses to one `entity.valid`
line and R127 is a desktop/test-owner item). Files: `scripts/blueprints.lua` only.
No new registrations, no locale keys, no other module touched.

- **R124 (blocker) — `on_setup_blueprint` wire filter**: the tuple test now reads
  `converting[wire[1]] or converting[wire[3]]`. Verified with api.py: the 2.1.25
  `BlueprintWire` concept is `{source_entity_number, source_wire_connector_id,
  target_entity_number, target_wire_connector_id}`, so the old `wire[2]` read a
  connector id (small ints 1/2) as an entity number — an unrelated red/green wire
  died whenever a pad was blueprint entity 1 or 2 (pads are often first), while a
  wire *targeting* a pad survived with a connector the placer lacks, which could
  make the single guarded `set_blueprint_entities` write fail and leave the whole
  blueprint with raw chest entries. Both entity-number fields are compared now;
  pad-incident wires are still dropped per Claude's R122 decision.
- **R125 (nit, Claude's exact one-line form)** — `apply_request_sections`:
  `if not entity.valid then return end` at the top of the
  `for _, saved in ipairs(sections)` loop. `set_slot` raises
  `on_entity_logistic_slot_changed` instantly (api.py confirms), so another mod
  could destroy the pad mid-loop and `group_is_new(entity.force, …)` would then
  read an invalid entity outside any guard. Nothing more, as Claude prescribed.
- **R126 (nit)** — `blueprint_holder`: both `LuaItemStack` paths (`event.stack`,
  `player.blueprint_to_setup`) check `valid` before `valid_for_read` (api.py
  documents the two properties separately), so a stale handle falls through to the
  next holder instead of raising.
- **R128 (nit)** — the `set_slot` failure log prints `saved_filter.name` (the
  filter's signal name); `saved` is the section and has no `name`, so the old line
  always logged `nil`.
- **R127** (test/desktop item for the test owner) marked REPLY; headless cannot
  raise `on_player_setup_blueprint` (Claude's own note), and the R124 fix is
  exactly the behaviour the proposed fixture checks.
- Evidence: `ftest --milestone M9a` run after the fixes: `RESULT: M9a PASSED`
  (pass=293 fail=0 pending=0) — all 16 `[M9a]` checks green, all 277 earlier
  checks unchanged, no script errors or tracebacks in factorio-current.log.
  The save half itself remains review + desktop only (D4); Claude's desktop
  checks 1–5 stand.

### M9a (2026-12-03, attempt 2 — review fixes)
Fixed the open items of the after-M9a round (R115, R116, R117, R118 blocking; R122
the prescribed rewrite, which absorbs R115; R123 nit, taken; R119–R121 are test-owner
items marked REPLY). Files: `scripts/blueprints.lua` only — `control.lua`'s routing
and every other module are untouched, so the event registrations, M8's approved code
and all earlier checks stand as reviewed. No locale keys, no new registrations.

- **R122 (and R115) — `on_setup_blueprint` rewritten** as one pass over the
  snapshot plus one guarded write. Each entry whose name is in `C.DIR_BY_PAD` is
  rebuilt from scratch as `{entity_number, name = C.PLACER, position, direction,
  quality, mirror, tags = merged}`; `merged` copies the entry's existing `bp.tags`
  first and then sets the five `wp_*` keys (fill/priority/read_stats/stat_signals
  only when the pad record resolves — R118; `wp_request_filters` always from
  `bp.request_filters`). The container-only fields (`control_behavior`, filters,
  `bar`, `request_filters`, `items`, `wires`) are left behind — BlueprintEntity has
  no simple-entity variant carrying them — and SPEC's "clear request_filters and
  bar" is satisfied by construction. Non-pad entries are kept, with every wire
  tuple touching a converted pad dropped from their `wires` (nil if that empties
  the list). The whole list is submitted once through
  `pcall(holder.set_blueprint_entities, ...)`; a failure `log()`s and leaves the
  blueprint exactly as the game made it. All `set_blueprint_entity_tags` calls are
  gone, which kills R115's snapshot-overwrites-tags bug. If no entry converts the
  handler writes nothing at all.
- **R118 — `blueprint_holder`** gained the third fallback
  `player.blueprint_to_setup` (api.py: `LuaPlayer.blueprint_to_setup:
  LuaItemStack`), guarded by `valid_for_read and is_blueprint`; a missing/unusable
  `event.mapping` no longer aborts the conversion — pads still become placers
  carrying their serialized requests, and the settings tags are written only when
  `real.valid and real.name == bp.name and pads.get_data(real)` all hold.
- **R116 — `request_filter`** (build side): zero-minimum filters are restored.
  `count >= 1` writes `min` and takes `comparator = "="` with quality defaulted to
  `"normal"` when absent (v1's fallback; 2.1.25 makes both mandatory there).
  `count == 0`/absent passes the saved `comparator` (when a string) and the
  resolved `quality` through inside `value` and keeps `max_count` as `max`.
  U48's premise was wrong (the comparator lives inside the SignalFilter, not at
  the LogisticFilter top level) — the code and its comment now say so. The signal
  still goes through `circuits.normalize_signal` (unknown prototype / bad quality /
  drone item → filter dropped), so M3/R107 holds either way. Rejected
  `set_slot`/multiplier writes are `log()`ged with the reason — "diagnosable".
- **R117 — multiplier**: the `math.floor(multiplier)`/`>= 1` coercion is gone. A
  saved finite float (`== itself`, `> 0`, `~= math.huge`) is assigned to
  `section.multiplier` as it is (1.5 stays 1.5, 0.5 reaches the engine's own
  range check) inside the existing pcall.
- **R123 (optional, taken)**: `group_is_new(force, name)` calls
  `force.get_logistic_group(name, type)` (api.py-confirmed) for BOTH
  `defines.logistic_group_type.roboport` and `.with_trash`.
  `apply_request_sections` writes a named-group section's saved
  filters only when the group did not exist on the force before `add_section`
  (brand-new group, sole member, nobody shared to disturb); existing groups keep
  R12's skip, and a failing/absent check reads conservative ("exists" → skip).
  Note the group probe runs *after* the pad's manual sections were cleared, so a
  group this pad was the last member of correctly counts as new (it is
  re-created). Flagged as U51 (group-type ambiguity).
- Test items R119–R121 (for the test owner, non-blocking per Claude) marked
  REPLY; the code is ready for the fixtures they propose (sparse slot indices,
  fractional multipliers, max-only rows, new-group filter import, disabled-source
  second paste). R121 maps onto Claude's desktop checks 1–3.
- Evidence: `ftest --milestone M9a` runs 1 and 2 (run 2 after the both-group-type
  probe refinement): `RESULT: M9a PASSED`
  (pass=293 fail=0 pending=0) — all 16 `[M9a]` lines green (row 1 east pad with
  both sections, multiplier 2 and the silent combinator, rows 2–4 unchanged), all
  277 earlier checks unchanged, no Error/traceback lines in factorio-current.log.
  The rewritten save half itself stays review + desktop only (D4): headless
  Factorio cannot set up a player blueprint, exactly why R115's bug survived the
  first green run.

### M9a (2026-12-03, attempt 1)
Blueprints and settings paste (issue #18). Files: `scripts/blueprints.lua` (new),
`scripts/pads.lua` (pads.on_built / swap_placer now *return* the registered pad record —
no behaviour change), `control.lua` (the five build registrations go through one
`route_built` wrapper that also calls blueprints; two new event registrations:
`on_player_setup_blueprint`, `on_entity_settings_pasted`). No locale keys, no prototype
or settings changes, no new nth_tick intervals (rule 7 holds: one handler per event id).

- **Building**: every build/revive event carries `tags` (2.1.25: `on_built_entity`,
  `on_robot_built_entity`, `on_space_platform_built_entity`, `script_raised_revive` —
  not `script_raised_built`, which has no tags field). `route_built` takes the record
  `pads.on_built` now returns and hands it the raw tags: `wp_fill` (Lua truthiness),
  `wp_priority` (number, floored, clamped 0–255 like `dispatcher.set_priority`),
  `wp_read_stats` (Lua truthiness), `wp_stat_signals` (REPLACES all four choices, each
  through `circuits.normalize_signal` — same R106 validation and R107 drone-item
  rejection as remote `set_stats`), and `wp_request_filters` (BlueprintLogisticSections
  shape): all manual sections of the fresh pad are removed and the saved ones re-added
  in order with their filters, `multiplier` and `active` flag (clear-then-rewrite as
  `pads.write_sections` does for rotation). Each filter's signal goes through
  `normalize_signal` (unknown prototype / bad quality / the drone item → the filter is
  dropped, so a blueprint can never put a drone request on a pad, SPEC M3), `count` →
  `min`, `max_count` → `max`. `trash_not_requested` is applied when boolean. Without
  tags the M2 defaults stand (row 3). Section writes are pcall-guarded: a hand-made
  bad tag costs that section, not the build.
- **Copy-paste**: `on_entity_settings_pasted` copies `fill`, `priority`, `read_stats`
  and a fresh plain `stat_signals` table (re-validated, so D never aliases S's table)
  from source to destination; both ends must resolve to registered pads, and the game
  itself carries the logistic requests and circuit settings.
- **Saving** (`on_player_setup_blueprint`, review + desktop only per D4): holder is
  `event.stack` when it is a blueprint, else `event.record` (the docs say the record
  being reassigned is writable even from the "my blueprints" shelf). For each entry
  whose name is a pad prototype, `event.mapping.get()` (entity_number → real entity)
  resolves the storage record; the entry gets
  `set_blueprint_entity_tags{wp_fill, wp_priority, wp_read_stats, wp_stat_signals,
  wp_request_filters = bp.request_filters (as the blueprint stored them)}`, becomes the
  placer with the pad's direction, and its `request_filters` and `bar` are cleared;
  then `set_blueprint_entities(entities)` writes the set back. The pads themselves are
  untouched.
- Review items: the after-M8 round is APPROVED with no open blockers. R109 (sort the
  fingerprint keys) is Claude's optional nit; left undone deliberately — circuits.lua is
  an approved M8 file and a write-order change there could churn M8's passing checks
  without fixing anything the SPEC requires. R110/R111 are closed by Claude's rulings,
  R103–R105/R112–R114 are test-owner items.
- Evidence: `ftest --milestone M9a` run 1 and run 2 (after the item/fluid type guard):
  `RESULT: M9a PASSED` (pass=293 fail=0 pending=0) — all 16 `[M9a]` lines green (row 1
  tagged east pad incl. both sections and the silent combinator, row 2 tagged signals
  only, row 3 defaults, row 4 paste + pasted statistics on the wire), all 277 earlier
  checks unchanged, no script errors or tracebacks in factorio-current.log.

## UNSURE
- U52 (M9b): the milestone heading names `scripts/flights.lua`, `control.lua`, but the
  configuration-change sweep needs pads.lua internals (`release_reservation` is local; the
  forget path mirrors `on_object_destroyed`). I put `pads.on_configuration_changed()` in
  `scripts/pads.lua` (one function) and only wired it in `control.lua`, reading the SPEC file
  list as "polish goes where it fits". The other two bullets live exactly where the heading
  says. Revert-friendly: moving the sweep body into control.lua costs nothing but clarity.
- U53 (M9b): v1 draws the cargo icon trio at `Flight.air(f)` with no extra height offset —
  SPEC's "riding above it" is achieved by the `air-entity-info-icon` layer (161) rendering
  above `air-object` (160). I matched v1 pixel-for-pixel (behaviour must match v1, SPEC intro)
  rather than inventing a y-offset; the visual is a desktop check anyway (D4).

## Resolved
- U51 (M9a attempt 2): answered by Claude in the second after-M9a round — accepted,
  "checking both group types is the right call... Leave the code as it is either way."
  Desktop check 5 (his new one) pins which group type requester sections register
  under; until then the both-type probe stays.
- U47 (M9a): answered by Claude's R122 — build clean placer entries from scratch,
  drop the pad's wires, one guarded `set_blueprint_entities`. Implemented in attempt 2
  (no leftover container fields at all, so the "engine tolerates them?" question is
  moot; the guarded write logs instead of erroring).
- U48 (M9a): premise was wrong per Claude's R116 answer — the comparator lives inside
  `value` (SignalFilter), not at the LogisticFilter top level. Attempt 2 passes it
  there: "=" (mandatory) for min >= 1 rows, saved comparator for zero-min rows.
- U49 (M9a): answered — accepted, and improved by R123 (taken in attempt 2): a
  brand-new force group's saved filters are now written (nobody shares it yet);
  pre-existing groups keep the skip. See U51 for the group-type caveat.
- U50 (M9a): superseded by R117 — no floor, no clamp to 1; the saved finite float
  goes to the property unchanged inside the pcall and the engine enforces its range.

