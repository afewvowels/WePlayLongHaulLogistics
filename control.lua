-- WePlay: Long Haul Logistics Drones (v2) — runtime entry point.
-- SPEC rule 7: this is the only file that registers events. Later milestones require their
-- modules here and route one handler per event into them.

local pads = require("scripts.pads")
local mod_remote = require("scripts.remote")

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
end

script.on_init(ensure_storage)

script.on_configuration_changed(ensure_storage)

-- Building and removing pads (M2) ---------------------------------------------------
-- All five build events swap the placer for a pad / register directly built pads.
for _, event in ipairs({
  defines.events.on_built_entity,
  defines.events.on_robot_built_entity,
  defines.events.on_space_platform_built_entity,
  defines.events.script_raised_built,
  defines.events.script_raised_revive,
}) do
  script.on_event(event, pads.on_built, pads.BUILD_FILTER)
end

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
script.on_event("wp-long-haul-rotate", function(event) pads.on_rotate(event, false) end)
script.on_event("wp-long-haul-reverse-rotate", function(event) pads.on_rotate(event, true) end)

-- The `wp-long-haul` remote interface (D1). Registered at script-load time so it also
-- exists after save loads, not only right after on_init.
mod_remote.register()
