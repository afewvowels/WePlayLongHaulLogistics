-- WePlay: Long Haul Logistics Drones (v2) — M3 (issue #4).
-- Drone slots and research tiers: drones put into a pad's inventory dock into its
-- drone slots up to the force's capacity, capacity/payload come from the researched
-- cargo-capacity tier (cached per force, reset on research events), and drone
-- requests in manual logistic sections are stripped (bots must never deliver drones).
-- SPEC rule 7: this module never registers events; control.lua routes them here.
-- All state lives in storage (storage.force_tier; pads' data.drones).

local C = require("scripts.constants")

local docking = {}

-- Research tiers ----------------------------------------------------------------------

-- Tier of a force: 0 (Long Haul Logistics only), 1 (Cargo capacity 1), 2 (Cargo
-- capacity 2). Cached in storage.force_tier[force.index]; research events drop the
-- cache entry, and the periodic pass recomputes anyway (two direct lookups, so the
-- tier is never stale for more than one bookkeeping pass even if an event is missed).
local function compute_tier(force)
  local techs = force.technologies
  local tier = 0
  if techs[C.TECH_CAPACITY[1]] and techs[C.TECH_CAPACITY[1]].researched then tier = 1 end
  if tier >= 1 and techs[C.TECH_CAPACITY[2]] and techs[C.TECH_CAPACITY[2]].researched then tier = 2 end
  return tier
end

function docking.tier_for(force)
  local tier = storage.force_tier[force.index]
  if tier == nil then
    tier = compute_tier(force)
    storage.force_tier[force.index] = tier
  end
  return tier
end

function docking.capacity_for(force)
  return C.TIERS[docking.tier_for(force)].slots * C.DRONE_STACK
end

function docking.payload_for(force)
  return C.TIERS[docking.tier_for(force)].payload
end

-- control.lua routes on_research_finished / on_research_reversed / on_force_reset /
-- on_technology_effects_reset here. The research events carry only `research`
-- (a LuaTechnology), the reset events carry `force`; anything else drops the whole cache.
function docking.on_research_event(event)
  local force = event.force or (event.research and event.research.force)
  if force then
    storage.force_tier[force.index] = nil
  else
    storage.force_tier = {}
  end
end

-- Docking -----------------------------------------------------------------------------

-- Drones in the pad's inventory fill its free slots; extras stay in the inventory.
-- Docked drones are a plain count in data.drones (they are not entities), so mining
-- or destroying the pad must hand them back (pads.pad_contents does, from M3 on).
local function dock_drones(data, force)
  local room = docking.capacity_for(force) - data.drones
  if room <= 0 then return end
  local inv = data.entity.get_inventory(defines.inventory.chest)
  if not inv or inv.get_item_count(C.DRONE) == 0 then return end
  -- remove() reports what it actually took (quality filters included), so the docked
  -- count can never drift from the inventory removal.
  data.drones = data.drones + inv.remove({ name = C.DRONE, count = room })
end

-- Stripping drone requests --------------------------------------------------------------

-- true if any manual section requested drones. Named-group sections are scanned too:
-- their filters are the section's own view, and clear_slot on them clears the slot.
-- (The circuit-controlled section from "set requests" is not manual and is left to M8.)
local function strip_drone_requests(entity)
  local point = entity.get_requester_point()
  if not point then return false end
  local stripped = false
  for _, section in pairs(point.sections) do
    if section.is_manual then
      local to_clear = {}
      for index, filter in pairs(section.filters) do
        if filter.value and filter.value.name == C.DRONE then
          to_clear[#to_clear + 1] = index
        end
      end
      if #to_clear > 0 then
        for _, index in ipairs(to_clear) do section.clear_slot(index) end
        stripped = true
      end
    end
  end
  return stripped
end

-- Periodic pass (control.lua: every C.BOOKKEEPING_INTERVAL ticks) ----------------------

function docking.update()
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid then
      -- Refresh the tier cache first so remote pad() reads stay honest this tick.
      local force = data.entity.force
      storage.force_tier[force.index] = compute_tier(force)
      dock_drones(data, force)
      if strip_drone_requests(data.entity) then
        rendering.draw_text({
          text = { "wp-long-haul.drones-not-requestable" },
          surface = data.entity.surface,
          target = { data.entity.position.x, data.entity.position.y - 3 },
          color = C.COLOR.refused, scale = 1.1, alignment = "center",
          time_to_live = 180, forces = { force },
        })
      end
    end
  end
end

return docking
