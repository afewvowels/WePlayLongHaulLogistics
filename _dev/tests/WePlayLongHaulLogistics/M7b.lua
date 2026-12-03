-- [M7b] Pad panel: the panel's controls (issue #17, part of #8, scripts/gui.lua).
-- Checks are tagged [M7b] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- Runs the SPEC M7b test plan, rows 1-4. The four click/type handlers (on_gui_text_changed,
-- on_gui_switch_state_changed, on_gui_checked_state_changed, on_gui_elem_changed, on_gui_click)
-- need real input, so per D4 they are covered by review + the desktop checks listed in the reply,
-- not here. Only the built panel's state is verified: values, types, tags, enabled flags.
local C = require("common")
local GUI = "wp_long_haul_panel"
-- the four statistics in panel order, with the virtual signal a new pad defaults each to
local DEFAULTS = {
  { stat = "available", signal = "wp-long-haul-drones-available" },
  { stat = "at_pad",    signal = "wp-long-haul-drones-total" },
  { stat = "inbound",   signal = "wp-long-haul-drones-inbound" },
  { stat = "network",   signal = "wp-long-haul-network-drones" },
}
local test = { ticks = 300 }

local fp, fu = {}, {}

local function mk(t, k, pos)
  local e = t.surface.create_entity({ name = C.PAD, position = pos, force = t.force, raise_built = true })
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

-- named element anywhere in the frame (the priority field may sit inside a row flow)
local function find_el(parent, name)
  if not parent then return nil end
  if parent.name == name then return parent end
  for _, c in ipairs(parent.children or {}) do
    local r = find_el(c, name)
    if r then return r end
  end
  return nil
end

-- the choose-elem-buttons inside wp_stats, in table order
local function stat_buttons(f)
  local list = {}
  local tb = f and find_el(f, "wp_stats")
  if not tb or tb.type ~= "table" then return list end
  for _, child in ipairs(tb.children or {}) do
    if child.type == "choose-elem-button" then list[#list + 1] = child end
  end
  return list
end

local function describe(buttons)
  local values, stats, enabled = {}, {}, 0
  for i, b in ipairs(buttons) do
    local v = b.elem_value
    values[i] = ((v and v.type) or "-") .. "/" .. ((v and v.name) or "-")
    stats[i] = (b.tags and b.tags.wp_stat) or "-"
    if b.enabled then enabled = enabled + 1 end
  end
  return #buttons .. " buttons (" .. enabled .. " enabled): tags ["
    .. table.concat(stats, ", ") .. "] values [" .. table.concat(values, ", ") .. "]"
end

-- ---------------------------------------------------------------- row 1
function test.setup(t)
  mk(t, "p1", { 40, 0 })
  mk(t, "p2", { -40, 0 })
  near(t, fp.p1)
  if fp.p1 then t.player.opened = fp.p1 end
end

test.at = {}

test.at[2] = function(t)   -- row 1, 2 ticks after the open: a new pad shows the defaults
  local f = frame(t)
  local prio = find_el(f, "wp_priority")
  t.check(prio and prio.text == "50",
    "a new pad's panel shows the default priority: wp_priority.text is \"50\" (got "
    .. (prio and ("\"" .. tostring(prio.text) .. "\"") or "no wp_priority field") .. ")")
  local sw = find_el(f, "wp_fill_switch")
  t.check(sw and sw.type == "switch" and sw.switch_state == "left",
    "a new pad spreads, so the fill switch shows left (spread) (got "
    .. (sw and (sw.type .. " state " .. tostring(sw.switch_state)) or "no wp_fill_switch") .. ")")
  local cb = find_el(f, "wp_read_stats")
  t.check(cb and cb.type == "checkbox" and cb.state == true,
    "a new pad reads its statistics: wp_read_stats.state is true (got "
    .. (cb and tostring(cb.state) or "no wp_read_stats") .. ")")
  local stats = find_el(f, "wp_stats")
  local columns = stats and stats.type == "table" and stats.column_count
  local child_types = {}
  local layout_ok = columns == 2 and #stats.children == 8
  if stats then
    for i, child in ipairs(stats.children) do
      child_types[i] = child.type
      local expected = i % 2 == 1 and "label" or "choose-elem-button"
      layout_ok = layout_ok and child.type == expected
    end
  end
  t.check(layout_ok,
    "wp_stats has two columns and four alternating label and signal picker pairs (got "
    .. tostring(columns or "no table") .. " columns, child types ["
    .. table.concat(child_types, ", ") .. "])")
  local buttons = stat_buttons(f)
  local ok = #buttons == 4
  for i, d in ipairs(DEFAULTS) do
    local b = buttons[i]
    local v = b and b.elem_value
    ok = ok and b ~= nil and b.enabled and b.elem_type == "signal"
      and v and v.type == "virtual" and v.name == d.signal and b.tags ~= nil and b.tags.wp_stat == d.stat
  end
  t.check(ok,
    "wp_stats holds exactly 4 enabled signal pickers tagged available, at_pad, inbound, network "
    .. "in that order, showing the four default virtual wp-long-haul drone signals (got "
    .. describe(buttons) .. ")")
end

-- ---------------------------------------------------------------- row 2
test.at[3] = function(t)   -- close P1 so row 2 opens P2 fresh
  t.player.opened = nil
end

test.at[5] = function(t)
  if not fp.p2 then return end
  C.call(t, "set_priority", fu.p2, 200)
  C.call(t, "set_fill", fu.p2, true)
  near(t, fp.p2)
  t.player.opened = fp.p2
end

test.at[7] = function(t)   -- row 2, 2 ticks after the open: the controls mirror the pad
  local f = frame(t)
  local prio = find_el(f, "wp_priority")
  t.check(prio and prio.text == "200",
    "the panel shows the pad's current priority set with remote set_priority(200): "
    .. "wp_priority.text is \"200\" (got "
    .. (prio and ("\"" .. tostring(prio.text) .. "\"") or "no wp_priority field") .. ")")
  local sw = find_el(f, "wp_fill_switch")
  t.check(sw and sw.switch_state == "right",
    "remote set_fill(true) puts the fill switch on the right (fill) (got "
    .. (sw and tostring(sw.switch_state) or "no wp_fill_switch") .. ")")
end

-- ---------------------------------------------------------------- rows 3-4
test.at[8] = function(t)
  t.player.opened = nil
end

test.at[10] = function(t)
  t.check(frame(t) == nil, "closing the panel removes wp_long_haul_panel before the pad is changed")
  if fp.p2 then
    C.call(t, "set_priority", fu.p2, 7)
    C.call(t, "set_fill", fu.p2, false)
  end
end

test.at[11] = function(t)
  if fp.p2 then t.player.opened = fp.p2 end
end

test.at[13] = function(t)  -- row 3, 2 ticks after the reopen + row 4
  local f = frame(t)
  local prio = find_el(f, "wp_priority")
  t.check(prio and prio.text == "7",
    "reopening the panel shows the change made while it was closed: "
    .. "wp_priority.text is \"7\" (got "
    .. (prio and ("\"" .. tostring(prio.text) .. "\"") or "no wp_priority field") .. ")")
  local sw = find_el(f, "wp_fill_switch")
  t.check(sw and sw.switch_state == "left",
    "reopening shows the fill switch back on the left after set_fill(false) while closed (got "
    .. (sw and tostring(sw.switch_state) or "no wp_fill_switch") .. ")")
  t.check(prio and prio.type == "textfield" and prio.numeric == true
    and prio.allow_decimal == false and prio.allow_negative == false,
    "the priority field only accepts whole positive numbers: it is a textfield with "
    .. "numeric true, allow_decimal false, allow_negative false (got "
    .. (prio and (prio.type .. " numeric=" .. tostring(prio.numeric)
        .. " decimal=" .. tostring(prio.allow_decimal)
        .. " negative=" .. tostring(prio.allow_negative)) or "no wp_priority field") .. ")")
end

return test
