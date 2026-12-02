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
