-- WePlay: Long Haul Logistics Drones (v2) — M8 (issue #9).
-- The circuit network: every pad's hidden constant combinator (created and wired to the
-- pad's circuit connectors by pads.ensure_companions, M2) publishes the pad's drone
-- statistics every 30 ticks (control.lua routes the bookkeeping pass here):
--   available  = drones docked at the pad
--   at_pad     = docked + jobs still waiting on its runway
--   inbound    = drones flying to the pad
--   network    = every drone on the pad's surface (docked, waiting on any runway, in the air)
-- Each statistic goes out on the signal chosen for it (M7b's pickers / remote set_stats);
-- two statistics on one signal add up, a statistic with no signal is not output, and with
-- read_stats off the combinator outputs nothing.
-- Values are written only when they change: the pad remembers the last fingerprint it
-- wrote, so anything else sitting on the wire is left alone until our own numbers move.
-- SPEC rule 7: this module never registers events; control.lua routes them here.
-- All state lives in storage (data.signal_cache on the pad record).

local C = require("scripts.constants")
local pads = require("scripts.pads")

local circuits = {}

-- Statistics ----------------------------------------------------------------------------

-- Every drone of each surface, counted once (SPEC M8's "network"). Drones that are only
-- parked in a pad's inventory (over capacity, or awaiting a free slot) are chest contents
-- like any other item, not network drones, so they are not counted — same as v1's totals.
local function surface_totals()
  local totals = {}
  for _, data in pairs(storage.pads) do
    local pad = data.entity
    if pad and pad.valid then
      local index = pad.surface.index
      totals[index] = (totals[index] or 0) + (data.drones or 0) + #(data.queue or {})
    end
  end
  for _, flight in pairs(storage.flights) do
    local surface = flight.surface
    if surface and surface.valid then
      totals[surface.index] = (totals[surface.index] or 0) + 1
    end
  end
  return totals
end

-- The four statistics of one pad, keyed by C.STATS (panel order, SPEC M8).
local function stat_values(data, network_total)
  local drones = data.drones or 0
  return {
    available = drones,
    at_pad = drones + #(data.queue or {}),
    inbound = data.inbound_drones or 0,
    network = network_total,
  }
end

-- One output slot per signal: two statistics mapped to the same signal add up (like the
-- roboport's own). quality is part of a signal's identity (R86 stores it), so an item
-- signal picked at a non-normal quality is a different signal on the wire.
local function signal_key(signal)
  return (signal.type or "item") .. "|" .. signal.name .. "|" .. (signal.quality or "normal")
end

-- Sum the statistics over the signals this pad chose. Nothing at all while the pad is not
-- reading its statistics ("With read_stats off, the combinator outputs nothing").
-- Returns the sums plus the order the slots are written in (C.STATS order, deterministic).
local function gather(data, values)
  local sums, order = {}, {}
  if data.read_stats ~= false then
    local choices = data.stat_signals or {}
    for _, stat in ipairs(C.STATS) do
      local signal = choices[stat]
      if type(signal) == "table" and signal.name then
        local key = signal_key(signal)
        if not sums[key] then
          sums[key] = { signal = signal, count = 0 }
          order[#order + 1] = key
        end
        sums[key].count = sums[key].count + (values[stat] or 0)
      end
    end
  end
  return sums, order
end

-- The filter's SignalID. quality is only meaningful for item signals (a virtual or fluid
-- signal has none), and is left out when the choice has none, which reads as normal.
local function filter_value(signal)
  local kind = signal.type or "item"
  local value = { type = kind, name = signal.name }
  if kind == "item" and type(signal.quality) == "string" then value.quality = signal.quality end
  return value
end

-- Writing -------------------------------------------------------------------------------

-- Replace the combinator's first section with `filters` (an array of LogisticFilter).
-- Assigning section.filters replaces the whole set (2.1.25 RW member); the sweep afterwards
-- is belt-and-braces so a slot written by someone else can never survive our rewrite, and
-- so an empty `filters` is silent even if the assignment were additive.
local function write_section(combinator, filters)
  local behavior = combinator.get_or_create_control_behavior()
  if not behavior then return false end
  local section = behavior.sections_count > 0 and behavior.get_section(1) or behavior.add_section()
  if not section then return false end
  section.filters = filters
  for index in pairs(section.filters) do
    if filters[index] == nil then section.clear_slot(index) end
  end
  return true
end

-- Publish one pad, only if its numbers moved since the last write (SPEC: "the pad remembers
-- what it last wrote"). The cache is set only once the write succeeded, so a combinator
-- that cannot be written is retried on the next pass instead of being marked as done.
local function publish(data, network_total)
  if not (data.signals and data.signals.valid) then
    -- The helper was destroyed out from under the pad (or has not been made yet, M9b
    -- re-creates missing companions): forget what is on the wire so the statistics are
    -- published again as soon as there is something to publish to.
    data.signal_cache = nil
    return
  end

  local sums, order = gather(data, stat_values(data, network_total))
  local parts = {}
  for _, key in ipairs(order) do parts[#parts + 1] = key .. "=" .. sums[key].count end
  local fingerprint = table.concat(parts, ";")
  if data.signal_cache == fingerprint then return end

  local filters = {}
  for index, key in ipairs(order) do
    local entry = sums[key]
    filters[index] = { value = filter_value(entry.signal), min = entry.count }
  end
  if write_section(data.signals, filters) then data.signal_cache = fingerprint end
end

-- Periodic pass (control.lua: every C.BOOKKEEPING_INTERVAL ticks) ------------------------

function circuits.update()
  if not next(storage.pads) then return end
  local totals = surface_totals()
  for _, data in pairs(storage.pads) do
    local pad = data.entity
    if pad and pad.valid then publish(data, totals[pad.surface.index] or 0) end
  end
end

-- Remote interface backing (scripts/remote.lua) -----------------------------------------

-- SPEC M8 remote: the same thing the panel's statistics controls do. `read_stats` nil
-- leaves the flag alone; a `signals` table REPLACES all four choices, and a missing (or
-- nameless) entry means that statistic gets no signal at all. true, or false when the unit
-- number is not a live registered pad (same guard as dispatcher.set_priority/set_fill).
function circuits.set_stats(unit_number, read_stats, signals)
  local data = pads.data_for_unit(unit_number)
  if not (data and data.entity and data.entity.valid) then return false end
  if read_stats ~= nil then data.read_stats = read_stats and true or false end
  if type(signals) == "table" then
    local choices = {}
    for _, stat in ipairs(C.STATS) do
      local signal = signals[stat]
      if type(signal) == "table" and signal.name then
        -- The whole SignalID, quality included (R86), so the wire matches the picker.
        choices[stat] = { type = signal.type or "item", name = signal.name, quality = signal.quality }
      end
    end
    data.stat_signals = choices
  end
  data.signal_cache = nil -- force a rewrite on the next pass
  return true
end

return circuits
