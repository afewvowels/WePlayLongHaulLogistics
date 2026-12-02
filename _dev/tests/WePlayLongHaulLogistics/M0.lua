-- [M0] The mod loads with its settings. Run: ftest.py <mod> --test factorio-test/tests/WePlayLongHaulLogistics/ --milestone M0
-- Checks are tagged [M0] automatically. Don't edit this file to make a check pass. Fix the mod.
local C = require("common")
local DRONE = C.DRONE
local test = { ticks = 2 }

function test.setup(t)
  -- M0: the mod and its settings ---------------------------------------------------
  t.check(script.active_mods["WePlayLongHaulLogistics"] ~= nil, "[M0] the mod is loaded")
  t.check(script.active_mods["WePlayFlightLib"] ~= nil, "[M0] Flight Library is loaded as a dependency")
  local defaults = {
    ["wp-long-haul-fancy-flights"] = true, ["wp-long-haul-banking"] = true,
    ["wp-long-haul-traffic-pattern"] = true, ["wp-long-haul-show-map-drones"] = false,
    ["wp-long-haul-max-pads"] = 10,
  }
  for name, value in pairs(defaults) do
    local s = settings.global[name]
    t.equal(s and s.value, value, "[M0] map setting " .. name .. " default")
  end
end

return test
