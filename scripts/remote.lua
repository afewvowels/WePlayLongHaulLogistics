-- WePlay: Long Haul Logistics Drones (v2) — the `wp-long-haul` remote interface (D1).
-- Tests call into it; it holds no state of its own and only adapts module functions.
-- Grows each milestone (SPEC "Remote interface wp-long-haul").

local C = require("scripts.constants")
local pads = require("scripts.pads")
local docking = require("scripts.docking")
local flights = require("scripts.flights")
local dispatcher = require("scripts.dispatcher")
local rebalancing = require("scripts.rebalancing")
local circuits = require("scripts.circuits")
local migrate = require("scripts.migrate")

local M = {}

-- SPEC M2: nil if not a registered pad, else the pad's state table.
-- capacity/payload come from docking.lua since M3 (SPEC "File layout").
function M.pad_info(unit_number)
  local data = pads.data_for_unit(unit_number)
  if not data then return nil end
  local force = data.entity and data.entity.valid and data.entity.force or nil
  return {
    id = data.id,
    direction = data.direction,
    drones = data.drones or 0,
    capacity = force and docking.capacity_for(force) or 0,
    payload = force and docking.payload_for(force) or 0,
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
    -- M4 (SPEC remote table): queue one delivery; number of drones in the air.
    send = flights.send,
    flights = flights.count_in_air,
    -- M5a/M5b/M5c (SPEC remote table): run one dispatch pass right now; change a
    -- pad's dispatch priority (0-255, higher served first); switch a pad's load
    -- mode (true = fill, false = spread).
    dispatch = dispatcher.dispatch,
    set_priority = dispatcher.set_priority,
    set_fill = dispatcher.set_fill,
    -- M6 (SPEC remote table): run one rebalance pass right now. The 300-tick
    -- handler in control.lua runs the same function by itself.
    rebalance = rebalancing.rebalance,
    -- M8 (SPEC remote table): the pad's statistics controls — read_stats flag and the
    -- four signal choices, exactly like the panel's checkbox and pickers (M7b).
    set_stats = circuits.set_stats,
    -- Issue #20 (tests only): run the 1.x save migration right now, as if the save had
    -- just been loaded from 1.x: lands every drone in the air, refunds runway queues.
    migrate_1x = migrate.from_1x,
  })
end

return M
