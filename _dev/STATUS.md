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
