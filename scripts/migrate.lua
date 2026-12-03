-- WePlay: Long Haul Logistics Drones (v2) — issue #20: bring 1.x saves over to v2.
-- control.lua calls migrate.from_1x() from on_configuration_changed, before the pad
-- sweep, when the save last ran a 1.x version of this mod.
--
-- v2 was built with 1.1 as the reference, so storage already has the same tables and
-- pad records have the same fields. What can't carry over safely:
--   * drones in the air: 1.x flight tables (and 1.0.x ones from before the Flight
--     Library) aren't re-planned; each one lands at once, cargo and all;
--   * runway queues: every queued job goes back to its pad, cargo into the chest;
--   * open pad panels: closed, v2 builds its own the next time a pad is opened.
-- Then every pad's inbound counts are rebuilt from zero (nothing is in flight now).
-- SPEC rule 7: this module never registers events.

local C = require("scripts.constants")
local docking = require("scripts.docking")

local migrate = {}

local DRONE = C.DRONE
local GUI = "wp_long_haul_panel"

local function chest(data)
  return data.entity.get_inventory(defines.inventory.chest)
end

-- Put a stack into a pad's chest; whatever doesn't fit goes on the ground next to it.
local function store(data, stack)
  local inserted = chest(data).insert(stack)
  if inserted < stack.count then
    data.entity.surface.spill_item_stack({
      position = data.entity.position, enable_looted = true,
      stack = { name = stack.name, quality = stack.quality, count = stack.count - inserted },
    })
  end
end

-- One drone docks at a pad if a slot is free, else it goes into the chest.
local function dock(data)
  if data.drones < docking.capacity_for(data.entity.force) then
    data.drones = data.drones + 1
  else
    store(data, { name = DRONE, count = 1 })
  end
end

local function alive(data)
  return data and data.entity and data.entity.valid
end

-- The pad a flight should hand its drone to: its destination, else the nearest pad on
-- the same surface, else nil (the caller drops everything where the drone is).
local function landing_pad(f)
  local dest = storage.pads[f.dest_id]
  if alive(dest) then return dest end
  if not (f.surface and f.surface.valid and f.pos) then return nil end
  local best, best_d
  for _, data in pairs(storage.pads) do
    if alive(data) and data.entity.surface == f.surface then
      local p = data.entity.position
      local dx, dy = p.x - f.pos.x, p.y - f.pos.y
      local d = dx * dx + dy * dy
      if not best_d or d < best_d then best, best_d = data, d end
    end
  end
  return best
end

-- Every render object a 1.x flight can hold (body, shadow, glow, map dot, cargo
-- icons, route lines from 1.0.0, and anything parked in f.held by culling), plus a
-- 0.2.x Flight Library projectile if there is one.
local function destroy_flight_objects(f)
  local function kill(v)
    if type(v) == "userdata" and v.valid and v.object_name == "LuaRenderObject" then v.destroy() end
  end
  for _, v in pairs(f) do kill(v) end
  for _, v in pairs(f.held or {}) do kill(v) end
  for _, e in pairs({ f.coast and f.coast.entity, f.drop }) do
    if e and e.valid then e.destroy() end
  end
end

-- Land every drone that was in the air when the save was made.
local function land_flights()
  for id, f in pairs(storage.flights) do
    local data = landing_pad(f)
    if data then
      if f.cargo and f.cargo.name and (f.cargo.count or 0) > 0 then store(data, f.cargo) end
      dock(data)
    elseif f.surface and f.surface.valid and f.pos then
      local pos = { x = f.pos.x, y = f.pos.y }
      if f.cargo and f.cargo.name and (f.cargo.count or 0) > 0 then
        f.surface.spill_item_stack({ position = pos, stack = f.cargo, enable_looted = true })
      end
      f.surface.spill_item_stack({ position = pos, stack = { name = DRONE, count = 1 }, enable_looted = true })
    end
    destroy_flight_objects(f)
    storage.flights[id] = nil
  end
end

-- Send every queued launch back: the drone to its own pad, the cargo into its chest.
local function refund_queues()
  for _, data in pairs(storage.pads) do
    if alive(data) then
      for _, job in pairs(data.queue or {}) do
        dock(data)
        if job.cargo and job.cargo.name and (job.cargo.count or 0) > 0 then store(data, job.cargo) end
      end
    end
    data.queue = {}
  end
  storage.launching = {}
end

-- Fill in what v2 reads and 1.x never wrote (or wrote differently).
local function fix_pad(data)
  data.drones = data.drones or 0
  data.fill = data.fill == true
  data.priority = data.priority or C.DEFAULT_PRIORITY
  if data.read_stats == nil then data.read_stats = true end
  local signals = data.stat_signals
  if type(signals) ~= "table" then signals = nil end
  data.stat_signals = {}
  for _, stat in pairs(C.STATS) do
    local s = signals and signals[stat]
    local default = C.DEFAULT_STAT_SIGNALS[stat]
    data.stat_signals[stat] = s and { type = s.type, name = s.name } or { type = default.type, name = default.name }
  end
  data.next_launch_tick = 0
  data.spike_until = nil
  data.signal_cache = nil -- v2 republishes the statistics on its next pass
  data.signal_error_logged = nil
  if alive(data) then
    data.direction = C.DIR_BY_PAD[data.entity.name]
    if data.power and data.power.valid then data.power.power_usage = C.POWER_IDLE end
  end
end

function migrate.from_1x()
  for _, data in pairs(storage.pads) do fix_pad(data) end
  land_flights()
  refund_queues()
  -- Nothing is in the air or queued any more: every reservation starts from zero.
  for _, data in pairs(storage.pads) do
    data.inbound = {}
    data.inbound_drones = 0
  end
  -- 1.x leftovers v2 doesn't use.
  storage.show_routes = nil
  storage.dispatch_rot = nil
  -- Close any 1.x pad panel; v2 builds its own when a pad is opened again.
  for _, player in pairs(game.players) do
    local frame = player.gui.relative[GUI]
    if frame and frame.valid then frame.destroy() end
  end
  storage.open = {}
  storage.force_tier = {}
end

-- true if `old_version` (from on_configuration_changed's mod_changes) is a 1.x or
-- older version ("1.1.0", "0.7.0"...). nil means the mod was just added: nothing to do.
function migrate.is_1x(old_version)
  local major = type(old_version) == "string" and tonumber(old_version:match("^(%d+)%."))
  return major ~= nil and major < 2
end

return migrate
