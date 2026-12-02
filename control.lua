-- WePlay: Long Haul Logistics Drones (v2) — runtime entry point.
-- SPEC rule 7: this is the only file that registers events. Later milestones require their
-- modules here and route one handler per event into them.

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
