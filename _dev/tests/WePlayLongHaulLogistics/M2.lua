-- [M2] Building, removing and registering pads. Run: ftest.py <mod> --test factorio-test/tests/WePlayLongHaulLogistics/ --milestone M2
-- Checks are tagged [M2] automatically. Don't edit this file to make a check pass. Fix the mod.
local C = require("common")
local test = { ticks = 12 }

local P = { east = { -40, 0 }, direct = { 0, 30 }, north = { 40, 0 } } -- where each pad goes (updated to where it lands)
local pads, units = {}, {}

local function has_script_wire(pad, connector_id, target)
  local c = pad.get_wire_connector(connector_id, false)
  if not c then return false end
  for _, conn in pairs(c.connections) do
    if conn.origin == defines.wire_origin.script and conn.target.owner == target then return true end
  end
  return false
end

-- Placers are swapped for a pad the moment they're built, so they can't go through t.place (it checks the new
-- entity is still valid). The real position is remembered: find_non_colliding_position may move it.
local function place_placer(t, name, dir)
  local pos = t.surface.find_non_colliding_position(C.PLACER, P[name], 40, 1) or P[name]
  P[name] = { x = pos.x, y = pos.y }
  -- create_entity returns nil when the mod swaps the placer out during raise_built: the tick-2 checks look
  -- for the pad that replaced it.
  t.surface.create_entity({ name = C.PLACER, position = pos, direction = dir, force = t.force, raise_built = true })
  t.log("built a " .. name .. " placer at " .. serpent.line(P[name]))
end

function test.setup(t)
  place_placer(t, "east", defines.direction.east)
  place_placer(t, "north", defines.direction.north)
  local direct = t.place(C.PAD, P.direct)
  if direct and direct.valid then
    pads.direct = direct
    P.direct = { x = direct.position.x, y = direct.position.y }
  end
end

test.at = {}

test.at[2] = function(t)
  t.equal(C.count_at(t, C.PLACER, P.east, 3), 0, "the placer is swapped out right away")
  pads.east = t.surface.find_entity("wp-long-haul-pad-east", P.east)
  pads.north = t.surface.find_entity("wp-long-haul-pad-north", P.north)
  t.check(pads.east ~= nil, "an east-facing placer becomes wp-long-haul-pad-east")
  t.check(pads.north ~= nil, "a north-facing placer becomes wp-long-haul-pad-north")
  for name, pad in pairs(pads) do units[name] = pad.unit_number end

  local info = C.pad(t, units.east)
  t.check(info ~= nil, "remote pad() knows the swapped-in pad")
  t.equal(info and info.direction, defines.direction.east, "pad() reports its direction")
  t.check(C.pad(t, units.direct) ~= nil, "a pad built directly (not from the placer) is registered too")
  t.equal(C.call(t, "pad_count", "player"), 3, "pad_count counts the three pads")

  if pads.east then
    local power = t.surface.find_entities_filtered({ name = "wp-long-haul-pad-power", position = P.east, radius = 1 })
    local signals = t.surface.find_entities_filtered({ name = "wp-long-haul-pad-signals", position = P.east, radius = 1 })
    t.equal(#power, 1, "one hidden power interface under the pad")
    t.equal(#signals, 1, "one hidden signal combinator under the pad")
    if signals[1] then
      t.check(not signals[1].destructible, "the signal combinator can't be destroyed")
      t.check(has_script_wire(pads.east, defines.wire_connector_id.circuit_red, signals[1])
        and has_script_wire(pads.east, defines.wire_connector_id.circuit_green, signals[1]),
        "red and green script wires join the pad to its signal combinator")
    end
  end

  -- Remove all three: mined by the player, destroyed, and removed by script.
  local player = t.player
  if pads.east and pads.east.valid and player and player.character then
    player.mine_entity(pads.east, true)
  else
    t.remove(pads.east)
  end
  if pads.north and pads.north.valid then pads.north.die() end
  t.remove(pads.direct)
end

test.at[6] = function(t)
  for name, pos in pairs(P) do
    t.check(units[name] and C.pad(t, units[name]) == nil, "removed pad '" .. name .. "' is forgotten")
    t.equal(C.count_at(t, "wp-long-haul-pad-power", pos, 1) + C.count_at(t, "wp-long-haul-pad-signals", pos, 1), 0,
      "removed pad '" .. name .. "' leaves no hidden helpers behind")
  end
  t.equal(C.call(t, "pad_count", "player"), 0, "pad_count is 0 after removing every pad")
end

return test
