-- [M4] Flights. Run: ftest.py <mod> --test factorio-test/tests/WePlayLongHaulLogistics/ --milestone M4
-- Checks are tagged [M4] automatically. Don't edit this file to make a check pass. Fix the mod.
-- A step-by-step scenario: each step waits for something to happen (polled every 5 ticks) and fails with
-- "timed out" if it doesn't. A and B are 100 tiles apart. C (next to B) and A get filled to capacity before B
-- disappears, so a rerouted drone must pick the nearest pad WITH ROOM: D (close), not E (far). F and G test
-- removing a pad that has a delivery queued on its runway.
local C = require("common")
local DRONE, IRON = C.DRONE, C.IRON
local LAUNCH_POWER, IDLE_POWER = C.LAUNCH_POWER, C.IDLE_POWER
local test = { ticks = 6000 }

local Q = { a = { -50, 50 }, b = { 50, 50 }, c = { 50, 80 }, d = { 20, 80 }, e = { 90, -80 },
            f = { -20, 20 }, g = { -80, 20 } }
local fp, fu = {}, {}   -- pads and unit numbers by letter
local before = {}

local function info(t, name) return C.pad(t, fu[name]) end
local function flights(t) return C.call(t, "flights") end
local function set_power(t, name, joules) C.set_power(t, fp[name], joules) end

function test.setup(t)
  -- the drone capacities below (30 per pad) assume Cargo capacity 1
  local tech = t.force.technologies["wp-long-haul-cargo-capacity-1"]
  if tech then tech.researched = true end
end

local steps = C.steps()
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

steps.add("place the pads", 10, function(t)
  for _, name in pairs({ "a", "b", "c", "d", "e" }) do
    local pos = Q[name]
    local pad = t.place("wp-long-haul-pad-north", pos)
    if pad and pad.valid then fp[name], fu[name] = pad, pad.unit_number end
  end
  if fp.a then
    fp.a.get_inventory(defines.inventory.chest).insert({ name = DRONE, count = 5 })
    fp.a.get_inventory(defines.inventory.chest).insert({ name = IRON, count = 300 })
  end
  if fp.c then fp.c.get_inventory(defines.inventory.chest).insert({ name = DRONE, count = 30 }) end -- C: no room
  return true
end)

steps.add("drones dock in pads A and C", 120, function(t)
  local a, c = info(t, "a"), info(t, "c")
  return a and a.drones == 5 and c and c.capacity and c.drones == c.capacity
end)

steps.add("send a delivery while pad A has no power", 10, function(t)
  set_power(t, "a", 0)
  t.equal(C.call(t, "send", fu.a, fu.b, IRON, 50), true, "send() queues a delivery from A to B")
  local a, b = info(t, "a"), info(t, "b")
  t.equal(a and a.drones, 4, "the delivery takes one docked drone")
  t.equal(a and a.queue, 1, "the delivery waits on A's runway")
  t.equal(b and b.inbound_drones, 1, "B counts the drone as inbound")
  t.equal(C.inv_count(fp.a, IRON), 250, "the cargo is taken out of A's inventory")
  return true
end)

steps.add("loaded drone waits for power", 90, function(t, waited)
  set_power(t, "a", 999999) -- one joule short of the 1 MJ a loaded launch needs (drains between polls, stays below)
  if waited < 90 then return false end
  t.equal(flights(t), 0, "a loaded drone doesn't launch with just under 1 MJ stored")
  t.equal(info(t, "a") and info(t, "a").queue, 1, "...and stays queued on the runway")
  set_power(t, "a", 2000000)
  return true
end)

steps.add("launch once powered", 120, function(t)
  if flights(t) ~= 1 then return false end
  t.check(true, "the drone launches once the pad has power")
  t.equal(info(t, "a") and info(t, "a").queue, 0, "the runway queue is empty after the launch")
  local p = C.power_of(t, fp.a)
  t.near(p and p.power_usage, LAUNCH_POWER, 1, "a launch draws 1 MW")
  before.launch = game.tick
  return true
end)

steps.add("land at B with the cargo", 1500, function(t)
  if flights(t) ~= 0 then return false end
  t.log("the A->B flight took " .. (game.tick - before.launch) .. " ticks")
  t.equal(C.inv_count(fp.b, IRON), 50, "the drone lands at B and unloads its 50 iron plates")
  local b = info(t, "b")
  t.equal(b and b.drones, 1, "the drone docks at B")
  t.equal(b and b.inbound_drones, 0, "B no longer counts it as inbound")
  local p = C.power_of(t, fp.a)
  t.near(p and p.power_usage, IDLE_POWER, 1, "A's power use drops back to 500 kW after the launch")
  return true
end)

steps.add("send another delivery to B", 10, function(t)
  set_power(t, "a", 2000000)
  t.equal(C.call(t, "send", fu.a, fu.b, IRON, 30), true, "send() queues a second delivery")
  return true
end)

steps.add("fill A, then remove B while the drone is in the air", 240, function(t, waited)
  set_power(t, "a", 2000000)
  if flights(t) ~= 1 then return false end
  if not before.airborne then
    before.airborne = game.tick
    local a = info(t, "a")
    -- fill A's drone slots exactly to capacity, so A has no room for the rerouted drone
    if a and a.capacity then
      fp.a.get_inventory(defines.inventory.chest).insert({ name = DRONE, count = a.capacity - a.drones })
    end
  end
  local a = info(t, "a")
  if game.tick - before.airborne < 60 or not (a and a.drones == a.capacity) then return false end
  t.remove(fp.b)
  return true
end)

steps.add("rerouted drone lands at the nearest pad with room", 1500, function(t)
  if flights(t) ~= 0 then return false end
  local d, e = info(t, "d"), info(t, "e")
  t.equal(C.inv_count(fp.d, IRON), 30, "the rerouted cargo lands at D, the nearest pad with room (A and C are full)")
  t.equal(d and d.drones, 1, "the rerouted drone docks at D")
  t.equal(C.inv_count(fp.e, IRON) + (e and e.drones or 0), 0, "nothing goes to E, which has room but is further")
  t.equal(C.inv_count(fp.a, IRON), 220, "A still holds the 220 plates it didn't send")
  local spilled = 0
  for _, e in pairs(t.surface.find_entities_filtered({ type = "item-entity", area = { { -96, 20 }, { 96, 96 } } })) do
    if e.stack.valid_for_read and e.stack.name == IRON then spilled = spilled + e.stack.count end
  end
  t.equal(spilled, 0, "no cargo is spilled on the ground")
  return true
end)

steps.add("destination removed before takeoff", 10, function(t)
  set_power(t, "a", 0)
  local a = info(t, "a")
  before.drones, before.iron = a and a.drones, C.inv_count(fp.a, IRON)
  t.equal(C.call(t, "send", fu.a, fu.c, IRON, 20), true, "send() queues a delivery to C")
  t.remove(fp.c)
  set_power(t, "a", 2000000)
  return true
end)

steps.add("the drone re-docks with its cargo", 60, function(t, waited)
  set_power(t, "a", 2000000)
  if waited < 60 then return false end
  t.equal(flights(t), 0, "no drone takes off for a pad that's gone")
  t.equal(info(t, "a") and info(t, "a").drones, before.drones, "the drone re-docks at A")
  t.equal(C.inv_count(fp.a, IRON), before.iron, "the cargo goes back into A's inventory")
  return true
end)

steps.add("place origins F and G with drones and cargo", 10, function(t)
  for _, name in pairs({ "f", "g" }) do
    local pad = t.place("wp-long-haul-pad-north", Q[name])
    if pad and pad.valid then
      fp[name], fu[name] = pad, pad.unit_number
      pad.get_inventory(defines.inventory.chest).insert({ name = DRONE, count = 3 })
      pad.get_inventory(defines.inventory.chest).insert({ name = IRON, count = 100 })
    end
  end
  return true
end)

steps.add("F and G dock their drones", 120, function(t)
  local f, g = info(t, "f"), info(t, "g")
  return f and f.drones == 3 and g and g.drones == 3
end)

steps.add("queue a delivery on F and on G, then mine F", 10, function(t)
  set_power(t, "f", 0)
  set_power(t, "g", 0)
  t.equal(C.call(t, "send", fu.f, fu.d, IRON, 40), true, "send() queues a delivery from F to D")
  t.equal(C.call(t, "send", fu.g, fu.d, IRON, 40), true, "send() queues a delivery from G to D")
  t.equal(info(t, "d") and info(t, "d").inbound_drones, 2, "D counts both queued deliveries as inbound")
  local player = t.player
  if player and player.character and fp.f and fp.f.valid then
    before.p_drones, before.p_iron = player.get_item_count(DRONE), player.get_item_count(IRON)
    player.mine_entity(fp.f, true)
    t.equal(player.get_item_count(DRONE) - before.p_drones, 3,
      "mining a pad returns its docked drones plus the one queued on its runway")
    t.equal(player.get_item_count(IRON) - before.p_iron, 100,
      "mining a pad returns its inventory plus the queued cargo (100 plates)")
  else
    t.log("no player character: removing F by script instead of mining it")
    t.remove(fp.f)
  end
  return true
end)

steps.add("F's reservation at D is released once", 5, function(t, waited)
  if waited < 5 then return false end
  t.equal(info(t, "d") and info(t, "d").inbound_drones, 1, "removing F releases its reservation at D exactly once")
  if fp.g and fp.g.valid then fp.g.die() end
  return true
end)

steps.add("G dies and spills its queued drone and cargo", 5, function(t, waited)
  if waited < 5 then return false end
  local drones, iron = 0, 0
  for _, e in pairs(t.surface.find_entities_filtered({ type = "item-entity", position = Q.g, radius = 8 })) do
    if e.stack.valid_for_read and e.stack.name == DRONE then drones = drones + e.stack.count end
    if e.stack.valid_for_read and e.stack.name == IRON then iron = iron + e.stack.count end
  end
  t.equal(drones, 3, "a destroyed pad spills its docked drones plus the one queued on its runway")
  t.check(iron >= 40, "a destroyed pad spills the queued cargo (at least 40 plates, got " .. iron .. ")")
  t.equal(info(t, "d") and info(t, "d").inbound_drones, 0, "destroying G releases its reservation at D exactly once")
  return true
end)

return test
