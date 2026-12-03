-- [M8] Circuit network: statistics signals, circuit-set requests (issue #9, scripts/circuits.lua).
-- Checks are tagged [M8] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- Runs the SPEC M8 test plan, rows 1-5. The output is read straight from each pad's hidden
-- combinator: the `wp-long-haul-pad-signals` entity at the pad's position, first logistic
-- section's filters, value.name -> min (a signal that isn't there counts as 0). Every change
-- is followed by a 35-tick wait so the mod's 30-tick bookkeeping pass has run. A stays
-- unpowered until the test checks the transition from a queued job to a flight.

local C = require("common")
local test = { ticks = 2200 }

local SIG_ENT = "wp-long-haul-pad-signals"
-- the four default virtual signals, per the M7b panel defaults
local SIG = {
  available = "wp-long-haul-drones-available",
  at_pad    = "wp-long-haul-drones-total",
  inbound   = "wp-long-haul-drones-inbound",
  network   = "wp-long-haul-network-drones",
}

local fp, fu = {}, {}   -- pad entities and unit numbers, keyed A B C D E
local steps = C.steps()

local function mk(t, k, pos)
  local e = t.place(C.PAD, pos)
  if e and e.valid then fp[k], fu[k] = e, e.unit_number end
end

local function add(k, item, n)
  if fp[k] and fp[k].valid then C.inv(fp[k]).insert({ name = item, count = n }) end
end

-- the pad's hidden signal combinator entity
local function comb(k)
  local p = fp[k]
  if not (p and p.valid) then return nil end
  return p.surface.find_entities_filtered({ name = SIG_ENT, position = p.position, radius = 2 })[1]
end

-- First-section output by signal name. A filter set to zero emits no signal.
local function out(k)
  local e = comb(k)
  if not (e and e.valid) then return nil end
  local m = {}
  local cb = e.get_control_behavior()
  if cb and cb.sections_count > 0 then
    local section = cb.get_section(1)
    for _, f in pairs(section and section.filters or {}) do
      if f.value and f.value.name and (f.min or 0) ~= 0 then
        m[f.value.name] = (m[f.value.name] or 0) + f.min
      end
    end
  end
  return m
end

local function val(m, name) return m and (m[name] or 0) end

local function show(m)
  if not m then return "no combinator" end
  local parts = {}
  for name, n in pairs(m) do parts[#parts + 1] = name .. "=" .. n end
  table.sort(parts)
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function matches(actual, expected)
  if not actual then return false end
  for name, count in pairs(expected) do
    if actual[name] ~= count then return false end
  end
  for name, count in pairs(actual) do
    if expected[name] ~= count then return false end
  end
  return true
end

local function silent(k)
  local e = comb(k)
  if not e then return false end
  local cb = e.get_control_behavior()
  if cb then
    for index = 1, cb.sections_count do
      local section = cb.get_section(index)
      for _, filter in pairs(section and section.filters or {}) do
        if (filter.min or 0) ~= 0 then return false end
      end
    end
  end
  return true
end

-- a step that runs fn once, after waiting `wait` ticks
local function after(name, wait, fn)
  steps.add(name, wait + 80, function(t, waited)
    if waited < wait then return false end
    fn(t)
    return true
  end)
end

-- a step that runs fn on the next tick (no waiting)
local function now(name, fn) after(name, 0, fn) end

-- a step that waits until the pad reports exactly n docked drones
local function docked(k, n)
  steps.add("pad " .. k .. " docks " .. n .. " drones", 240, function(t)
    local pd = C.pad(t, fu[k])
    return pd ~= nil and pd.drones == n
  end)
end

function test.setup(t)
  mk(t, "A", { 40, 40 })
  mk(t, "B", { 80, 40 })
  mk(t, "C", { 40, 80 })
  mk(t, "D", { 80, 80 })
  local other = game.create_surface("wp-long-haul-m8-other")
  local e = other.create_entity({
    name = C.PAD, position = { 40, 40 }, force = t.force, raise_built = true,
  })
  if e and e.valid then fp.E, fu.E = e, e.unit_number end
  add("E", C.DRONE, 2)
  add("A", C.DRONE, 5)
  add("A", C.IRON, 50)
end

-- ---------------------------------------------------------------- row 1
docked("A", 5)
docked("E", 2)
after("row 1: read A's default outputs", 35, function(t)
  local m = out("A")
  t.check(matches(m, { [SIG.available] = 5, [SIG.at_pad] = 5, [SIG.network] = 5 }),
    "A's default output is exactly available 5, at-pad 5 and network 5, with E's two drones on another surface (got " .. show(m) .. ")")
end)

-- ---------------------------------------------------------------- row 2
now("queue a delivery A -> B", function(t)
  t.equal(C.call(t, "send", fu.A, fu.B, C.IRON, 50), true,
    "send queues the 50-iron delivery from A to B")
end)
after("row 2: waiting job, inbound and network total", 35, function(t)
  local mA, mB = out("A"), out("B")
  t.check(val(mA, SIG.available) == 4 and val(mA, SIG.at_pad) == 5,
    "the job takes the drone off A's dock count but it still counts at the pad: A available 4, drones-total 5 (got " .. show(mA) .. ")")
  t.check(val(mB, SIG.inbound) == 1 and val(mB, SIG.available) == 0,
    "the drone on the job is inbound at B: B drones-inbound 1, available 0 (got " .. show(mB) .. ")")
  t.check(val(mA, SIG.network) == 5 and val(mB, SIG.network) == 5,
    "network-drones counts every drone on the surface at every pad: 5 at A and B (got " .. show(mA) .. " / " .. show(mB) .. ")")
end)

-- ---------------------------------------------------------------- row 3
now("put 3 drones in C's chest", function() add("C", C.DRONE, 3) end)
docked("C", 3)
after("row 3: verify output before switching statistics off", 35, function(t)
  local available = val(out("C"), SIG.available)
  local accepted = C.call(t, "set_stats", fu.C, false, nil)
  t.check(available == 3 and accepted == true,
    "C outputs available 3 before set_stats switches it off (available " .. tostring(available)
      .. ", set_stats returned " .. tostring(accepted) .. ")")
end)
after("row 3: read_stats off outputs nothing", 35, function(t)
  t.check(silent("C"), "with read_stats off, C has no nonzero filter in any section")
  C.call(t, "set_stats", fu.C, nil, { available = { type = "virtual", name = "signal-B" } })
end)
after("row 3: nil preserves read_stats off", 35, function(t)
  t.check(silent("C"), "remapping C with read_stats nil leaves every section silent")
  if fp.C and fp.C.valid then t.remove(fp.C) end
end)

-- ---------------------------------------------------------------- row 4
now("set A to output available and network on signal-A", function(t)
  local signal = { type = "virtual", name = "signal-A" }
  t.equal(C.call(t, "set_stats", fu.A, true, { available = signal, network = signal }), true,
    "set_stats accepts A's replacement signal choices")
end)
after("row 4: two statistics on one signal add up", 35, function(t)
  local m = out("A")
  t.check(matches(m, { ["signal-A"] = 9 }),
    "A outputs only signal-A = available 4 + network 5, omitting its unmapped at-pad count of 5 (got " .. show(m) .. ")")
end)
now("reject a non-pad unit number", function(t)
  local chest = t.place("wooden-chest", { 60, 80 })
  t.equal(chest and C.call(t, "set_stats", chest.unit_number, true, nil), false,
    "set_stats returns false for a wooden chest")
end)

steps.add("the queued delivery launches", 1500, function(t)
  C.set_power(t, fp.A, 2000000)
  return C.call(t, "flights") == 1
end)
after("read statistics during the flight", 35, function(t)
  local flights = C.call(t, "flights")
  local mA, mB = out("A"), out("B")
  t.check(flights == 1 and val(mB, SIG.inbound) == 1 and val(mB, SIG.network) == 5
      and matches(mA, { ["signal-A"] = 9 }),
    "while the drone is airborne, B reports inbound 1 and network 5 and A still outputs only signal-A = 9 (flights "
      .. tostring(flights) .. ", A " .. show(mA) .. ", B " .. show(mB) .. ")")
end)

-- ---------------------------------------------------------------- row 5
now("put 2 drones in D's chest", function() add("D", C.DRONE, 2) end)
docked("D", 2)
after("row 5: D writes its defaults before the overwrite", 35, function(t)
  local m = out("D")
  t.equal(val(m, SIG.available), 2,
    "D with 2 docked drones outputs drones-available 2 before anything else touches its combinator (got " .. show(m) .. ")")
end)
now("overwrite D's combinator section with signal-Z = 99", function(t)
  local e = comb("D")
  if not (e and e.valid) then
    t.check(false, "D has a hidden signal combinator to overwrite")
    return
  end
  local cb = e.get_or_create_control_behavior()
  local section = cb.sections_count > 0 and cb.get_section(1) or cb.add_section()
  section.filters = { [1] = { value = { type = "virtual", name = "signal-Z", quality = "normal" }, min = 99 } }
end)
after("row 5: unchanged values are not rewritten", 35, function(t)
  local m = out("D")
  t.equal(val(m, "signal-Z"), 99,
    "the pad only writes when its values change: an outside signal-Z = 99 survives a 30-tick pass while D's statistics are unchanged (got " .. show(m) .. ")")
end)
now("put 1 more drone in D's chest", function() add("D", C.DRONE, 1) end)
docked("D", 3)
after("row 5: changed values rewrite the section", 35, function(t)
  local m = out("D")
  t.check(m ~= nil and val(m, "signal-Z") == 0 and val(m, SIG.available) == 3,
    "after D docks a 3rd drone the changed statistics replace the whole section: signal-Z gone, drones-available 3 (got " .. show(m) .. ")")
end)

test.at = {}
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

return test
