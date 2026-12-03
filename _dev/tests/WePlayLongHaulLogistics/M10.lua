-- [M10] Migrating 1.x saves (issue #20). Run: ftest.py <mod> --test factorio-test/tests/WePlayLongHaulLogistics/ --milestone M10
-- Checks are tagged [M10] automatically. Don't edit this file to make a check pass. Fix the mod.
-- 1.x and v2 keep the same storage shape, so a v2 game with one drone in the air and one delivery
-- waiting on the runway stands in for a 1.x save. remote migrate_1x runs the migration on the spot.
-- After it: nothing is in the air or queued, every drone and every plate is in a pad, no
-- reservations are left, no drone sprites are left behind, and deliveries still work.
-- DESKTOP CHECK (#12): load a real 1.1.0 save with drones flying and update to 2.x.
local C = require("common")
local DRONE, IRON = C.DRONE, C.IRON
local test = { ticks = 3000 }

local MOD = "WePlayLongHaulLogistics"
local a, b, unit_a, unit_b
local resent = false

local steps = C.steps()
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

local function animations()
  local n = 0
  for _, o in pairs(rendering.get_all_objects(MOD)) do
    if o.valid and o.type == "animation" then n = n + 1 end
  end
  return n
end

steps.add("place pads A and B, stock A with 3 drones and 200 plates", 10, function(t)
  a, unit_a = C.place_pad(t, { -80, 0 })
  b, unit_b = C.place_pad(t, { 80, 0 })
  if a then
    C.inv(a).insert({ name = DRONE, count = 3 })
    C.inv(a).insert({ name = IRON, count = 200 })
  end
  return true
end)

steps.add("A's drones dock", 120, function(t)
  local pad = C.pad(t, unit_a)
  return pad and pad.drones == 3
end)

steps.add("queue two deliveries of 50 plates from A to B", 10, function(t)
  t.equal(C.call(t, "send", unit_a, unit_b, IRON, 50), true, "the first delivery is queued")
  t.equal(C.call(t, "send", unit_a, unit_b, IRON, 50), true, "the second delivery is queued")
  return true
end)

steps.add("one drone is in the air and one still waits on the runway", 300, function(t)
  C.set_power(t, a, 2000000)
  local pad = C.pad(t, unit_a)
  return C.call(t, "flights") == 1 and pad and pad.queue == 1
end)

steps.add("migrate", 10, function(t)
  C.call(t, "migrate_1x")
  local pa, pb = C.pad(t, unit_a), C.pad(t, unit_b)
  t.equal(C.call(t, "flights"), 0, "no drone is left in the air")
  t.equal(pa and pa.queue, 0, "A's runway queue is empty")
  t.equal(pb and pb.drones, 1, "the flying drone landed at its destination B")
  t.equal(C.inv_count(b, IRON), 50, "its 50 plates are in B's chest")
  t.equal(pa and pa.drones, 2, "A has its remaining drone plus the refunded one docked")
  t.equal(C.inv_count(a, IRON), 150, "the queued delivery's 50 plates are back in A's chest")
  t.equal(pa and pa.inbound_drones, 0, "A has no drones reserved inbound")
  t.equal(pb and pb.inbound_drones, 0, "B has no drones reserved inbound")
  t.equal(animations(), 0, "no drone sprites are left behind")
  local area = { { -96, -96 }, { 96, 96 } }
  t.equal(C.spilled(t, IRON, nil, area), 0, "no plates were spilled")
  t.equal(C.spilled(t, DRONE, nil, area), 0, "no drones were spilled")
  return true
end)

steps.add("a delivery after the migration still lands", 1500, function(t, waited)
  -- (steps are polled every 5 ticks, so `waited` is never 0 after the first step)
  if not resent then
    resent = true
    t.equal(C.call(t, "send", unit_a, unit_b, IRON, 25), true, "a new delivery is queued after the migration")
    return false
  end
  C.set_power(t, a, 2000000)
  local done = C.call(t, "flights") == 0 and C.inv_count(b, IRON) == 75
  if not done and waited >= 1495 then
    local pa = C.pad(t, unit_a)
    t.log("still waiting: flights=" .. tostring(C.call(t, "flights")) .. " A queue=" .. tostring(pa and pa.queue)
      .. " A drones=" .. tostring(pa and pa.drones) .. " B iron=" .. C.inv_count(b, IRON))
  end
  return done
end)

return test
