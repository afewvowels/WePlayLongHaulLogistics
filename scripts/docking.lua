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
-- capacity 2). tier_for caches the result in storage.force_tier[force.index]; every
-- read goes through tier_for, and research-family events plus on_forces_merged drop
-- the entry, so the next read recomputes it (R14: no per-pass recompute — that would
-- make the cache meaningless and hide whether the event path works).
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

-- M7a (SPEC): opening a pad's panel docks the chest's waiting drones the same tick,
-- instead of waiting for the next 30-tick bookkeeping pass. Same rule, run right now.
function docking.dock_now(data)
  if data.entity and data.entity.valid then dock_drones(data, data.entity.force) end
end

-- Stripping drone requests --------------------------------------------------------------

-- true if any drone request was taken away (drives the flying text).
-- Only manual, ACTIVE sections are scanned (R13): an inactive section requests nothing,
-- and re-checking it every pass would repeat the text forever. If the player switches a
-- deactivated section back on, it is deactivated again with the text — right feedback.
-- Ungrouped sections: their drone slots are the section's own, so clear_slot in place.
-- Named-group sections: their filters live in the force-wide shared logistic group, so
-- clear_slot would delete the drone request from every other entity AND character using
-- that group. Instead deactivate this pad's section (section.active is [RW] on manual
-- sections): per-section, the shared group stays intact.
-- (The circuit-controlled section from "set requests" is not manual and is left to M8.)
local function strip_drone_requests(entity)
  local point = entity.get_requester_point()
  if not point then return false end
  local stripped = false
  for _, section in pairs(point.sections) do
    if section.is_manual and section.active then
      local to_clear = {}
      for index, filter in pairs(section.filters) do
        if filter.value and filter.value.name == C.DRONE then
          to_clear[#to_clear + 1] = index
        end
      end
      if #to_clear > 0 then
        if section.group == "" then
          for _, index in ipairs(to_clear) do section.clear_slot(index) end
        else
          section.active = false
        end
        stripped = true
      end
    end
  end
  return stripped
end

-- game.merge_forces frees the source force's index and a later-created force can reuse
-- it, so drop the destroyed force's cache entry (R15). Registered in control.lua only.
function docking.on_forces_merged(event)
  storage.force_tier[event.source_index] = nil
end

-- Periodic pass (control.lua: every C.BOOKKEEPING_INTERVAL ticks) ----------------------

function docking.update()
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid then
      -- No tier-cache touch here (R14): dock_drones and remote pad() both read through
      -- docking.tier_for, which computes on cache miss; research events drop the entry.
      local force = data.entity.force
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
