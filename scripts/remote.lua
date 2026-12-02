-- WePlay: Long Haul Logistics Drones (v2) — the `wp-long-haul` remote interface (D1).
-- Tests call into it; it holds no state of its own and only adapts module functions.
-- Grows each milestone (SPEC "Remote interface wp-long-haul").

local C = require("scripts.constants")
local pads = require("scripts.pads")

local M = {}

-- SPEC M2: nil if not a registered pad, else the pad's state table.
-- capacity/payload come from docking.lua in M3; before that they read 0.
function M.pad_info(unit_number)
  local data = pads.data_for_unit(unit_number)
  if not data then return nil end
  return {
    id = data.id,
    direction = data.direction,
    drones = data.drones or 0,
    capacity = 0,
    payload = 0,
    queue = data.queue and #data.queue or 0,
    inbound_drones = data.inbound_drones or 0,
    priority = data.priority or C.DEFAULT_PRIORITY,
    fill = data.fill == true,
  }
end

-- Registered pads of a force. Takes the force name (or index) like remote callers do.
function M.pad_count(force_id)
  local force = game.forces[force_id]
  if not force then return 0 end
  return pads.count_for_force(force)
end

function M.register()
  remote.add_interface(C.REMOTE_NAME, {
    pad = M.pad_info,
    pad_count = M.pad_count,
    -- M4 adds send/flights, M5 dispatch/set_priority/set_fill, M6 rebalance.
  })
end

return M
