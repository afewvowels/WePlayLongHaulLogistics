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
-- Setting changes never drop that fingerprint (R100): only an output that actually
-- differs from what was last written (or a replaced combinator, pads.ensure_companions)
-- causes a write.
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

-- SignalID validation and normalisation (R102, R106, R107, R108) -------------------------

-- SignalIDType (2.1.25: "item" | "fluid" | "virtual" | "entity" | "recipe" |
-- "space-location" | "asteroid-chunk" | "quality") -> the runtime prototype registry
-- (api.py LuaPrototypes) the signal's `name` must exist in. An unknown type, a name the
-- registry does not have, or a quality outside prototypes.quality makes the whole entry
-- invalid, which means "no signal" for that statistic (R106) — one bad remote call must
-- not brick the save by erroring in the 30-tick handler every pass.
local SIGNAL_REGISTRIES = {
  item = "item",
  fluid = "fluid",
  virtual = "virtual_signal",
  entity = "entity",
  recipe = "recipe",
  ["space-location"] = "space_location",
  ["asteroid-chunk"] = "asteroid_chunk",
  quality = "quality",
}

-- QualityID forms: a prototype name, or a LuaQualityPrototype (R102 — the picker and
-- remote callers may hand either). Numbers and anything without a string `name` that is
-- not in prototypes.quality are invalid (R106's `quality = 3` example).
local function quality_name(quality)
  if type(quality) == "string" then
    return prototypes.quality[quality] and quality or nil
  end
  if type(quality) == "table" or type(quality) == "userdata" then
    local name = quality.name
    if type(name) == "string" and prototypes.quality[name] then return name end
  end
  return nil
end

-- One normalised SignalID per choice: {type = SignalIDType, name = string, quality =
-- prototype name or nil}, used for the fingerprint key AND the filter value (R108 — in
-- 2.x any signal can carry a quality, so keeping quality only for items made a virtual
-- picked at rare emit as normal and collapsed two distinct choices onto one identity).
-- Returns nil for anything that must not become an output: an invalid SignalID (R106) or
-- the drone item in any quality (R107 — the combinator sits on the pad's own network, and
-- a drone-item choice would make a "Set requests" pad ask its bots to deliver drones,
-- breaking SPEC M3).
function circuits.normalize_signal(signal)
  if type(signal) ~= "table" then return nil end
  -- api.py SignalID: an item signal reads `type = nil`.
  local kind = signal.type or "item"
  local registry = SIGNAL_REGISTRIES[kind]
  if not registry then return nil end
  local name = signal.name
  if type(name) ~= "string" then return nil end
  if not prototypes[registry][name] then return nil end
  local quality
  if signal.quality ~= nil then
    quality = quality_name(signal.quality)
    if not quality then return nil end
  end
  if kind == "item" and name == C.DRONE then return nil end
  return { type = kind, name = name, quality = quality }
end

-- One output slot per signal: two statistics mapped to the same signal add up (like the
-- roboport's own). quality is part of a signal's identity (R86 stores it), so a signal
-- picked at a non-normal quality is a different signal on the wire.
local function signal_key(signal)
  return signal.type .. "|" .. signal.name .. "|" .. (signal.quality or "normal")
end

-- Sum the statistics over the signals this pad chose. Nothing at all while the pad is not
-- reading its statistics ("With read_stats off, the combinator outputs nothing").
-- Re-normalises each stored choice on the way out (R107's safety net for data stored
-- before the setters rejected bad choices, R102 for quality stored as a prototype).
-- Returns the sums plus the order the slots are written in (C.STATS order, deterministic).
local function gather(data, values)
  local sums, order = {}, {}
  if data.read_stats ~= false then
    local choices = data.stat_signals or {}
    for _, stat in ipairs(C.STATS) do
      local signal = circuits.normalize_signal(choices[stat])
      if signal then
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
    -- entry.signal is already the normalised SignalID (R108): one identity is used for
    -- both the fingerprint key and the filter value, quality included for every type.
    filters[index] = { value = entry.signal, min = entry.count }
  end
  -- R106: every stored choice has been validated, so a raise here means something else
  -- went wrong (a helper in a state we do not know). Fail the pass for this pad and log
  -- once until the next successful write, instead of erroring from on_nth_tick forever.
  local ok, written = pcall(write_section, data.signals, filters)
  if not ok then
    if not data.signal_error_logged then
      data.signal_error_logged = true
      log("wp-long-haul: could not write pad statistics (pad id " .. tostring(data.id) .. "): " .. tostring(written))
    end
    return
  end
  if written then
    data.signal_error_logged = nil
    data.signal_cache = fingerprint
  end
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
-- leaves the flag alone; a `signals` table REPLACES all four choices, and a missing,
-- invalid or drone-item (R107) entry means that statistic gets no signal at all. true, or
-- false when the unit number is not a live registered pad (same guard as
-- dispatcher.set_priority/set_fill).
function circuits.set_stats(unit_number, read_stats, signals)
  local data = pads.data_for_unit(unit_number)
  if not (data and data.entity and data.entity.valid) then return false end
  if read_stats ~= nil then data.read_stats = read_stats and true or false end
  if type(signals) == "table" then
    local choices = {}
    for _, stat in ipairs(C.STATS) do
      -- Validated and normalised at store time (R106): full SignalID, quality resolved to
      -- its prototype name (R102, so a LuaQualityPrototype never reaches storage), the
      -- drone item rejected (R107). Invalid entries become "no signal", like a missing key.
      choices[stat] = circuits.normalize_signal(signals[stat])
    end
    data.stat_signals = choices
  end
  -- R100: the last-written fingerprint survives a settings change. A remap that leaves
  -- the desired output identical (e.g. `set_stats(unit, nil, nil)`) must not rewrite the
  -- combinator and erase a third party's values from the wire; a remap that changes the
  -- output differs from the fingerprint and the next pass writes it on its own.
  return true
end

return circuits
