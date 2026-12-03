-- [M7a] Pad panel: the panel and what it shows (issue #16, part of #8, scripts/gui.lua).
-- Checks are tagged [M7a] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- Runs the SPEC M7a test plan, with an inbound-flight fixture after row 5.
local C = require("common")
local DRONE = C.DRONE
local IRON = "iron-plate"
local WOOD = "wood"
local GUI = "wp_long_haul_panel"
local SPRITE = "item/" .. DRONE
local MJ = 1000000
local test = { ticks = 1500 }

local fp, fu = {}, {}

local function mk(t, k, name, pos)
  local e = t.surface.create_entity({ name = name, position = pos, force = t.force, raise_built = true })
  if e and e.valid then fp[k], fu[k] = e, e.unit_number end
  return e
end

-- put the player a few tiles clear of the entity (its GUI needs the player in reach)
local function near(t, e, dx)
  if not (e and e.valid) then return end
  local p = t.surface.find_non_colliding_position("character",
    { e.position.x + (dx or 5.5), e.position.y }, 3, 8)
  if p then t.player.teleport(p, t.surface) end
end

local function frame(t)
  local rel = t.player and t.player.gui.relative
  local f = rel and rel[GUI]
  if f and not f.valid then return nil end
  return f
end

-- the caption of a named label, but only if it is a localised-table caption
local function caption(f, name)
  local el = f and f[name]
  local c = el and el.caption
  return (type(c) == "table") and c or nil
end

local function slot(f, i)
  local flow = f and f.drone_slots
  return flow and flow["wp_drone_slot_" .. i]
end
local function shown(f, i)
  local b = slot(f, i)
  return (b and b.valid and b.visible) and true or false
end
local function number(f, i)
  local b = slot(f, i)
  return (b and b.valid and b.number) or 0
end
-- numeric caption argument: Factorio returns localised-name caption args as strings
local function numarg(c, i)
  return c and tonumber(c[i])
end
local function tooltip_key(f, name)
  local el = f and f[name]
  local tip = el and el.tooltip
  return (type(tip) == "table") and tip[1] or nil
end
local function show(f, name, c)
  if not c then return "no table caption on " .. name end
  local bits = {}
  for i = 1, 4 do if c[i] ~= nil then bits[#bits + 1] = tostring(c[i]) end end
  return "{" .. table.concat(bits, ", ") .. "}"
end

-- ---------------------------------------------------------------- rows 1-2 (fixed ticks)
local rows12_done = false

function test.setup(t)
  mk(t, "p1", C.PAD, { 40, 0 })
  mk(t, "p2", C.PAD, { 80, 0 })
  near(t, fp.p1)
  if fp.p1 then
    C.inv(fp.p1).insert({ name = DRONE, count = 13 })
    t.player.opened = fp.p1        -- drones in the chest and the open happen in the same tick
    local pad = C.pad(t, fu.p1)
    t.check(pad and pad.drones == 13 and C.inv_count(fp.p1, DRONE) == 0,
      "opening docks all 13 chest drones in the same tick")
  end
end

test.at = {}

test.at[2] = function(t)   -- row 1: 2 ticks after the open
  local f = frame(t)
  local anchor = f and f.anchor
  t.check(f and f.type == "frame" and anchor
    and anchor.gui == (defines.relative_gui_type.logistic_container_gui or defines.relative_gui_type.container_gui)
    and anchor.position == defines.relative_gui_position.right,
    "opening a pad builds the relative frame anchored to the right of the buffer chest GUI")
  local elements_ok = f and f.drone_slots and f.drone_slots.type == "flow"
  for _, name in ipairs({ "drone_label", "traffic_label", "power_label", "network_label", "role_label" }) do
    elements_ok = elements_ok and f[name] and f[name].type == "label"
  end
  for i = 1, 4 do
    local button = slot(f, i)
    elements_ok = elements_ok and button and button.type == "sprite-button"
      and button.style.name == "slot_button" and button.tags.wp_drone_slot == i
  end
  t.check(elements_ok and shown(f, 1) and shown(f, 2) and not shown(f, 3) and not shown(f, 4),
    "the panel has five labels and four styled, tagged sprite-buttons in a flow, with only slots 1–2 visible")
  local c = caption(f, "drone_label")
  t.check(c and c[1] == "wp-long-haul.drones-count" and numarg(c, 2) == 13 and numarg(c, 3) == 20,
    "opening docks the drones waiting in the chest first: drone_label caption is "
    .. "{\"wp-long-haul.drones-count\", 13, 20} (got " .. show(f, "drone_label", c) .. ")")
  local s1, s2 = slot(f, 1), slot(f, 2)
  t.check(number(f, 1) == 10 and number(f, 2) == 3
    and s1 and s1.sprite == SPRITE and s2 and s2.sprite == SPRITE,
    "13 docked drones fill the slots in order, 10 per slot: slot 1 shows 10 with the "
    .. SPRITE .. " sprite, slot 2 shows 3 (got " .. number(f, 1) .. " and "
    .. number(f, 2) .. ")")
end

test.at[3] = function(t)   -- close, so row 2 sends and opens fresh
  t.player.opened = nil
end

test.at[5] = function(t)   -- row 2: queue one unpowered delivery, then reopen
  if fp.p1 then
    C.inv(fp.p1).insert({ name = IRON, count = 50 })
    C.call(t, "send", fu.p1, fu.p2, IRON, 50)   -- P1 unpowered: the job stays queued
    C.set_power(t, fp.p1, 0.5 * MJ)
    near(t, fp.p1)
    t.player.opened = fp.p1
  end
end

test.at[7] = function(t)   -- row 2 checks, 2 ticks after the reopen
  local f = frame(t)
  local c = caption(f, "traffic_label")
  t.check(c and c[1] == "wp-long-haul.traffic" and numarg(c, 2) == 1 and numarg(c, 3) == 0,
    "the one job queued on the runway and no inbound drones read as traffic_label "
    .. "{\"wp-long-haul.traffic\", 1, 0} (got " .. show(f, "traffic_label", c) .. ")")
  c = caption(f, "drone_label")
  t.check(c and c[1] == "wp-long-haul.drones-count" and numarg(c, 2) == 12 and numarg(c, 3) == 20,
    "the send took one docked drone off P1: drone_label shows 12 of 20 (got "
    .. show(f, "drone_label", c) .. ")")
  c = caption(f, "power_label")
  t.check(c and c[1] == "wp-long-haul.power-low",
    "a buffer charged to 0.5 MJ cannot support a loaded launch, so power_label is "
    .. "{\"wp-long-haul.power-low\"} (got " .. show(f, "power_label", c) .. ")")
  c = caption(f, "role_label")
  t.check(c and c[1] == "wp-long-haul.role-outpost" and numarg(c, 2) == 2,
    "a pad that has never supplied is an outpost holding the reserve of 2: role_label is "
    .. "{\"wp-long-haul.role-outpost\", 2} (got " .. show(f, "role_label", c) .. ")")
  rows12_done = true
end

-- ---------------------------------------------------------------- rows 3-7 (step scheduler)
local steps = C.steps()
test.every_interval = 1
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

steps.add("rows 1-2 checked", 300, function(t) return rows12_done end)

-- Row 3: keep charging while the open panel refreshes.
local refresh_started
local drones_ok, power_ok, traffic_ok
steps.add("row 3: the open panel refreshes drones, power and traffic", 110, function(t)
  if not refresh_started then
    refresh_started = game.tick
    C.inv(fp.p1).insert({ name = DRONE, count = 5 })
  end
  C.set_power(t, fp.p1, 2 * MJ)
  local elapsed = game.tick - refresh_started
  local f = frame(t)
  local drones = caption(f, "drone_label")
  local power = caption(f, "power_label")
  local traffic = caption(f, "traffic_label")
  if elapsed <= 70 then
    drones_ok = drones_ok or (drones and drones[1] == "wp-long-haul.drones-count"
      and numarg(drones, 2) == 17 and numarg(drones, 3) == 20 and number(f, 2) == 7)
    power_ok = power_ok or (power and power[1] == "wp-long-haul.power-ok")
  end
  traffic_ok = traffic_ok or (traffic and traffic[1] == "wp-long-haul.traffic"
    and numarg(traffic, 2) == 0 and numarg(traffic, 3) == 0)
  if elapsed < 100 and not (drones_ok and power_ok and traffic_ok) then return false end
  t.check(drones_ok, "within 70 ticks the open panel shows 17 of 20 drones and 7 in slot 2")
  t.check(power_ok and traffic_ok,
    "charging to 2 MJ shows power-ok within 70 ticks and clears traffic to 0 queued and 0 inbound within 100 ticks")
  return true
end)

local researched_at
steps.add("row 4: drone slots follow the research tier", 80, function(t)
  if not researched_at then
    t.force.technologies["wp-long-haul-cargo-capacity-1"].researched = true
    researched_at = game.tick
  end
  local f = frame(t)
  local third = slot(f, 3)
  local slots_ok = shown(f, 1) and shown(f, 2) and shown(f, 3) and not shown(f, 4)
    and (third.sprite == nil or third.sprite == "") and (third.number == nil or third.number == 0)
  local drones = caption(f, "drone_label")
  local capacity_ok = drones and drones[1] == "wp-long-haul.drones-count"
    and numarg(drones, 2) == 17 and numarg(drones, 3) == 30
  if game.tick - researched_at < 70 and not (slots_ok and capacity_ok) then return false end
  t.check(slots_ok, "within 70 ticks tier 1 shows slots 1–3, with no sprite or number in slot 3, and hides slot 4")
  t.check(capacity_ok, "within 70 ticks the open panel shows 17 of 30 drones")
  return true
end)

local closing_frame, was_live
local closed_at
steps.add("row 5: closing the pad destroys the panel", 15, function(t)
  if not closed_at then
    closing_frame = frame(t)
    was_live = closing_frame and closing_frame.valid
    t.player.opened = nil
    closed_at = game.tick
    return false
  end
  if game.tick - closed_at < 2 then return false end
  t.check(was_live and not closing_frame.valid and frame(t) == nil,
    "closing destroys the previously live frame and removes it from the relative GUI")
  return true
end)

-- Wait for P1's flight to finish so flights() can identify the fixture's launch.
local inbound_sent, inbound_opened_at
steps.add("a launched delivery appears as one inbound drone", 650, function(t)
  if not fp.p5 then
    if C.call(t, "flights") ~= 0 then return false end
    mk(t, "p5", C.PAD, { -80, 0 })
    mk(t, "p6", C.PAD, { -80, 80 })
    local inventory = C.inv(fp.p5)
    inventory.insert({ name = DRONE, count = 1 })
    inventory.insert({ name = IRON, count = 10 })
    return false
  end
  if not inbound_sent then
    local p5 = C.pad(t, fu.p5)
    if not (p5 and p5.drones == 1) then return false end
    inbound_sent = C.call(t, "send", fu.p5, fu.p6, IRON, 10)
  end
  if not inbound_opened_at then
    C.set_power(t, fp.p5, 2 * MJ)
    if (C.call(t, "flights") or 0) < 1 then return false end
    near(t, fp.p6)
    t.player.opened = fp.p6
    inbound_opened_at = game.tick
    return false
  end
  if game.tick - inbound_opened_at < 2 then return false end
  local traffic = caption(frame(t), "traffic_label")
  t.check(traffic and traffic[1] == "wp-long-haul.traffic"
    and numarg(traffic, 2) == 0 and numarg(traffic, 3) == 1,
    "P6 displays 0 queued and 1 inbound while P5's delivery is in flight")
  t.player.opened = nil
  return true
end)

-- row 6a: P3 supplies Q3, becoming a hub; it sits far from any roboport
local r6 = { built = false, dispatched_at = nil }
steps.add("row 6a: a supplier hub outside a network", 150, function(t, waited)
  if not r6.built then
    mk(t, "p3", C.PAD, { -40, 40 })
    mk(t, "q3", C.PAD, { -40, 50 })
    mk(t, "robo", "roboport", { -34, -40 })
    if fp.robo then fp.robo.energy = 10 * MJ end
    if fp.p3 then
      C.inv(fp.p3).insert({ name = WOOD, count = 10 })
      C.inv(fp.p3).insert({ name = DRONE, count = 1 })
    end
    if fp.q3 then C.request(fp.q3, { [WOOD] = 10 }) end
    r6.built = true
    return false
  end
  if not r6.dispatched_at then
    local p3 = C.pad(t, fu.p3)
    -- dispatch only uses DOCKED drones: the automatic 60-tick pass may have already
    -- queued the job before this poll sees drones == 1; queue > 0 says the same thing.
    if p3 and (p3.drones == 1 or p3.queue > 0) then
      C.call(t, "dispatch")
      near(t, fp.p3)
      t.player.opened = fp.p3
      r6.dispatched_at = game.tick
    end
    return false
  end
  if game.tick - r6.dispatched_at < 2 then return false end
  local f = frame(t)
  local role = caption(f, "role_label")
  local net = caption(f, "network_label")
  local role_ok = role and role[1] == "wp-long-haul.role-hub"
  local net_ok = net and net[1] == "wp-long-haul.network-out"
    and tooltip_key(f, "network_label") == "wp-long-haul.network-out-tooltip"
  if (role_ok and net_ok) or game.tick - r6.dispatched_at > 90 then
    t.check(role_ok,
      "P3 just queued a supply delivery to Q3, so role_label is "
      .. "{\"wp-long-haul.role-hub\"} (got " .. show(f, "role_label", role) .. ")")
    t.check(net_ok,
      "P3 is outside every robot network, so network_label is "
      .. "{\"wp-long-haul.network-out\"} with tooltip network-out-tooltip (got "
      .. show(f, "network_label", net) .. ", tooltip "
      .. tostring(tooltip_key(f, "network_label")) .. ")")
    return true
  end
  return false
end)

-- row 6b: P4 next to a roboport reads as network-in
local r6b = { built = false, opened_at = nil }
steps.add("row 6b: a pad inside a robot network", 150, function(t, waited)
  if not r6b.built then
    mk(t, "p4", C.PAD, { -40, -40 })
    t.player.opened = nil
    r6b.built = true
    r6b.closed_at = game.tick
    return false
  end
  if not r6b.opened_at then
    if game.tick - r6b.closed_at < 2 then return false end
    near(t, fp.p4, -5.5)
    t.player.opened = fp.p4
    r6b.opened_at = game.tick
    return false
  end
  if game.tick - r6b.opened_at < 2 then return false end
  local f = frame(t)
  local net = caption(f, "network_label")
  local ok = net and net[1] == "wp-long-haul.network-in"
    and tooltip_key(f, "network_label") == "wp-long-haul.network-in-tooltip"
  if ok or game.tick - r6b.opened_at > 90 then
    t.check(ok,
      "P4 sits inside the roboport at (-34, -40), so its panel's network_label is "
      .. "{\"wp-long-haul.network-in\"} with tooltip network-in-tooltip (got "
      .. show(f, "network_label", net) .. ", tooltip "
      .. tostring(tooltip_key(f, "network_label")) .. ")")
    return true
  end
  return false
end)

-- row 7: any other entity's GUI builds nothing
local r7 = { built = false, opened_at = nil }
steps.add("row 7: a wooden chest gets no panel", 60, function(t, waited)
  if not r7.built then
    t.player.opened = nil
    mk(t, "chest", "wooden-chest", { 0, -40 })
    r7.built = true
    return false
  end
  if not r7.opened_at then
    near(t, fp.chest, 3.5)
    t.player.opened = fp.chest
    r7.opened_at = game.tick
    return false
  end
  if game.tick - r7.opened_at < 2 then return false end
  local o = t.player.opened
  local open_ok = o and o.valid and o.unit_number == fu.chest
  t.check(open_ok and frame(t) == nil,
    "opening an entity that is not a pad builds nothing: the chest's own GUI is open "
    .. "(player.opened is the chest) and no " .. GUI .. " frame exists")
  return true
end)

return test
