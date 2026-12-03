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
| M9a | #18 | done (attempt 1, runs 1–2) | `RESULT: M9a PASSED` (pass=293 fail=0 pending=0) |
| M9 | #10 | M9b not started | |

## Changes per milestone
(Newest first: what you changed and why. Add, don't overwrite.)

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

### M8 (2026-12-02, attempt 2 — review fixes)
Fixed the open items from the M8 review round (R100, R102, R106, R107 blocking; R108 nit,
done; R101 closed through R107 per Claude's narrowing; R103/R104/R105 are test-owner items
marked REPLY). Files: `scripts/circuits.lua` (main), `scripts/gui.lua`, `scripts/pads.lua`.
No new event registrations, no locale keys, no prototype or test changes.

- R100 — settings paths no longer drop the last-written fingerprint: the
  `data.signal_cache = nil` lines in `circuits.set_stats` and both in gui.lua (the checkbox
  handler and the picker handler) are gone, so the fingerprint comparison alone drives writes.
  `set_stats(unit, nil, nil)` after an outside overwrite now writes nothing on the next pass
  (nothing changed); a remap that moves the desired output still lands, because the
  fingerprint differs on its own. `pads.ensure_companions` clears `data.signal_cache`
  whenever it creates the combinator, so a re-created helper (M9b's path) republishes — this
  is the fix for the gap Claude pointed out in attempt 1's STATUS claim ("the cache is
  cleared … so the values come back after M9b re-creates the helper"), false as the code stood.
- R102 + R106 + R108 — one new validator/normaliser, `circuits.normalize_signal(signal)`,
  returns `{type, name, quality}` or nil:
  - `type` must be one of the eight 2.1.25 SignalIDTypes (api.py), mapped to its runtime
    registry — item, fluid, virtual_signal, entity, recipe, quality, space_location,
    asteroid_chunk (every table confirmed against api.py LuaPrototypes).
  - `name` must exist in that registry (so `{type = "virtual", name = "iron-plate"}` and
    `no-such-signal` are invalid), quality (a name string or a LuaQualityPrototype — both
    forms, R102) must resolve into `prototypes.quality` (`quality = 3` is invalid).
  - Anything invalid makes the WHOLE choice "no signal" for that statistic (R106), at store
    time in both setters (`set_stats`, `gui.on_elem_changed`) and again at read time in
    `gather` — a bad remote call can never reach `section.filters` and brick the save.
  - The one normalised table is used for both the fingerprint key (`signal_key`) and the
    filter value; `filter_value` is deleted, and quality is kept for every signal type, not
    just items (R108). Prototype qualities never reach storage (they are not
    saveable-object-safe), only their names.
  - The write is additionally wrapped in `pcall` (R106's optional clause): a combinator that
    cannot be written is logged once per pad (new additive field
    `data.signal_error_logged`, cleared on the next successful write) instead of raising from
    the 30-tick handler forever. See U46.
- R107 — the `wp-long-haul-drone` item is rejected as a statistic signal in every quality,
  inside `normalize_signal`: the remote stores "no signal" for that statistic, the panel
  picker refuses the pick and is restored through `set_picker` (R97's reject branch), and
  `gather` re-normalises stored choices every pass, so data saved before this fix never
  outputs it either. The pad's own statistics therefore cannot put a drone item signal on
  the pad's network, so a "Set requests" pad cannot turn them into bot drone requests
  (SPEC M3/M8). R101's in-scope half (the pad's own output) is closed by this; the external
  combinator half stands excluded by Claude's ruling.
- gui.lua now `require`s `scripts.circuits` for the shared normaliser (acyclic: circuits
  requires only constants + pads; gui was already downstream of pads).
- Evidence: `ftest --milestone M8` run 1 (attempt 2): `RESULT: M8 PASSED`
  (pass=276 fail=0 pending=0) — all 21 `[M8]` checks green (row 3's silent remap, row 4's
  add-up and row 5's unchanged-pass overwrite survival all hold with the fingerprint no
  longer force-cleared), all 255 earlier checks unchanged, no script errors or tracebacks in
  factorio-current.log. The new validation/reject paths are remote/GUI paths M8.lua does not
  exercise with bad data (those checks are R103–R105 for the test owner); they are
  review-verified.

### M8 (2026-12-02, attempt 1)
Circuit network (issue #9). Files: `scripts/circuits.lua` (new), `control.lua` (one call
added to the existing 30-tick bookkeeping handler), `scripts/remote.lua` (`set_stats`),
`scripts/dispatcher.lua` (the two-line `is_shippable` guard, see U43). No storage-shape
change: pads already carry `signals`, `read_stats`, `stat_signals` (M2/M5) and
`signal_cache` (written by M7b's handlers, first used here). No locale keys, no prototype
changes, no new event registrations.

- `scripts/circuits.lua` `update()` — the 30-tick pass (SPEC M8). Per pad: available =
  `data.drones`, at_pad = docked + `#data.queue` (jobs still waiting on the runway),
  inbound = `data.inbound_drones` (drones flying here), network = every drone on the pad's
  surface. `surface_totals()` computes the network number once per surface per pass
  (docked + waiting at every pad on that surface + every flight in the air on it), so a
  pad on another surface (E in the test plan) is never counted — same shape as v1's
  `script.on_nth_tick(30)` totals. Drones parked in a chest (over capacity) are inventory
  items, not network drones (v1 parity).
- Statistics are summed per chosen signal in `C.STATS` order, so two statistics on one
  signal add up (row 4: available + network = 9 on signal-A), a statistic with no signal is
  not output, and `read_stats` off produces an empty set ("outputs nothing").
- Write-only-on-change (SPEC: "the pad remembers what it last wrote"): a fingerprint
  (`type|name|quality=count;…`) lives in `data.signal_cache`; the combinator is rewritten
  only when it moves. `nil` means "must write" — gui's checkbox/picker handlers already set
  it to nil, and so does `set_stats` and a pad whose combinator has gone missing (so the
  values come back after M9b re-creates the helper). The cache is updated only after a
  successful write, so a pad that could not be written is retried next pass.
- `write_section` writes the first section of the pad's hidden `wp-long-haul-pad-signals`
  combinator (created by `pads.ensure_companions`, M2, script-wired to the pad):
  `section.filters = {…}` (assigning replaces the section's filters in 2.1.25), then a sweep
  clears any index we did not write. The sweep is belt-and-braces for the same outcome, and
  it is what makes an empty write silent. Verified by row 5: an outside `signal-Z = 99`
  survives a 30-tick pass while the values are unchanged, and the whole section is replaced
  once they move.
- Quality rides through (R86: "M8 and M9 will then carry the quality through for free"):
  an item signal picked at a non-normal quality is written with that quality and is a
  separate fingerprint key; virtual signals are written without a quality (which reads as
  normal anyway).
- `set_stats(unit_number, read_stats, signals)` (SPEC remote table): `false` unless the unit
  number is a live registered pad (the same guard `dispatcher.set_priority`/`set_fill`
  use); `read_stats` nil leaves the flag alone (row 3's second call); a `signals` table
  REPLACES all four choices, and a missing or nameless entry means that statistic gets no
  signal. Values are stored as full SignalIDs, so the panel's pickers and the wire agree.
- control.lua: `circuits.update()` runs inside the existing `BOOKKEEPING_INTERVAL` handler
  (rule 7: still one registration for that interval, now four modules), after
  `docking.update` so drones that just docked reach the wire in the same pass, and before
  `gui.update` so a live panel and the wire agree.
- `scripts/dispatcher.lua` `requested_items` now ignores compiled request filters that are
  not item signals (`is_shippable`), because M8 is what puts drone statistics on a pad's own
  circuit network and a pad in "Set requests" mode compiles its requests from that network.
  `items_per_drone` and the inventory/network `get_item_count` reads take an item name, so a
  virtual signal sneaking into the need list would be chased as cargo and then rejected by
  the API. Flagged as U43 (it touches an M5 file).
- DESKTOP CHECKs for issue #12 (D4, not headless-testable): a pad set to "Set requests" from
  a circuit still takes item requests from the wire, and its own drone statistics never turn
  into drone requests. Why the code is safe to read that way: the four default statistics are
  virtual signals (never the `wp-long-haul-drone` item), M3's `strip_drone_requests` removes
  a hand-made drone request from manual sections, the dispatcher ignores non-item filters
  (U43), and M8 writes only to the combinator — the requester point's circuit-controlled
  section is not `is_manual`, so a script cannot edit it by design (2.1.25 docs) and we never
  try.
- Evidence: `ftest --milestone M8` run 1: `RESULT: M8 PASSED` (pass=276 fail=0 pending=0)
  first run; run 2 after the U43 guard: `RESULT: M8 PASSED` (pass=276 fail=0 pending=0). All
  21 `[M8]` lines green (rows 1–5: defaults with another surface excluded, waiting job +
  inbound + network total, `read_stats` off silent and `nil` preserving off, two statistics
  on one signal = 9, non-pad returns false, in-flight values, signal-Z surviving an unchanged
  pass and being replaced after a change, whole sequence finished), all 255 earlier checks
  unchanged, no script errors or tracebacks in factorio-current.log.

## UNSURE
- U47 (M9a): the blueprint-save half (`on_player_setup_blueprint`) is unverifiable
  headless (D4). Choices made: holder = `event.stack`, falling back to `event.record`
  (docs say the record is writable even from the "my blueprints" shelf); a pad entry
  keeps all its other blueprint fields (filters, control_behavior, wires, items) when
  it becomes a placer — SPEC only asks to clear `request_filters` and `bar`. Whether
  the engine tolerates those leftover fields on a simple-entity-with-owner entry
  (and how the leftover wires read) needs the issue-#12 desktop pass.
- U48 (M9a): 2.1.25's runtime LogisticFilter (set_slot) has no `comparator` key, so a
  BlueprintLogisticFilter's `comparator` is dropped when building from the tag
  (`count` → `min`, `max_count` → `max`). Passing the key would raise "unrecognized
  key", and "=" is the runtime default, so plain vanilla requests round-trip.
- U49 (M9a): a tagged section with a non-empty `group` is re-added to that force-wide
  group but its filters are skipped, mirroring R12 / `pads.write_sections` (writing
  group filters through set_slot would edit every other user of the shared group).
  Blueprints built in-game normally have ungrouped requester sections, so this path is
  rare; flagged for review.
- U50 (M9a): `multiplier` from a tag is floored and clamped to >= 1 with no upper cap
  (the GUI caps 1–50, the API says only "float", range undocumented); out-of-range
  writes are pcall-guarded and simply leave the section at 1.
- U45 (M8 attempt 2): `gui.on_elem_changed` treats any elem_value that fails
  `normalize_signal` the same way as the drone item (R107's path): the pick is refused,
  restored through `set_picker`, nothing changes. With a 2.1.25 signal picker only the
  drone item can realistically fail validation (the picker offers existing prototypes, and
  its quality form is exactly what R102 normalises), so distinguishing "rejected by policy"
  from "impossible value" (e.g. logging the latter) seemed like dead weight. One branch if a
  reviewer wants it.
- U46 (M8 attempt 2): `data.signal_error_logged` is a new pad-record field I invented for
  R106's optional `pcall` clause ("logged once rather than erroring every pass"). SPEC's
  Storage block is explicitly a suggestion and the field is additive and self-clearing on
  the next successful write; remove it (log every failed pass instead) if that reads as
  scope creep.


## Resolved
- U42 (M8): answered by Claude in the after-M8 review — accepted (`~= false` matches the
  panel; every pad record sets the flag). No change.
- U43 (M8): answered by Claude — keep the `is_shippable` guard ("It does nothing for item
  filters... It's in scope: M8 is what puts signals on the pad's wire"). No change; and
  R107's drone-item rejection now closes the real request-poisoning route.
- U44 (M8): answered by Claude — accepted; a non-table `signals` is ignored, R106 handles
  bad entries *inside* the table (implemented this round).

