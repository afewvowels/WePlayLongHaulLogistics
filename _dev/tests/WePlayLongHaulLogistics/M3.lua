-- [M3] Drone slots and research tiers. Run: ftest.py <mod> --test factorio-test/tests/WePlayLongHaulLogistics/ --milestone M3
-- Checks are tagged [M3] automatically. Don't edit this file to make a check pass. Fix the mod.
local C = require("common")
local DRONE = C.DRONE
local test = { ticks = 360 }

local P = { east = { -40, 0 }, direct = { 0, 30 }, north = { 40, 0 } }
local pads, units = {}, {}

function test.setup(t)
  for name, pos in pairs(P) do
    local pad, unit = C.place_pad(t, pos)
    pads[name], units[name] = pad, unit
    if pad then P[name] = { x = pad.position.x, y = pad.position.y } end
  end
  if pads.east then C.inv(pads.east).insert({ name = DRONE, count = 25 }) end
  if pads.north then C.inv(pads.north).insert({ name = DRONE, count = 7 }) end
  if pads.direct then
    C.request(pads.direct, { [DRONE] = 10 })
    local f = pads.direct.get_logistic_sections().get_section(1).filters[1]
    t.check(f and f.value and f.value.name == DRONE, "test setup: a drone request is set on a pad")
  end
end

test.at = {}

test.at[65] = function(t)
  local info = C.pad(t, units.east)
  t.equal(info and info.capacity, 20, "capacity is 20 drones with no capacity research")
  t.equal(info and info.payload, 100000, "payload is 100 kg (in grams) with no capacity research")
  t.equal(info and info.drones, 20, "20 of 25 drones put in the inventory dock")
  t.equal(C.inv_count(pads.east, DRONE), 5, "the 5 drones over capacity stay in the inventory")
  local north = C.pad(t, units.north)
  t.equal(north and north.drones, 7, "7 drones dock in the other pad")
  local tech = t.force.technologies["wp-long-haul-cargo-capacity-1"]
  if tech then tech.researched = true end
end

test.at[130] = function(t)
  local info = C.pad(t, units.east)
  t.equal(info and info.capacity, 30, "capacity rises to 30 after Cargo capacity 1")
  t.equal(info and info.payload, 250000, "payload rises to 250 kg after Cargo capacity 1")
  t.equal(info and info.drones, 25, "the leftover drones dock once there's room")
  t.equal(C.inv_count(pads.east, DRONE), 0, "no drones left in the inventory")
end

test.at[330] = function(t)
  -- v1 strips drone requests every 300 ticks, so look after one full sweep
  local requested = false
  local point = pads.direct and pads.direct.valid and pads.direct.get_requester_point()
  for _, f in pairs(point and point.filters or {}) do
    if f.name == DRONE and (f.count or 0) > 0 then requested = true end
  end
  t.check(not requested, "drone requests are removed from pads")
end

test.at[335] = function(t)
  -- Mining hands docked drones back (needs a player with a character); a pad that dies spills them.
  local player = t.player
  if pads.east and pads.east.valid and player and player.character then
    local before = player.get_item_count(DRONE)
    player.mine_entity(pads.east, true)
    t.equal(player.get_item_count(DRONE) - before, 25, "mining a pad gives its 25 docked drones back")
  else
    t.log("no player character: mining check skipped")
  end
  if pads.north and pads.north.valid then pads.north.die() end
end

test.at[339] = function(t)
  t.equal(C.spilled(t, DRONE, P.north, 8), 7, "a destroyed pad spills its 7 docked drones")
end

return test
