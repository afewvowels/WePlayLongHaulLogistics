-- Shared helpers for the WePlayLongHaulLogistics test files (M0.lua, M1.lua ...). Read only for test-writers:
-- if you need another helper, write it as a local function in your own milestone file.
--   local C = require("common")
local C = {}

C.IFACE = "wp-long-haul"
C.DRONE = "wp-long-haul-drone"
C.PAD = "wp-long-haul-pad-north"           -- a pad prototype you can build directly (it registers like a placer)
C.PLACER = "wp-long-haul-pad-placer"
C.IRON = "iron-plate"
C.LAUNCH_POWER = 1000000 / 60              -- 1 MW, in joules per tick (entity.power_usage)
C.IDLE_POWER = 500000 / 60                 -- 500 kW

-- Call the mod's remote interface. A function that doesn't exist yet returns nil (so checks on it FAIL);
-- one that crashes is reported as a FAIL too, never an untagged crash.
function C.call(t, fn, ...)
  if not remote.interfaces[C.IFACE] or not remote.interfaces[C.IFACE][fn] then return nil end
  local args = { ... }
  local ok, result = pcall(function() return remote.call(C.IFACE, fn, table.unpack(args)) end)
  if not ok then t.check(false, "remote " .. fn .. " ran without error: " .. tostring(result)) end
  return result
end

-- remote pad(unit_number): the pad's table, or nil
function C.pad(t, unit)
  return unit and C.call(t, "pad", unit) or nil
end

-- Build a pad (north-facing pad prototype) and return the entity and its unit number.
-- Uses t.place, so the pad may land a little away from `position` (see the entity's real .position).
function C.place_pad(t, position)
  local pad = t.place(C.PAD, position)
  if pad and pad.valid then return pad, pad.unit_number end
  return nil, nil
end

function C.inv(entity)
  return entity.get_inventory(defines.inventory.chest)
end

-- How many of an item are in an entity's chest inventory (-1 if the entity is gone).
function C.inv_count(entity, item)
  if not (entity and entity.valid) then return -1 end
  return entity.get_inventory(defines.inventory.chest).get_item_count(item)
end

function C.count_at(t, name, position, radius)
  return #t.surface.find_entities_filtered({ name = name, position = position, radius = radius or 1 })
end

-- Items of one kind lying on the ground near a position (or in an area if `radius` is a table area).
function C.spilled(t, item, position, radius)
  local filter = { type = "item-entity" }
  if type(radius) == "table" then filter.area = radius else filter.position, filter.radius = position, radius or 8 end
  local n = 0
  for _, e in pairs(t.surface.find_entities_filtered(filter)) do
    if e.stack.valid_for_read and e.stack.name == item then n = n + e.stack.count end
  end
  return n
end

-- The pad's hidden power interface, and a way to fake its stored energy (it drains: set it each step).
function C.power_of(t, pad)
  if not (pad and pad.valid) then return nil end
  return t.surface.find_entities_filtered({ name = "wp-long-haul-pad-power", position = pad.position, radius = 1 })[1]
end

function C.set_power(t, pad, joules)
  local p = C.power_of(t, pad)
  if p then p.energy = joules end
end

-- Logistic requests on a pad: C.request(pad, { ["iron-plate"] = 100, ... }) sets its first manual section.
function C.request(pad, wanted)
  local sections = pad.get_logistic_sections()
  local section = sections.get_section(1) or sections.add_section()
  local i = 0
  for name, count in pairs(wanted) do
    i = i + 1
    section.set_slot(i, { value = name, min = count })
  end
end

-- The step scheduler: for things that take time. Each step is polled until it returns true; if it runs past
-- its timeout it FAILs with "timed out" and the next step starts.
--   local steps = C.steps()
--   steps.add("drones dock", 120, function(t, waited) ... return done end)
--   test.every_interval = 5
--   test.every = steps.poll
--   test.done = steps.done           -- the file ends as soon as the last step has run
--   test.finally = steps.finished    -- FAILs if the file ran out of ticks before the last step
function C.steps()
  local list, S = {}, { i = 1, since = nil }
  local api = {}
  function api.add(name, timeout, fn) list[#list + 1] = { name = name, timeout = timeout, fn = fn } end
  function api.poll(t)
    local st = list[S.i]
    if not st then return end
    S.since = S.since or game.tick
    local waited = game.tick - S.since
    local ok, done = pcall(st.fn, t, waited)
    if not ok then
      t.check(false, "step '" .. st.name .. "' crashed: " .. tostring(done))
      done = true
    elseif not done and waited >= st.timeout then
      t.check(false, "timed out: " .. st.name)
      done = true
    end
    if done then S.i, S.since = S.i + 1, game.tick end
  end
  function api.done() return S.i > #list end
  function api.finished(t)
    t.check(S.i > #list, "the whole step sequence finished (stopped at '" .. (list[S.i] and list[S.i].name or "-") .. "')")
  end
  return api
end

return C
