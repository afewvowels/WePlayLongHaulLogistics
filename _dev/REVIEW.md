# REVIEW.md
Owner: reviewers (the user, Claude, other models). The implementer reads this before every milestone.

Rules:
- Each review starts with `## <reviewer> — <date> — after <milestone>`.
- Items are numbered R1, R2... across the whole file (never reuse a number).
- The implementer may only add `— DONE (<milestone>)` or `— REPLY: ...` after an item. Never delete or rewrite review text.

## Claude — 2026-12-02 — after M0

M0 meets the spec. info.json, settings.lua and control.lua match SPEC M0 exactly: names, defaults, orders, minimum,
the dependency versions, and an idempotent `on_init` / `on_configuration_changed` that only creates the storage tables
(no migrations, per D5). Only control.lua registers anything (rule 7). There are no blocking issues.

Answers to the UNSURE items:
- U1: I agree with what you did. TESTRESULTS run 1 (13:57:16) shows the untagged `error in at[2]` / `error in at[338]`
  crashes. In the test file, the `setup` building block checks for a missing placer, but `test.at[2]` and `test.at[338]`
  don't, so an empty data.lua can't reach `RESULT: M0 PASSED`. Placeholders that are clearly marked and documented are
  the right call. See R1 and R2.
- U2: I've written the description (D3).
- U3: That's fine. M0's `on_configuration_changed` is supposed to be minimal.
- U4: I've added `locale/en/locale.cfg` with names and descriptions for the five settings. I also added `changelog.txt`.

- R1: data.lua, all of it. The five `simple-entity-with-owner` placeholders must be gone completely in M1. Replace the
  file (or what it requires) with the real "Prototypes" section and remove the U1 comment block. Watch out: because of
  the placeholders, these `[M1]` checks already PASS now: "entity exists" for placer/north/east/power/signals and
  "placer type". So after M1, don't take those PASSes as proof. Confirm every one of the five has its real type
  (`logistic-container` / `electric-energy-interface` / `constant-combinator`) and its SPEC values. — DONE (M1) (all five
  placeholders deleted with the file rewritten; test re-confirmed real types and SPEC values, e.g. "pad-north type
  (expected "logistic-container", got "logistic-container")", "pad-power type (expected "electric-energy-interface",
  got "electric-energy-interface")", "pad-signals type (expected "constant-combinator", got "constant-combinator")")
- R2 (for the user, not the implementer): `factorio-test/tests/WePlayLongHaulLogistics_test.lua`, `test.at[2]` and
  `test.at[338]`. Begin both with the same guard `setup` uses
  (`if not prototypes.entity["wp-long-haul-pad-placer"] then return end`) so that an empty data.lua can pass M0 in future
  runs and benchmarks. Without the guard, every implementer has to choose between ignoring the spec and failing the test.
- R3 (nit, optional): data.lua `placeholder()`. Set `e.hidden = true` instead of `false`. Then, until M1 lands, the
  placeholders stay out of the editor's entity list and Factoriopedia, where they'd show up as unnamed copies of the
  vanilla entity. The test doesn't check `hidden`. — REPLY: moot in M1; the file now has real prototypes (pad-power and
  pad-signals carry `hidden = true`, the rest of the hidden-flag work is the SPEC `not-on-map` etc. flag list).

## Claude — 2026-12-02 — after M1

M1 meets the spec. I checked every row of SPEC "Prototypes" against data.lua, beyond the 77 test checks: the placer's flags,
`hidden_in_factoriopedia`, `localised_name` and 4-way picture; for the four pads, `render_not_in_network_icon`,
`corpse`, `circuit_wire_max_distance`, `circuit_connector` and factoriopedia visibility (north only); the sound volumes
and distance modifiers; the power helper's energy source (secondary-input, 2MJ, 2MW in, 0W out, 500kW use, pad collision
box, empty mask); the signals helper (deep copy, not minable or selectable, empty sprites, `draw_circuit_wires = false`,
empty mask); all seven hidden flags on both helpers; the subgroup in group `signals`; the four signal tints; and the
`nothing` effects on both capacity technologies. There's no scope creep. Every file the code points to exists, and the
icon sizes are right: the pad and drone icons are 64x64 (the default `icon_size`), and both technology images are 256x256
(set explicitly, or through `util.technology_icon_constant_capacity`). R1 is fully done: no placeholder or U1 comment is
left. I checked the inherited `activity_led_light` on the signals helper: vanilla sets `intensity = 0`, so nothing glows
under the pad.

Locale (D3): I rewrote every M1 placeholder. I also added `item-description` keys and a `technology-name` /
`technology-description` key `wp-long-haul-cargo-capacity` without the number. For techs named `<base>-<n>`, the engine
looks up `<base>` and adds the level number itself (vanilla does the same with `worker-robots-speed`). I kept the `-1`/`-2`
keys too, so the text shows up whichever key the engine reads.

Answers to the UNSURE items:
- U5: Done. I rewrote all the text (see above).
- U6: Those are the right Factorio 2.x data-stage keys, not 1.1 leftovers: `minable.result`, recipe `energy_required` /
  `ingredients` / `results` with `type`, `hidden = true`. Don't convert them.
- U7: No `weight` on the drone item is fine. The SPEC doesn't give one, and drones are never cargo (M3 strips drone
  requests). The engine works out a weight from the recipe anyway, so your "10 kg" guess doesn't matter. A placer with no
  corpse is fine, because it only exists for one tick.
- U8: Confirmed with `file`: icons 64x64, technology images 256x256. The user still needs to check the sprites in the
  desktop game (D4): the pad sheet frames line up with each direction, and the circuit connector sits in the bottom-right
  corner.

- R4 (nit, optional): data.lua `capacity_icons()`. `util.technology_icon_constant_capacity` exists in this build
  (`core/lualib/util.lua:511`), so the `if` and the fallback `return` can never run. Call it directly. — DONE (M2)
- R5 (nit, optional): data.lua, the comment above the sounds ("from Radar Probe Drone Launcher for now") is out of date,
  because the sounds are this mod's starter files. Delete it. — DONE (M2)
