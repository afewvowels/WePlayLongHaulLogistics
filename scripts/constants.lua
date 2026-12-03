-- WePlay: Long Haul Logistics Drones (v2) — names and numbers from SPEC.md
-- ("Fixed names" + "Numbers"). Runtime modules read these; data.lua has its own
-- literals because constants.lua would be required from scripts/ only.
-- Keep state nowhere: this module is a constant table.

local C = {}
local D = defines.direction

-- Entities and items ------------------------------------------------------------------

C.PLACER = "wp-long-haul-pad-placer" -- what players/robots/blueprints build; M2 swaps it for a pad
C.PAD_BY_DIR = {
  [D.north] = "wp-long-haul-pad-north",
  [D.east] = "wp-long-haul-pad-east",
  [D.south] = "wp-long-haul-pad-south",
  [D.west] = "wp-long-haul-pad-west",
}
C.DIR_BY_PAD = {} -- pad prototype name -> defines.direction
C.PAD_NAMES = {}
for dir, name in pairs(C.PAD_BY_DIR) do
  C.DIR_BY_PAD[name] = dir
  C.PAD_NAMES[#C.PAD_NAMES + 1] = name
end

C.PAD_ITEM = "wp-long-haul-pad"
C.DRONE = "wp-long-haul-drone"

-- Hidden helpers that live under every registered pad.
C.POWER = "wp-long-haul-pad-power"
C.SIGNALS = "wp-long-haul-pad-signals"

C.SOUND_LAUNCH = "wp-long-haul-drone-launch"
C.SOUND_FLYING = "wp-long-haul-drone-flying"

C.SIGNAL_AVAILABLE = "wp-long-haul-drones-available"
C.SIGNAL_TOTAL = "wp-long-haul-drones-total"
C.SIGNAL_INBOUND = "wp-long-haul-drones-inbound"
C.SIGNAL_NETWORK = "wp-long-haul-network-drones"

-- The four drone statistics, in panel order (M7/M8), with their default signals.
C.STATS = { "available", "at_pad", "inbound", "network" }
C.DEFAULT_STAT_SIGNALS = {
  available = { type = "virtual", name = C.SIGNAL_AVAILABLE },
  at_pad = { type = "virtual", name = C.SIGNAL_TOTAL },
  inbound = { type = "virtual", name = C.SIGNAL_INBOUND },
  network = { type = "virtual", name = C.SIGNAL_NETWORK },
}

C.TECH_LOGISTICS = "wp-long-haul-logistics"
C.TECH_CAPACITY = { "wp-long-haul-cargo-capacity-1", "wp-long-haul-cargo-capacity-2" }
C.MOD_DATA = "wp-long-haul" -- mod-data made by prototypes/graphics.lua (bank frames)

C.REMOTE_NAME = "wp-long-haul" -- the remote interface (DECISIONS.md D1)

-- Map settings ------------------------------------------------------------------------

C.SETTING_FANCY_FLIGHTS = "wp-long-haul-fancy-flights"
C.SETTING_BANKING = "wp-long-haul-banking"
C.SETTING_TRAFFIC_PATTERN = "wp-long-haul-traffic-pattern"
C.SETTING_SHOW_MAP_DRONES = "wp-long-haul-show-map-drones"
C.SETTING_MAX_PADS = "wp-long-haul-max-pads"

-- Numbers -----------------------------------------------------------------------------

C.DRONE_STACK = 10 -- drones per drone slot
-- Per research tier: drone slots per pad, payload per drone in grams (SPEC "Numbers").
C.TIERS = {
  [0] = { slots = 2, payload = 100 * 1000 }, -- Long Haul Logistics: 20 drones, 100 kg
  [1] = { slots = 3, payload = 250 * 1000 }, -- Cargo capacity 1: 30 drones, 250 kg
  [2] = { slots = 4, payload = 500 * 1000 }, -- Cargo capacity 2: 40 drones, 500 kg
}
C.MAX_SLOTS = C.TIERS[2].slots -- 4: every panel builds all slot buttons, tier hides the rest (M7)
C.RESERVE_DRONES = 2 -- drones a non-hub pad keeps for return trips (M6)
C.HUB_MEMORY = 5 * 60 * 60 -- a pad counts as a hub for 5 min after it supplied another pad

C.DISPATCH_INTERVAL = 60 -- ticks between dispatch passes (M5)
C.REBALANCE_INTERVAL = 300 -- ticks between rebalancing passes (M6)
C.BOOKKEEPING_INTERVAL = 30 -- ticks between bookkeeping passes (docking, statistics)
C.LAUNCH_DELAY = 60 -- one launch per pad per 60 ticks (M4)

-- Power: electric-energy-interface power_usage is joules per tick (M4).
C.POWER_IDLE = 500000 / 60 -- 500 kW
C.POWER_LAUNCH = 1000000 / 60 -- 1 MW for the second of a launch
C.POWER_BUFFER = 2000000 -- 2 MJ interface buffer
C.MIN_LAUNCH_ENERGY = 1000000 -- a loaded launch needs >= 1 MJ in the buffer

C.DEFAULT_PRIORITY = 50 -- pad priority default, range 0-255, higher served first (M5)
C.MIN_PRIORITY = 0
C.MAX_PRIORITY = 255

-- R51: the one inbound-accounting key for an (item, quality) pair. flights.lua counts
-- cargo inbound at queue time, pads.lua releases that reservation, dispatcher.lua
-- subtracts it from shortfalls — all three must agree or reservations drift forever.
-- A nil quality ("any" in the API, U26) maps to "normal", like v1. Pure function:
-- this module still keeps no state.
function C.item_key(name, quality)
  return name .. "/" .. (quality or "normal")
end

C.CIRCUIT_IDS = { defines.wire_connector_id.circuit_red, defines.wire_connector_id.circuit_green }

C.COLOR = { -- flying text / drawn label colors (M4+)
  delivery = { 1, 0.8, 0.1 }, -- yellow
  rebalance = { 0.8, 0.8, 0.8 }, -- grey
  ["return"] = { 0.8, 0.8, 0.8 },
  reroute = { 1, 0.35, 0.3 }, -- red: its pad disappeared
  refused = { 1, 0.4, 0.3 }, -- red-orange: pad over the max-pads limit
}

return C
