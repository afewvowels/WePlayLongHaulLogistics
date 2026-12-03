-- [M1] Prototypes. Run: ftest.py <mod> --test factorio-test/tests/WePlayLongHaulLogistics/ --milestone M1
-- Checks are tagged [M1] automatically. Don't edit this file to make a check pass. Fix the mod.
local C = require("common")
local DRONE = C.DRONE
local test = { ticks = 2 }

local function proto_check(t, kind, name, fn)
  local p = prototypes[kind][name]
  if not t.check(p ~= nil, kind .. " '" .. name .. "' exists") then return end
  if fn then fn(p) end
end

function test.setup(t)
  -- M1: prototypes -------------------------------------------------------------------
  proto_check(t, "entity", "wp-long-haul-pad-placer", function(p)
    t.equal(p.type, "simple-entity-with-owner", "[M1] placer type")
    t.equal(p.get_max_health(), 500, "[M1] placer health")
    t.check(p.mineable_properties.products and p.mineable_properties.products[1]
      and p.mineable_properties.products[1].name == "wp-long-haul-pad", "[M1] placer mines into the pad item")
  end)
  for _, dir in pairs({ "north", "east", "south", "west" }) do
    proto_check(t, "entity", "wp-long-haul-pad-" .. dir, function(p)
      t.equal(p.type, "logistic-container", "[M1] pad-" .. dir .. " type")
      t.equal(p.logistic_mode, "buffer", "[M1] pad-" .. dir .. " is a buffer chest")
      t.equal(p.get_inventory_size(defines.inventory.chest), 80, "[M1] pad-" .. dir .. " has 80 slots")
      t.equal(p.get_max_health(), 500, "[M1] pad-" .. dir .. " health")
    end)
  end
  proto_check(t, "item", "wp-long-haul-pad", function(p)
    t.equal(p.place_result and p.place_result.name, "wp-long-haul-pad-placer", "[M1] pad item places the placer")
    t.equal(p.stack_size, 10, "[M1] pad item stack size")
  end)
  proto_check(t, "item", DRONE, function(p) t.equal(p.stack_size, 10, "[M1] drone stack size") end)
  local recipes = {
    ["wp-long-haul-pad"] = { accumulator = 1, ["electric-engine-unit"] = 10, ["steel-plate"] = 20,
                             ["advanced-circuit"] = 10, concrete = 20 },
    [DRONE] = { ["flying-robot-frame"] = 1, ["electric-engine-unit"] = 2, ["steel-plate"] = 5, ["advanced-circuit"] = 5 },
  }
  for name, want in pairs(recipes) do
    proto_check(t, "recipe", name, function(p)
      local got = {}
      for _, ing in pairs(p.ingredients) do got[ing.name] = ing.amount end
      t.equal(serpent.line(got, { comment = false, sortkeys = true }),
        serpent.line(want, { comment = false, sortkeys = true }), "[M1] recipe " .. name .. " ingredients")
      t.equal(p.energy, 10, "[M1] recipe " .. name .. " takes 10 s")
      t.check(not t.force.recipes[name].enabled, "[M1] recipe " .. name .. " starts locked")
    end)
  end
  for _, pair in pairs({ { "wp-long-haul-rotate", "rotate" }, { "wp-long-haul-reverse-rotate", "reverse-rotate" } }) do
    proto_check(t, "custom_input", pair[1], function(p)
      t.equal(p.linked_game_control, pair[2], "[M1] " .. pair[1] .. " is linked to " .. pair[2])
    end)
  end
  for _, s in pairs({ "wp-long-haul-drone-launch", "wp-long-haul-drone-flying" }) do
    t.check(helpers.is_valid_sound_path(s), "[M1] sound " .. s .. " exists")
  end
  proto_check(t, "entity", "wp-long-haul-pad-power", function(p)
    t.equal(p.type, "electric-energy-interface", "[M1] pad-power type")
  end)
  proto_check(t, "entity", "wp-long-haul-pad-signals", function(p)
    t.equal(p.type, "constant-combinator", "[M1] pad-signals type")
  end)
  for _, s in pairs({ "wp-long-haul-drones-available", "wp-long-haul-drones-total",
                      "wp-long-haul-drones-inbound", "wp-long-haul-network-drones" }) do
    proto_check(t, "virtual_signal", s)
  end
  local techs = {
    ["wp-long-haul-logistics"] = { count = 150, prereqs = { "concrete", "electric-energy-accumulators", "robotics" } },
    ["wp-long-haul-cargo-capacity-1"] = { count = 300, prereqs = { "wp-long-haul-logistics" }, upgrade = true },
    ["wp-long-haul-cargo-capacity-2"] = { count = 500, upgrade = true,
                                          prereqs = { "production-science-pack", "wp-long-haul-cargo-capacity-1" } },
  }
  for name, want in pairs(techs) do
    proto_check(t, "technology", name, function(p)
      local pre = {}
      for n in pairs(p.prerequisites) do pre[#pre + 1] = n end
      table.sort(pre)
      t.equal(table.concat(pre, ","), table.concat(want.prereqs, ","), "[M1] tech " .. name .. " prerequisites")
      t.equal(p.research_unit_count, want.count, "[M1] tech " .. name .. " cost")
      if want.upgrade then t.check(p.upgrade, "[M1] tech " .. name .. " is an upgrade tech") end
    end)
  end
  local logistics = prototypes.technology["wp-long-haul-logistics"]
  if logistics then
    local unlocks = {}
    for _, e in pairs(logistics.effects) do if e.type == "unlock-recipe" then unlocks[e.recipe] = true end end
    t.check(unlocks["wp-long-haul-pad"] and unlocks[DRONE], "[M1] Long haul logistics unlocks both recipes")
  end
  t.check(prototypes.mod_data["wp-long-haul"] ~= nil, "[M1] graphics.lua is required (mod-data wp-long-haul exists)")
end

return test
