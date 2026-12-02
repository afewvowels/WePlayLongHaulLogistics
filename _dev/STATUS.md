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
| M8 | #9 | not started | |
| M9 | #10 | not started | |

## Changes per milestone
(Newest first: what you changed and why. Add, don't overwrite.)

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

### M7a (2026-12-02, attempt 2 — review fixes)
Fixed the open M7a review items (R75 blocking; R81 nit; R80 verified). No other
files touched; no data/settings/locale/storage-shape changes.

- R75 — stale `storage.open` entries: `on_gui_closed` is not raised when the engine
  closes a GUI on death, disconnect or a controller switch, so the old `refresh`
  (which only checked frame + pad validity) could keep a panel and its entry alive
  for a player who no longer had the pad open — and a bare `container_gui` anchor
  would then show it beside every later chest GUI, while a rotation could force the
  pad open on that player.
  - `scripts/gui.lua` `refresh`: one `destroy(player)` guard now covers four stale
    states — frame absent, entry absent (frame/entry must live and die together),
    pad gone/invalid (the attempt-1 hardening), and `player.opened ~= data.entity`
    (Claude's prescribed check; verified live by the 30-tick refresh passes in rows
    3–4 and 6: entity userdata compares equal across handles in 2.1.25).
  - `scripts/gui.lua` `update`: entries whose `game.get_player` is nil (deleted
    players) are pruned instead of skipped forever.
  - `scripts/pads.lua` `rotate_pad`: a stale entry is recorded as a viewer only if
    `viewer.opened == old`, so a rotation that beats the next refresh pass can't
    reopen a pad for a player who lost the GUI silently.
- R81 — `scripts/gui.lua` `build`: the frame's anchor now carries
  `names = C.PAD_NAMES` (the four `wp-long-haul-pad-*` prototypes, already collected
  once in constants.lua), so the relative frame can only ever appear next to a
  launch pad's GUI, never a wooden chest's.
- R80 — verified only: Claude replaced the `role-tooltip` placeholder with final
  text in the same review round; `locale/en/locale.cfg:66` now says hubs keep
  *idle* drones during rebalancing for five minutes after their latest supply.
- R76–R79 (test, for Claude): marked `— REPLY: test-file item` — tests/ is
  read-only for the implementer (WORKFLOW); left for the test owner like R69–R73.
- Evidence: `ftest --milestone M7a` run 1 (attempt 2): `RESULT: M7a PASSED`
  (pass=244 fail=0 pending=0) — all 20 `[M7a]` checks green, M0–M6 unchanged, no
  script errors or tracebacks in factorio-current.log.

### M7a (2026-12-02, attempt 1)
Pad panel display half (issue #16, part of #8). No open implementer items in
REVIEW.md (R69–R73/R74 are M6/test-owner items; the "Test ideas — M7a" section is
for the test owner). Files touched: `scripts/gui.lua` (new), `scripts/docking.lua`
(`dock_now`), `scripts/flights.lua` (expose `is_powered`), `scripts/rebalancing.lua`
(expose `is_hub`), `scripts/constants.lua` (`C.MAX_SLOTS = 4`), `control.lua`
(require + two GUI event registrations + `gui.update()` inside the existing 30-tick
handler), `locale/en/locale.cfg` (13 new placeholder keys under `[wp-long-haul]`).

- `scripts/gui.lua` (new) — v1's `build_gui`/`refresh_gui`/`destroy_gui` display parts
  (reference control.lua 1287-1352 + 1408-1420), without M7b's controls:
  - `on_opened`: registered pad only — docks chest drones the same tick
    (`docking.dock_now`, SPEC "done right away"), builds the vertical frame
    `wp_long_haul_panel` in `player.gui.relative` anchored
    `{gui = logistic_container_gui or container_gui, position = right}`, records
    `storage.open[player_index]`. Other entities build nothing.
  - `on_closed` destroys the frame; `refresh` (via the shared 30-tick pass, rule 7:
    no second registration for interval 30) rewrites all five captions live from
    storage: drones-count (docked/capacity), traffic (queue count/inbound), power-ok/low
    (`flights.is_powered`, the launch gate's own predicate), network-in/out + tooltips
    (`entity.logistic_network`), role-hub / role-outpost with `RESERVE_DRONES`
    (`rebalancing.is_hub`). Slot buttons `wp_drone_slot_1..4` (style `slot_button`,
    tags `{wp_drone_slot=i}`): visible count from tier (`C.TIERS[tier].slots`), 10 per
    filled slot, empty slot `sprite=""`, `number=nil` (v1's exact choice; the test and
    REVIEW's test-idea allow either).
  - One hardening over v1: `refresh` destroys a panel whose pad left the map without
    raising a close event (v1 left the frame orphaned and stale forever).
- `scripts/docking.lua` — `docking.dock_now(data)` wraps the existing local
  `dock_drones`; no behaviour change on the 30-tick path.
- `scripts/flights.lua`, `scripts/rebalancing.lua` — exposed the existing local
  `is_powered`/`is_hub` on the module tables so the panel reads the same predicates
  the launch gate and the rebalancer use (no logic moved or changed).
- `scripts/constants.lua` — `C.MAX_SLOTS = C.TIERS[2].slots` (4): panel always builds
  four buttons, the tier hides the locked ones.
- Rule 7: `on_gui_opened`/`on_gui_closed` are new event ids with one registration
  each; the 30-tick interval keeps its single registration (the anonymous handler
  now also calls `gui.update()`).
- `defines.relative_gui_type.logistic_container_gui` does NOT exist in 2.1.25 (checked
  the runtime-api defines dump: `container_gui` is what the expression resolves to).
  The v1/SPEC `... or ...` expression is kept verbatim so 1.1-style code and future
  versions both anchor correctly.
- Evidence: `ftest --milestone M7a` run 1: `RESULT: M7a PASSED` (pass=244 fail=0
  pending=0) — all 20 `[M7a]` checks green first run (frame+anchor, 5 labels + 4
  styled tagged buttons + tier visibility, 13-drone same-tick docking + slot fill
  10/3, traffic {1,0} + 12-of-20 + power-low + role-outpost, 30-tick refresh to
  17/20 + 7 + power-ok + traffic cleared, tier-1 research → slot 3 visible + capacity
  30, close destroys the frame, in-flight inbound count {0,1} at P6, hub role +
  network-out (with tooltip) at P3, network-in (with tooltip) at P4, chest → no
  panel, sequence finished). M0–M6 all still pass (244 = 224 + 20). No script
  errors or tracebacks in factorio-current.log.
- Deliberately NOT done (later milestones): the controls row (priority textfield, fill
  switch, read-stats checkbox, stats table, slot click-to-take) = M7b; the
  statistics signals themselves = M8; blueprint/setting-change GUI side effects = M9.

## UNSURE
- U40 (M7b attempt 3): R97's reject branch in `on_elem_changed` no longer calls
  `sync_controls` (nothing in the pad record changed, and the other frames were pushed when
  `read_stats` was switched, so a re-push is a no-op in every case I could construct). If the
  reviewer wants the defensive re-push anyway it is one line: `sync_controls(data,
  event.player_index, "stats")` before the `return`. No headless test can observe it.
- U41 (M7b attempt 3): R93 asked for the slot *display* to refresh for all live viewers after
  a withdrawal. I used `gui.refresh` per viewer, which also rewrites the five labels — the
  `drones-count` label is stale for them too, so this is a deliberate over-satisfy, not extra
  scope. Flagged in case the reviewer wants only the slot buttons touched.
## Resolved
- U39 (M7b): answered by Claude after M7b — accepted. If another mod's GUI replaces the chest
  as `player.opened`, our panel isn't visible either (it's anchored to the pad's container GUI),
  so ignoring input then is correct. No change.
- U37 (M7b): answered by Claude after M7b — SPEC's wording wins; taking exactly the
  clicked slot's count (0 for an empty slot) and deducting `inserted` is correct. No
  change; `gui.on_click` keeps the attempt-1 behaviour.
- U38 (M7b): answered by Claude after M7b — Claude rewrote `drone-slot-tooltip` and the
  other M7b strings himself; nothing owed.
