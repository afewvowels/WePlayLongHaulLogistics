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

_Reviews of finished milestones are in `_dev/archive/REVIEW-history.md`._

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
