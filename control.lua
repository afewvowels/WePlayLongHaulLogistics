-- WePlay: Long Haul Logistics Drones (v2) — runtime entry point.
-- SPEC rule 7: this is the only file that registers events. Later milestones require their
-- modules here and route one handler per event into them.

local C = require("scripts.constants")
local pads = require("scripts.pads")
local docking = require("scripts.docking")
local flights = require("scripts.flights")
local dispatcher = require("scripts.dispatcher")
local rebalancing = require("scripts.rebalancing")
local gui = require("scripts.gui")
local circuits = require("scripts.circuits")
local blueprints = require("scripts.blueprints")
local mod_remote = require("scripts.remote")
local migrate = require("scripts.migrate")
local Flight = require("__WePlayFlightLib__/flight") -- for the debug command only

-- Create the storage tables from SPEC "Storage" if they are missing. Idempotent so
-- on_configuration_changed (save games loading after a mod change) never wipes state.
local function ensure_storage()
  storage.pads = storage.pads or {}
  storage.by_unit = storage.by_unit or {}
  storage.flights = storage.flights or {}
  storage.launching = storage.launching or {}
  storage.open = storage.open or {}
  storage.next_id = storage.next_id or 1
  storage.next_flight_id = storage.next_flight_id or 1
  storage.force_tier = storage.force_tier or {}
  -- M5b (R52): dispatcher pass counter, bumped once per dispatch pass (v1's
  -- storage.dispatch_round). The across-pass pad/request rotation is derived from
  -- it; the old storage.dispatch_rot cursors are gone (D5, no migration).
  storage.dispatch_round = storage.dispatch_round or 0
end

script.on_init(ensure_storage)

-- R16: a mod change can alter what a force has researched without raising any research
-- event (migration, renamed tech), so on_configuration_changed drops the pure tier
-- cache; the next read through docking.tier_for recomputes it.
-- M9b (issue #19): the same pass runs pads.on_configuration_changed — forget pads
-- whose entity is gone, register pad entities with no data (defaults), and re-create
-- missing hidden helpers (SPEC bullet 3; review + desktop check, D4).
script.on_configuration_changed(function(event)
  ensure_storage()
  storage.force_tier = {}
  -- Issue #20: a save from 1.x lands its flights, refunds its runway queues and fills
  -- in the pad fields v2 needs, before the sweep below re-checks every pad.
  local change = event.mod_changes and event.mod_changes[script.mod_name]
  if change and migrate.is_1x(change.old_version) then migrate.from_1x() end
  pads.on_configuration_changed()
end)

-- Launches and flights (M4): one launch pass per tick (each pad launches at most once
-- per 60 ticks), Flight.step for every drone in the air, and the flying sound loop.
script.on_event(defines.events.on_tick, flights.on_tick)

-- M9b (issue #19): toggling wp-long-haul-show-map-drones shows or hides the map dot of
-- every drone already in the air right away (new flights pick the setting up at launch
-- through flight_options). First (and only) registration for this event id (rule 7);
-- the other map settings need no handler — every pass reads them through read_cfg.
script.on_event(defines.events.on_runtime_mod_setting_changed, flights.on_setting_changed)

-- Building and removing pads (M2) ---------------------------------------------------
-- All five build events swap the placer for a pad / register directly built pads.
-- M9a (issue #18): the same handler then dresses the fresh pad in the build event's
-- blueprint tags (fill, priority, statistics, request sections). Tags are nil for
-- plain and script-raised builds, which keep the register_pad defaults. Still one
-- registration per event id (rule 7).
local function route_built(event)
  local data = pads.on_built(event)
  if data then blueprints.on_pad_built(data, event.tags) end
end
for _, event in ipairs({
  defines.events.on_built_entity,
  defines.events.on_robot_built_entity,
  defines.events.on_space_platform_built_entity,
  defines.events.script_raised_built,
  defines.events.script_raised_revive,
}) do
  script.on_event(event, route_built, pads.BUILD_FILTER)
end

-- M9a (issue #18): saving turns the pads in a blueprint into tagged placers, and
-- copy-paste between two pads carries fill, priority and the statistics settings.
-- First (and only) registrations for these two event ids (rule 7).
script.on_event(defines.events.on_player_setup_blueprint, blueprints.on_setup_blueprint)
script.on_event(defines.events.on_entity_settings_pasted, function(event)
  local data, groups = blueprints.on_settings_pasted(event)
  if data then gui.sync_pad(data, groups) end
end)

-- Mined pads hand their docked drones and runway cargo to the mining buffer (M3 fills
-- this in); a pad that dies spills them; on_object_destroyed drops the storage entry
-- and the hidden helpers whenever a pad leaves the map by any route.
for _, event in ipairs({
  defines.events.on_player_mined_entity,
  defines.events.on_robot_mined_entity,
  defines.events.on_space_platform_mined_entity,
}) do
  script.on_event(event, pads.on_mined, pads.PAD_FILTER)
end

script.on_event(defines.events.on_entity_died, pads.on_died, pads.PAD_FILTER)
script.on_event(defines.events.on_object_destroyed, pads.on_object_destroyed)

-- Rotate a placed pad under the cursor with R / Shift+R (custom inputs, M1).
-- D6/R38: rotating does NOT re-plan drones already inbound — they keep the approach
-- they launched with (v1 behaviour). Arrival is looked up by pad id, so they still
-- land at the rotated pad, along their old approach.
script.on_event("wp-long-haul-rotate", function(event)
  pads.on_rotate(event, false)
end)
script.on_event("wp-long-haul-reverse-rotate", function(event)
  pads.on_rotate(event, true)
end)

-- Drone slots, tiers and request stripping (M3) + launch power-spike drop-off (M4)
-- + the pad panel refresh (M7a) + the circuit statistics (M8). Every 30 ticks: dock
-- inventory drones into the pad's slots up to the force's research tier capacity, strip
-- drone filters from manual logistic sections, bring a finished launch's power usage back
-- to 500 kW, publish each pad's drone statistics on its hidden combinator, and refresh
-- every open panel. One registration per event id (rule 7): this handler calls all four
-- modules. circuits runs after docking.update so drones that just docked are on the wire
-- in the same pass, and before gui.update so a live panel and the wire agree.
script.on_nth_tick(C.BOOKKEEPING_INTERVAL, function(event)
  docking.update(event)
  flights.on_bookkeeping(event)
  circuits.update()
  gui.update() -- M7a: refresh every open pad panel on the same 30-tick pass
end)

-- M5c (issue #15): the dispatch pass runs by itself every DISPATCH_INTERVAL ticks.
-- Same function as the remote dispatch(), so the automatic passes advance the same
-- storage.dispatch_round the pad/request rotation is derived from (R52). One
-- registration for this interval (rule 7).
script.on_nth_tick(C.DISPATCH_INTERVAL, dispatcher.dispatch)

-- M6 (issue #7): the rebalancing pass runs by itself every REBALANCE_INTERVAL ticks
-- (300, a different interval from the 30/60 ones above, so nothing is overwritten —
-- rule 7). Same function as the remote rebalance(), which runs one pass right now.
script.on_nth_tick(C.REBALANCE_INTERVAL, rebalancing.rebalance)

-- The pad panel (M7a, issue #16): opening a registered pad docks its chest drones and
-- builds the relative frame; closing destroys it. First (and only) registrations for
-- these two GUI events (rule 7). M7b's click/text/switch handlers will join here.
script.on_event(defines.events.on_gui_opened, gui.on_opened)
script.on_event(defines.events.on_gui_closed, gui.on_closed)

-- The pad panel's controls (M7b, issue #17): typing a priority, flipping the fill
-- switch, ticking read-stats, picking a statistic signal, clicking a drone slot.
-- First (and only) registration for each of these event ids (rule 7); every handler
-- ignores events from elements that are not one of the panel's own controls.
script.on_event(defines.events.on_gui_text_changed, gui.on_text_changed)
script.on_event(defines.events.on_gui_switch_state_changed, gui.on_switch_state_changed)
script.on_event(defines.events.on_gui_checked_state_changed, gui.on_checked_state_changed)
script.on_event(defines.events.on_gui_elem_changed, gui.on_elem_changed)
script.on_event(defines.events.on_gui_click, gui.on_click)

-- Any research event resets the per-force tier cache (SPEC M3).
script.on_event({
  defines.events.on_research_finished,
  defines.events.on_research_reversed,
  defines.events.on_force_reset,
  defines.events.on_technology_effects_reset,
}, docking.on_research_event)

-- A merged force's freed index can be reused by a later force: drop its cache entry (R15).
script.on_event(defines.events.on_forces_merged, docking.on_forces_merged)

-- The `wp-long-haul` remote interface (D1). Registered at script-load time so it also
-- exists after save loads, not only right after on_init.
mod_remote.register()

-- Testing aid: /wp-long-haul-flight-debug toggles the Flight Library's per-tick position
-- log (factorio-current.log). Off on every load; nothing is saved.
commands.add_command("wp-long-haul-flight-debug",
  "Toggle logging every drone's position each tick to factorio-current.log (for testing).",
  function(command)
    Flight.debug = not Flight.debug
    local player = command.player_index and game.get_player(command.player_index)
    local text = "Long Haul flight debug log " .. (Flight.debug and "on" or "off")
    if player then player.print(text) else game.print(text) end
  end)
