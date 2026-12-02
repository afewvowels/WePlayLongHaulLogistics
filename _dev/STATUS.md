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
| M8 | #9 | done (attempt 1, run 1 passed; run 2 after the U43 guard) | `RESULT: M8 PASSED` (pass=276 fail=0 pending=0) |
| M9 | #10 | not started | |

## Changes per milestone
(Newest first: what you changed and why. Add, don't overwrite.)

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

### M7b (2026-12-02, attempt 3 — review fixes)
Fixed the open items from the M7b round-2 reviews (R92 blocking; nits R93 and R97,
both agreed by Claude). Only `scripts/gui.lua` changed — no storage-shape, registration,
locale, test or other-file changes; M7a code and `build`/`refresh` untouched.

- R92 — `sync_controls(data, except_index, what)` now takes a setting group and each
  handler pushes ONLY its own, so another viewer's in-progress priority text is never
  rewritten:
  - `"priority"` → only `wp_priority.text` (from `on_text_changed`).
  - `"fill"` → only `wp_fill_switch.switch_state` (from `on_switch_state_changed`).
  - `"stats"` → `wp_read_stats.state` plus every tagged picker's `enabled`/`elem_value`
    (from `on_checked_state_changed` and `on_elem_changed`). An unknown group syncs
    nothing (no default-to-stats fallback, so a typo can't over-sync).
  - `on_text_changed` also returns early when `tonumber(text)` is nil (cleared field) and
    syncs only when the stored priority actually moved, per Claude's note. No "commit"
    tracking / deferral (Claude: the last writer wins, that's fine).
  - Consequence the reviewer asked for: A clears the field and B flips the switch → A's
    field stays empty (B's handler only pushes `"fill"`); A types 7 → only then does B's
    field get "7".
- R93 — new local `refresh_viewers(data)` walks `storage.open` and calls `gui.refresh`
  for every live viewer of that pad id (the clicker included, so `on_click` no longer
  refreshes only the clicker). Going through `gui.refresh` keeps the R75 stale-frame
  guards, and it refreshes the labels too, which is exactly what a shared-state change
  needs. Clearing keys inside the `pairs` loop (destroy) is legal Lua (R75 precedent).
- R97 — `on_elem_changed`'s `data.read_stats == false` branch now calls
  `set_picker(event.element, data, stat)` instead of `event.element.enabled = false`, so
  the rejected pick is replaced by the stored signal in the same call (greyed out and
  truthful). That branch no longer calls `sync_controls` at all: nothing in the pad record
  changed, and the other frames were already pushed when read_stats was switched (and
  `build` greys pickers out from the start). See UNSURE U40.
- Markers re-added in REVIEW.md for the items Claude's round 2 already verified as done in
  attempt 2 (R85, R86, R87, R91 `— DONE (M7b)`; R88, R89 `— REPLY`): the orchestrator's
  restore of REVIEW.md had dropped them. Appends only — `git diff --numstat` shows
  32 insertions / 0 deletions, no review text changed.
- Evidence: `ftest --milestone M7b` run 1 (attempt 3): `RESULT: M7b PASSED`
  (pass=255 fail=0 pending=0) — all 11 `[M7b]` checks green, all 244 earlier checks
  unchanged, no script errors or tracebacks in factorio-current.log. The five input
  handlers are still desktop-only paths (D4), so the headless run cannot exercise R92/R93/
  R97; they are review-verified and pinned by R94/R96's checklist steps.
- Unchanged, on purpose: the R87 guards (`from_us`, `open_data`), the R86 `set_picker`
  quality path, the R91 clamp rewrite, and the 30-tick `refresh`, which still does NOT
  touch the controls (v1 parity; syncing there would fight the typing player).

### M7b (2026-12-02, attempt 2 — review fixes)
Fixed the open M7b review items (R85, R86, R87 blocking; R91 nit; R90 verified only;
R88/R89 are test-owner items marked REPLY). Only `scripts/gui.lua` changed — no
storage-shape, registration, locale or other-file changes; M7a code untouched.

- R87 — shared guard now fronts all five input handlers:
  - `from_us(event)`: `event.element.valid` and `event.element.get_mod() ==
    script.mod_name` (api.py confirms `get_mod()` in 2.1.25) before any name/tags
    read, so another WePlay-family mod's `wp_priority` / `wp_stat` /
    `wp_drone_slot` element can't write to our pads.
  - `open_data(event)` returns nil unless `data.entity` is valid AND
    `player.opened == data.entity` (Claude's exact prescription; same predicate
    `refresh` uses from R75) — a stale `storage.open` entry can no longer mutate a
    pad (e.g. slot click racing the pad's destruction event).
- R85 — `sync_controls(data, except_index)`: walks `storage.open`, and for every
  OTHER live viewer of the same pad id sets `wp_priority.text`,
  `wp_fill_switch.switch_state`, `wp_read_stats.state`, and each tagged picker's
  `enabled`/`elem_value` from `data`. Called at the end of all four setting
  handlers (text, switch, checkbox, elem); the editing player is skipped so their
  textfield isn't rewritten mid-typing. NOT put in the 30-tick refresh (Claude's
  ruling — it would fight the typing player). `on_elem_changed` additionally
  returns early when `data.read_stats == false` (greys that picker back out and
  syncs the other frames), so a stale-enabled picker in viewer B's frame can't
  change the pad's signal while statistics are off.
  Element lookup: named controls are not all direct children of the frame
  (`wp_priority` sits inside the priority row), so sync uses a small recursive
  `named(parent, name)` walker.
- R86 — full SignalID preserved on both paths: `on_elem_changed` stores
  `{type = value.type or "item", name = value.name, quality = value.quality}`
  (nil when cleared — cleared stays nil), and one `set_picker` helper (used by
  `build` AND `sync_controls`) assigns the same three fields back to
  `elem_value`. api.py SignalID confirms `quality` is optional, defaulting to
  normal; a picked rare-quality item signal now round-trips through storage
  instead of silently reopening as normal.
- R91 — `on_text_changed`: when the clamp changed the value
  (`data.priority ~= tonumber(text)`, e.g. type 300 → stored 255) the field is
  rewritten to `tostring(data.priority)`. A script write doesn't raise
  `on_gui_text_changed` (Claude verified), so it can't loop. Values that need no
  clamping leave the field alone ("050" stays as typed while storing 50).
- R90 — verified only: `spread-tooltip` / `fill-tooltip` in
  `locale/en/locale.cfg` already carry Claude's rewrites (supplying pad's point
  of view). No implementer work (reviewer-owned text, D3).
- R88/R89 (test, for Claude): marked `— REPLY: test-file item` — tests/ is
  read-only for the implementer; both are already covered by Claude's M7b
  desktop checklist (quality + two-viewer steps, 13-drone slot-2 step).
- Evidence: `ftest --milestone M7b` run 1 (attempt 2): `RESULT: M7b PASSED`
  (pass=255 fail=0 pending=0) — all 11 `[M7b]` checks green, all 244 earlier
  checks unchanged, no script errors or tracebacks in factorio-current.log.

### M7b (2026-12-02, attempt 1)
Panel controls (issue #17, part of #8). Files touched: `scripts/gui.lua`,
`control.lua` (five registrations), `locale/en/locale.cfg` (11 new placeholder
keys + the `drone-slot-tooltip` sentence Claude's M7a locale note asked for).
No storage-shape change: pads already carry `priority`, `fill`, `read_stats`,
`stat_signals` (M2/M5); `data.signal_cache` is only ever written here for M8.

- `scripts/gui.lua` `build` — below `drone_slots`, ported from v1 control.lua
  1353–1397, minus the `requests-hint` label (M8/M9 wording, not in SPEC M7b):
  - flow row: label + textfield `wp_priority` (`numeric`, `allow_decimal=false`,
    `allow_negative=false`, `text = tostring(priority or C.DEFAULT_PRIORITY)`,
    `style.width = 60`).
  - `line`, switch `wp_fill_switch` (`switch_state = fill and "right" or "left"`,
    spread/fill labels + tooltips), `line`.
  - checkbox `wp_read_stats` (`state = read_stats ~= false`, `default-bold`).
  - table `wp_stats` (`column_count = 2`, `horizontal_spacing = 12`): for each of
    `C.STATS` in order (ipairs, not v1's pairs) a label `stat-<stat>` (width 170)
    + choose-elem-button `elem_type = "signal"`, `tags = {wp_stat = <stat>}`,
    `enabled = read_stats`. v1 passed the value with the legacy `signal=` create
    key; here the button is created and `elem_value = {type, name}` is assigned
    (documented [RW] in 2.1.25), skipped when the stat has no signal.
- `scripts/gui.lua` — five input handlers + `open_data(event)` (v1's 1422–1473):
  text→priority clamped `C.MIN_PRIORITY..C.MAX_PRIORITY` with `math.floor`,
  switch→`data.fill`, checkbox→`data.read_stats` + enables/disables the pickers,
  elem→copies `{type, name}` into `data.stat_signals[stat]` (nil when cleared),
  click→takes the clicked slot's drones. Handlers guard on element name/tags and
  on `storage.open[player_index]`, so events from other GUIs are ignored.
  `data.signal_cache = nil` on stat changes (M8's write-only-on-change cache).
- Deviations from v1, deliberate:
  - Slot click takes *that slot's* count — `clamp(drones - (i-1)*10, 0, 10)`,
    i.e. exactly the number on the button (SPEC M7b: "that slot's drones (up to
    10)"); v1 took `min(total, 10)` whatever was clicked, so clicking an empty
    slot still pulled 10. See UNSURE U37.
  - The 30-tick `refresh` does NOT touch the controls (v1 parity: labels/slots
    only). The test plan only reads control values right after (re)build; a
    remote `set_priority` while a panel is open lands on the next reopen.
- Rule 7: `on_gui_text_changed`, `on_gui_switch_state_changed`,
  `on_gui_checked_state_changed`, `on_gui_elem_changed`, `on_gui_click` each get
  their first registration in control.lua; no module registers events.
- "Controls sit below `drone_slots`" (REVIEW.md test-idea) holds by child order.
- Verified `column_count` is a valid `table` create parameter and `vertical_align`,
  `font`, `horizontal_spacing`, `width` are valid runtime style props in 2.1.25
  (docs + api.py); M7a behaviour unchanged (anchor/R75/R81 code untouched).
- DESKTOP CHECKs for issue #12 (D4, not headless-testable): typing 300 lands 255
  (and the text self-corrects only on the next refresh-free rebuild — v1 same);
  the switch changes the mode (`pad().fill`); unticking read-stats disables the
  four pickers; picking/clearing a signal changes `stat_signals`; clicking a
  full slot gives 10 drones into the inventory (nothing when the inventory is
  full — `player.insert` returns 0 and the count is not deducted).
- Evidence: `ftest --milestone M7b` run 1: `RESULT: M7b PASSED`
  (pass=255 fail=0 pending=0) — all 11 `[M7b]` checks green first run
  (defaults 50/left/true, 2-column 8-child stats table, 4 tagged enabled pickers
  with the default virtual signals in order, set_priority(200)/set_fill(true)
  mirrored, close→change→reopen shows 7/left, numeric field flags), all 244
  earlier checks still green, no script errors in factorio-current.log.

## UNSURE
- U42 (M8): `gather` treats a pad as publishing when `data.read_stats ~= false`, the same
  predicate `gui.set_picker`/`gui.build` use for the checkbox and the pickers, while v1 used
  bare truthiness (`if data.read_stats then`). The two differ only for a pad record with no
  `read_stats` field at all, which `pads.register_pad` never produces (it sets `true`) and
  M9a's tags would set explicitly. Flagged for a reviewer who wants exact v1 wording; the
  change is one condition.
- U43 (M8): the `is_shippable` guard added to `scripts/dispatcher.lua` `requested_items`
  (an M5 file, so possibly out of milestone scope) is my reading of SPEC M8's "drone signals
  must never become requests": M8 is what puts the pad's statistics on the pad's own circuit
  network, and a pad in "Set requests" mode compiles its requests from that network. I could
  not prove from the 2.1.25 docs (or from a headless run) whether the engine actually puts
  virtual signals into `LuaLogisticPoint.filters` — v1 has no guard and shipped, so it may be
  unreachable. The guard is inert for item filters (`type` nil or "item" plus an existing item
  prototype), so it cannot change any M5 result: run 2 passes 276/0 with it. Delete it if the
  reviewer prefers strict v1 parity.
- U44 (M8): `set_stats` with a `signals` value that is not a table (a string, `false`) is
  ignored rather than an error or a clear — SPEC only defines the table form ("if `signals` is
  given, it replaces all four choices"). A pad whose four choices all end up nameless is
  silent, which is the documented meaning of a missing key.

## Resolved
- U41 (M7b attempt 3): answered by Codex in the M7b round-3 review — "The normal refresh also
  updates the docked count label and applies the existing stale-viewer guards." Kept as is;
  Claude approved the milestone (VERDICT: APPROVED).
- U40 (M7b attempt 3): answered by Codex in the M7b round-3 review — "Restoring the rejected
  picker locally is sufficient. The reject path changes no pad settings." No re-push added;
  Claude approved the milestone (VERDICT: APPROVED).
- U39 (M7b): answered by Claude after M7b — accepted. If another mod's GUI replaces the chest
  as `player.opened`, our panel isn't visible either (it's anchored to the pad's container GUI),
  so ignoring input then is correct. No change.
- U37 (M7b): answered by Claude after M7b — SPEC's wording wins; taking exactly the
  clicked slot's count (0 for an empty slot) and deducting `inserted` is correct. No
  change; `gui.on_click` keeps the attempt-1 behaviour.
- U38 (M7b): answered by Claude after M7b — Claude rewrote `drone-slot-tooltip` and the
  other M7b strings himself; nothing owed.

