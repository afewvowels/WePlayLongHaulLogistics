-- WePlay: Long Haul Logistics Drones (v2) — M7a + M7b (issue #8: #16, #17).
-- M7b adds the controls below the slots: a priority textfield, a fill/spread switch,
-- a read-stats checkbox over the 2-column stats table of signal pickers, and taking
-- a slot's drones by clicking it. The click/type handlers (on_gui_text_changed,
-- on_gui_switch_state_changed, on_gui_checked_state_changed, on_gui_elem_changed,
-- on_gui_click) run in the desktop game, not in headless tests (D4), so they are
-- written to v1's behaviour and verified by review.
-- The pad panel's display half: opening a registered pad docks any drones waiting in
-- its chest right away (M3's rule, applied now instead of at the next bookkeeping
-- pass), builds the `wp_long_haul_panel` frame in player.gui.relative anchored to the
-- right of the buffer chest's own GUI, and records storage.open[player_index]. While a
-- panel is open its labels and drone slots refresh every 30 ticks (control.lua routes
-- the existing bookkeeping pass here); closing destroys the frame. Opening any other
-- entity builds nothing.
-- SPEC rule 7: this module never registers events; control.lua routes them here.
-- All state lives in storage (storage.open); ported from v1's GUI section
-- (build_gui/refresh_gui/destroy_gui and the input handlers).

local C = require("scripts.constants")
local pads = require("scripts.pads")
local docking = require("scripts.docking")
local flights = require("scripts.flights")
local rebalancing = require("scripts.rebalancing")

local gui = {}

local GUI = "wp_long_haul_panel"

-- SPEC M7a: logistic_container_gui where it exists (v1 used this exact expression);
-- 2.1.25 has only container_gui, which is the buffer chest's own GUI type.
local ANCHOR_GUI = defines.relative_gui_type.logistic_container_gui
  or defines.relative_gui_type.container_gui

-- Build / destroy -------------------------------------------------------------------

local function destroy(player)
  local frame = player.gui.relative[GUI]
  if frame then frame.destroy() end
  storage.open[player.index] = nil
end

local function build(player, data)
  destroy(player)
  local frame = player.gui.relative.add({
    type = "frame",
    name = GUI,
    caption = { "wp-long-haul.panel-title" },
    direction = "vertical",
    anchor = {
      gui = ANCHOR_GUI,
      position = defines.relative_gui_position.right,
      -- R81: anchor only to the four pad prototypes, so even a frame that is briefly
      -- stale (up to the next refresh pass, R75) can never show next to a wooden chest.
      names = C.PAD_NAMES,
    },
  })

  frame.add({ type = "label", name = "drone_label", style = "caption_label" })
  frame.add({ type = "label", name = "traffic_label" })
  frame.add({ type = "label", name = "power_label" })
  frame.add({ type = "label", name = "network_label" })
  local role = frame.add({ type = "label", name = "role_label", tooltip = { "wp-long-haul.role-tooltip" } })
  role.style.single_line = false
  role.style.maximal_width = 220
  local slots = frame.add({ type = "flow", name = "drone_slots", direction = "horizontal" })
  for i = 1, C.MAX_SLOTS do
    slots.add({
      type = "sprite-button",
      name = "wp_drone_slot_" .. i,
      style = "slot_button",
      tooltip = { "wp-long-haul.drone-slot-tooltip" },
      tags = { wp_drone_slot = i },
    })
  end

  -- M7b controls, below the slots (v1 build_gui's control rows). The values come from
  -- the pad record, so a rebuild after a remote set_priority/set_fill shows the truth;
  -- the input handlers below write back to the same record.
  local priority_row = frame.add({ type = "flow", direction = "horizontal" })
  priority_row.style.vertical_align = "center"
  priority_row.add({
    type = "label",
    caption = { "wp-long-haul.priority" },
    tooltip = { "wp-long-haul.priority-tooltip" },
  })
  local priority = priority_row.add({
    type = "textfield",
    name = "wp_priority",
    text = tostring(data.priority or C.DEFAULT_PRIORITY),
    numeric = true,          -- SPEC M7b: whole positive numbers only
    allow_decimal = false,
    allow_negative = false,
    tooltip = { "wp-long-haul.priority-tooltip" },
  })
  priority.style.width = 60

  frame.add({ type = "line" })
  frame.add({
    type = "switch",
    name = "wp_fill_switch",
    switch_state = data.fill and "right" or "left", -- left = spread, right = fill
    left_label_caption = { "wp-long-haul.spread" },
    left_label_tooltip = { "wp-long-haul.spread-tooltip" },
    right_label_caption = { "wp-long-haul.fill" },
    right_label_tooltip = { "wp-long-haul.fill-tooltip" },
  })
  frame.add({ type = "line" })
  frame.add({
    type = "checkbox",
    name = "wp_read_stats",
    caption = { "wp-long-haul.read-stats" },
    state = data.read_stats ~= false, -- pads default to reading their statistics
  }).style.font = "default-bold"
  local stats = frame.add({ type = "table", name = "wp_stats", column_count = 2 })
  stats.style.horizontal_spacing = 12
  for _, stat in ipairs(C.STATS) do
    local label = stats.add({ type = "label", caption = { "wp-long-haul.stat-" .. stat } })
    label.style.width = 170
    local picker = stats.add({
      type = "choose-elem-button",
      elem_type = "signal",
      tags = { wp_stat = stat },
      enabled = data.read_stats ~= false, -- pickers live only while read_stats is on
    })
    local signal = data.stat_signals and data.stat_signals[stat]
    if signal and signal.name then
      picker.elem_value = { type = signal.type or "item", name = signal.name }
    end
  end

  storage.open[player.index] = data.id
  gui.refresh(player)
end

-- Refresh -----------------------------------------------------------------------------
-- v1's refresh_gui: every caption is read live from storage + the pad's helpers, so a
-- panel that stayed open across launches, research or a supply pass re-reads the truth
-- each pass instead of patching counters.

function gui.refresh(player)
  local frame = player.gui.relative[GUI]
  local id = storage.open[player.index]
  if not frame or not id then
    -- frame and entry must live and die together (R75): a missing frame means the
    -- engine closed the panel without our help; a missing entry means nothing owns
    -- this frame, so drop both.
    destroy(player)
    return
  end
  local data = storage.pads[id]
  if not (data and data.entity and data.entity.valid) then
    -- the pad left the map by a route that raised no close event: drop the dead panel
    destroy(player)
    return
  end
  if player.opened ~= data.entity then
    -- R75: on_gui_closed is NOT raised when the engine closes the GUI on death,
    -- disconnect or a controller switch. Without this check the entry (and its frame,
    -- which would then anchor to every later chest GUI) survives forever, and
    -- rotate_pad would force this pad open on a player who closed it.
    destroy(player)
    return
  end

  local force = data.entity.force
  frame.drone_label.caption = { "wp-long-haul.drones-count", data.drones, docking.capacity_for(force) }
  frame.traffic_label.caption = { "wp-long-haul.traffic", #data.queue, data.inbound_drones }
  frame.power_label.caption = flights.is_powered(data)
    and { "wp-long-haul.power-ok" } or { "wp-long-haul.power-low" }
  local network = data.entity.logistic_network
  frame.network_label.caption = network and { "wp-long-haul.network-in" } or { "wp-long-haul.network-out" }
  frame.network_label.tooltip = network
    and { "wp-long-haul.network-in-tooltip" } or { "wp-long-haul.network-out-tooltip" }
  frame.role_label.caption = rebalancing.is_hub(data)
    and { "wp-long-haul.role-hub" } or { "wp-long-haul.role-outpost", C.RESERVE_DRONES }

  -- Only the force's unlocked slots are visible (2/3/4 by tier); docked drones fill
  -- them in order, 10 each. An empty slot shows no sprite and no number (v1: sprite
  -- "" and number nil — both read as "nothing" by the game and by the M7a test).
  local left = data.drones
  local unlocked = C.TIERS[docking.tier_for(force)].slots
  for i = 1, C.MAX_SLOTS do
    local button = frame.drone_slots["wp_drone_slot_" .. i]
    if button then
      button.visible = i <= unlocked
      local count = math.min(left, C.DRONE_STACK)
      left = left - count
      button.sprite = count > 0 and ("item/" .. C.DRONE) or ""
      button.number = count > 0 and count or nil
    end
  end
end

-- Event entry points (control.lua) ------------------------------------------------------

function gui.on_opened(event)
  local player = game.get_player(event.player_index)
  local data = event.entity and pads.get_data(event.entity)
  if player and data then
    docking.dock_now(data) -- M3's docking rule, applied the same tick the panel opens
    build(player, data)
  end
end

function gui.on_closed(event)
  local player = game.get_player(event.player_index)
  if player and storage.open[player.index] then destroy(player) end
end

-- control.lua routes the 30-tick bookkeeping pass here (rule 7: one registration for
-- that interval, shared with docking.update and flights.on_bookkeeping).
function gui.update()
  for player_index in pairs(storage.open) do
    local player = game.get_player(player_index)
    if player then
      gui.refresh(player)
    else
      -- R75: a deleted player's entry would otherwise live in storage forever
      storage.open[player_index] = nil
    end
  end
end

-- M7b input handlers (control.lua routes one event each) ---------------------------
-- Headless tests cannot click or type (D4): these five run in the desktop game and are
-- verified by review. Each ignores elements that are not its own control, and only
-- touches the pad the player's panel has open (storage.open).

local function open_data(event)
  return storage.pads[storage.open[event.player_index] or 0]
end

-- Typing a number sets the pad's priority, clamped to 0-255 (v1's handler). The
-- textfield itself blocks decimals and minus signs (numeric/allow_*), and a cleared
-- field (tonumber -> nil) leaves the stored priority alone until the next valid digit.
function gui.on_text_changed(event)
  if event.element.name ~= "wp_priority" then return end
  local data = open_data(event)
  if not data then return end
  local value = tonumber(event.element.text)
  if value then
    data.priority = math.max(C.MIN_PRIORITY, math.min(C.MAX_PRIORITY, math.floor(value)))
  end
end

-- Left = spread, right = fill (SPEC M5c's modes; the same record the remote set_fill
-- and the dispatcher read).
function gui.on_switch_state_changed(event)
  if event.element.name ~= "wp_fill_switch" then return end
  local data = open_data(event)
  if data then data.fill = event.element.switch_state == "right" end
end

-- Unticking the checkbox disables the four pickers (and M8 stops publishing).
function gui.on_checked_state_changed(event)
  if event.element.name ~= "wp_read_stats" then return end
  local data = open_data(event)
  if not data then return end
  data.read_stats = event.element.state
  data.signal_cache = nil -- M8: rewrite the combinator on the next pass
  local stats = event.element.parent and event.element.parent.wp_stats
  if stats then
    for _, child in ipairs(stats.children) do
      if child.type == "choose-elem-button" then child.enabled = data.read_stats end
    end
  end
end

-- Picking a signal (or clearing the picker) sets that statistic's signal.
function gui.on_elem_changed(event)
  local tags = event.element.tags
  local stat = tags and tags.wp_stat
  local data = stat and open_data(event)
  if not data then return end
  local value = event.element.elem_value
  data.stat_signals[stat] = value and { type = value.type or "item", name = value.name } or nil
  data.signal_cache = nil
end

-- Clicking a drone slot button moves that slot's drones (up to 10) into the player's
-- inventory (SPEC M7b: "that slot's"). Slots fill in order, 10 each, so slot i holds
-- clamp(drones - (i-1)*10, 0, 10) — exactly the number shown on the button; taking
-- from it decrements the docked count and the refresh redistributes the rest.
function gui.on_click(event)
  local tags = event.element.tags
  local slot = tags and tags.wp_drone_slot
  local data = slot and open_data(event)
  if not data then return end
  local count = math.max(0, math.min(C.DRONE_STACK, data.drones - (slot - 1) * C.DRONE_STACK))
  if count == 0 then return end
  local player = game.get_player(event.player_index)
  if not player then return end
  local inserted = player.insert({ name = C.DRONE, count = count })
  data.drones = data.drones - inserted
  gui.refresh(player)
end

return gui
