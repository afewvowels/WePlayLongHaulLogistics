-- WePlay: Long Haul Logistics Drones (v2) — M6 (issue #7).
-- Deliveries leave drones at the pads that receive them. This pass sends spare drones
-- back home: a HUB (a pad that supplied a delivery within the last HUB_MEMORY ticks —
-- M5a stamps last_supply_tick when a drone ships out) keeps all of its drones; every
-- other pad keeps RESERVE_DRONES docked and sends the surplus, empty, to hubs on the
-- SAME surface: nearest hub first, as many as fit its room (capacity − docked −
-- inbound), then the next nearest, until all are placed or no hub has room. Each sent
-- drone is one empty "rebalance" job on the pad's runway (flights.queue_empty),
-- counted inbound at the hub from the queueing tick; empty drones launch without
-- power (M4), so they leave even unpowered pads.
-- Runs by itself every REBALANCE_INTERVAL ticks (control.lua registers it) and right
-- now through the remote rebalance() — the same function for both (SPEC M6).
-- SPEC rule 7: this module never registers events; all state lives in storage.
-- Ported from v1's rebalance_all. Two deliberate hardenings, no behaviour change for
-- one-sender cases:
--   * senders iterate in pad-id order instead of pairs() order — with several surplus
--     pads competing for the same hub room, the pairing must come out identical on
--     every host of a multiplayer game (v1's pairs() loop was not deterministic);
--   * the hub sort tie-breaks on id so a distance tie never depends on table order.

local C = require("scripts.constants")
local docking = require("scripts.docking")
local flights = require("scripts.flights")

local rebalancing = {}

local function distance_sq(a, b)
  local dx, dy = a.x - b.x, a.y - b.y
  return dx * dx + dy * dy
end

-- v1's is_hub: only a pad that has supplied at least once can be a hub, and only
-- while the window is open. R40: register_pad leaves last_supply_tick nil exactly so
-- a never-supplied pad is not a hub (0 would make every pad a hub for 5 game minutes).
local function is_hub(data)
  local at = data.last_supply_tick
  return at ~= nil and game.tick - at < C.HUB_MEMORY
end
-- M7a: the panel's role_label uses this same hub predicate.
rebalancing.is_hub = is_hub

-- Free drone slots at a hub right now — flights.lua's bounce rule: capacity minus
-- docked minus drones already counted inbound (queued OR airborne, R24).
local function free_room(data)
  return docking.capacity_for(data.entity.force) - data.drones - data.inbound_drones
end

-- One rebalance pass over every surface (remote rebalance(); the 300-tick handler).
-- Iteration is over storage only and only queueing happens, so no entity or table is
-- mutated underneath the loops (queue_empty touches pad records, never the map).
function rebalancing.rebalance()
  -- Hubs per surface first (drones only move within a surface, like R21 flights).
  -- Hubs never send (they are skipped as senders below), so one snapshot is enough.
  local hubs_by_surface = {}
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid and is_hub(data) then
      local index = data.entity.surface.index
      local list = hubs_by_surface[index]
      if not list then
        list = {}
        hubs_by_surface[index] = list
      end
      list[#list + 1] = data
    end
  end

  -- Surplus pads, id-sorted (see header).
  local senders = {}
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid and not is_hub(data)
      and (data.drones or 0) > C.RESERVE_DRONES then
      senders[#senders + 1] = data
    end
  end
  table.sort(senders, function(a, b) return a.id < b.id end)

  for _, data in ipairs(senders) do
    local hubs = hubs_by_surface[data.entity.surface.index]
    if hubs then
      local here = data.entity.position
      local excess = data.drones - C.RESERVE_DRONES
      -- Nearest hub first, filled to its room, then the next nearest. queue_empty
      -- raises each hub's inbound count as it goes, so the room a later hub is
      -- measured against is already live, both for this sender and for the next.
      table.sort(hubs, function(a, b)
        local da, db = distance_sq(a.entity.position, here), distance_sq(b.entity.position, here)
        if da ~= db then return da < db end
        return a.id < b.id
      end)
      for _, hub in ipairs(hubs) do
        if excess <= 0 then break end
        local moved = math.min(excess, free_room(hub)) -- <= 0 when the hub is full
        for _ = 1, moved do
          flights.queue_empty(data, hub, "rebalance")
        end
        if moved > 0 then excess = excess - moved end
      end
    end
  end
end

return rebalancing
