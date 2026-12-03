-- M9b polish, SPEC rows 1–3. One drone delivers 50 iron plates from A to B.
-- DESKTOP CHECK: Toggle the map-dot setting on and off during a flight.
-- Factorio restricts setting writes to the owning player or mod.
-- SPEC assigns configuration-change checks to review and desktop testing.

local C = require("common")
local test = { ticks = 2600 }
local steps = C.steps()

local MOD = "WePlayLongHaulLogistics"
local ICON = "item/iron-plate"
local a, b, unit_a, unit_b
local sent = false
local chart_baseline, alt_baseline = 0, 0
local existing_dots = {}
local cargo_icon, first_position

local function item_sprite(o)
  return o.type == "sprite" and o.sprite == ICON
end

local function chart_sprite(o)
  return o.type == "sprite" and o.render_mode == "chart"
end

local function position(o)
  local target = o.target
  return target.entity and target.entity.position or target.position
end

local function flight_state(flights)
  return " (flights=" .. tostring(flights)
    .. (flights == 1 and ")" or ", expected one drone in the air)")
end

function test.setup(t)
  a, unit_a = C.place_pad(t, { -60, 0 })
  b, unit_b = C.place_pad(t, { 60, 0 })
  if a then
    C.inv(a).insert({ name = C.DRONE, count = 1 })
    C.inv(a).insert({ name = C.IRON, count = 50 })
  end

  t.equal(settings.global["wp-long-haul-show-map-drones"].value, false,
    "the map-dot setting starts at its default false")
  for _, o in pairs(rendering.get_all_objects(MOD)) do
    if o.valid then
      if chart_sprite(o) then
        chart_baseline = chart_baseline + 1
        existing_dots[o.id] = true
      end
      if o.only_in_alt_mode == true then alt_baseline = alt_baseline + 1 end
    end
  end
end

steps.add("the loaded drone is docked at pad A", 240, function(t)
  local pad = C.pad(t, unit_a)
  return pad and pad.drones == 1
end)

steps.add("the loaded delivery takes off", 600, function(t)
  if not sent then
    sent = C.call(t, "send", unit_a, unit_b, C.IRON, 50) == true
  end
  C.set_power(t, a, 2000000)
  return C.call(t, "flights") == 1
end)

-- Row 1: the cargo icon and its background are visible only in alt mode.
steps.add("the airborne drone carries an alt-mode cargo icon", 60, function(t)
  local flights = C.call(t, "flights")
  local alt_count = 0
  if flights == 1 then
    for _, o in pairs(rendering.get_all_objects(MOD)) do
      if o.valid and o.only_in_alt_mode == true then
        alt_count = alt_count + 1
        if item_sprite(o) then cargo_icon = o end
      end
    end
    if cargo_icon then first_position = position(cargo_icon) end
  end
  t.check(flights == 1 and cargo_icon ~= nil,
    "the loaded drone carries an alt-mode iron-plate sprite" .. flight_state(flights))
  t.check(flights == 1 and cargo_icon ~= nil and alt_count - alt_baseline >= 2,
    "the cargo sprite has an additional alt-mode render object"
      .. flight_state(flights) .. ", added alt-mode objects=" .. (alt_count - alt_baseline))
  return true
end)

steps.add("the same cargo sprite moves at least two tiles in flight", 120, function(t, waited)
  local flights = C.call(t, "flights")
  local moved = false
  if flights == 1 and cargo_icon and cargo_icon.valid and first_position then
    local current = position(cargo_icon)
    if current then
      local dx = current.x - first_position.x
      local dy = current.y - first_position.y
      moved = dx * dx + dy * dy >= 4
    end
  end
  if moved or flights ~= 1 or not first_position or not cargo_icon.valid or waited >= 120 then
    t.check(flights == 1 and moved,
      "the original cargo sprite moves at least two tiles in flight" .. flight_state(flights))
    return true
  end
  return false
end)

-- Row 2: the default setting keeps the new chart sprite hidden.
steps.add("the airborne drone has one hidden map dot", 60, function(t)
  local flights = C.call(t, "flights")
  local total, visible_new = 0, 0
  if flights == 1 then
    for _, o in pairs(rendering.get_all_objects(MOD)) do
      if o.valid and chart_sprite(o) then
        total = total + 1
        if not existing_dots[o.id] and o.visible then visible_new = visible_new + 1 end
      end
    end
  end
  local added = total - chart_baseline
  t.equal(flights == 1 and added or nil, 1,
    "the airborne drone adds exactly one chart sprite" .. flight_state(flights))
  t.check(flights == 1 and added == 1 and visible_new == 0,
    "the new map dot is hidden at the default setting"
      .. flight_state(flights) .. ", new visible dots=" .. visible_new)
  return true
end)

steps.add("the drone lands at pad B with 50 iron plates", 1500, function(t)
  return C.call(t, "flights") == 0 and C.inv_count(b, C.IRON) == 50
end)

-- Row 3: both cargo render objects are cleaned up after landing.
steps.add("the cargo icon and background are gone after landing", 60, function(t, waited)
  if waited < 2 then return false end
  local landed = C.call(t, "flights") == 0 and C.inv_count(b, C.IRON) == 50
  local icons, alt_count = 0, 0
  for _, o in pairs(rendering.get_all_objects(MOD)) do
    if o.valid then
      if item_sprite(o) then icons = icons + 1 end
      if o.only_in_alt_mode == true then alt_count = alt_count + 1 end
    end
  end
  t.check(landed and cargo_icon ~= nil and icons == 0,
    "the in-flight iron-plate sprite is gone after delivery"
      .. " (landed=" .. tostring(landed) .. ", sprites left=" .. icons .. ")")
  t.equal(landed and alt_count or nil, alt_baseline,
    "the alt-mode render count returns to its baseline after delivery")
  return true
end)

test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

return test
