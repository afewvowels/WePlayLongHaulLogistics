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
local circuits = require("scripts.circuits") -- M8: one normalise_signal for pickers and remote (R107)

local gui = {}

local GUI = "wp_long_haul_panel"

-- SPEC M7a: logistic_container_gui where it exists (v1 used this exact expression);
-- 2.1.25 has only container_gui, which is the buffer chest's own GUI type.
local ANCHOR_GUI = defines.relative_gui_type.logistic_container_gui
  or defines.relative_gui_type.container_gui

-- Build / destroy -------------------------------------------------------------------

-- One picker state = one write path (used by build and by sync_controls):
-- enabled only while the pad reads its statistics, and the full SignalID shown —
-- R86: a "signal" elem_value is a SignalID {type, name, quality}, quality optional
-- and defaulting to normal (api.py). Carrying it through storage means a picked
-- non-normal item signal survives close/reopen instead of silently becoming normal.
local function set_picker(picker, data, stat)
  local signal = data.stat_signals and data.stat_signals[stat]
  if signal and signal.name then
    picker.elem_value = { type = signal.type or "item", name = signal.name, quality = signal.quality }
  else
    picker.elem_value = nil -- cleared stays cleared on both paths (R86)
  end
  picker.enabled = data.read_stats ~= false -- pickers live only while read_stats is on
end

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
    set_picker(stats.add({
      type = "choose-elem-button",
      elem_type = "signal",
      tags = { wp_stat = stat },
    }), data, stat)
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
-- verified by review. Each first passes the shared R87 guard, then ignores elements
-- that are not its own control, and only touches the pad the player actually has open.

-- R87: one guard at the top of every input handler, before reading name or tags. The
-- `wp_` prefix is shared across the WePlay family, so another mod's `wp_priority`,
-- `wp_stat` or `wp_drone_slot` element must never write to one of our pads.
-- LuaGuiElement.get_mod() exists in 2.1.25 (api.py); it returns nil for elements owned
-- by the scenario script, which are not ours either.
local function from_us(event)
  local el = event.element
  return el and el.valid and el.get_mod() == script.mod_name
end

-- R87: a pad record is editable only while it is this player's live open entity —
-- the same predicate refresh uses (R75), so a stale storage.open entry can never
-- mutate a pad (e.g. a slot click racing its destruction event).
local function open_data(event)
  local data = storage.pads[storage.open[event.player_index] or 0]
  if not (data and data.entity and data.entity.valid) then return nil end
  local player = game.get_player(event.player_index)
  if not (player and player.opened == data.entity) then return nil end
  return data
end

-- Named panel elements are not all direct children of the frame (wp_priority sits in
-- the priority row), so look them up by walking the tree.
local function named(parent, name)
  if parent.name == name then return parent end
  for _, child in ipairs(parent.children) do
    local found = named(child, name)
    if found then return found end
  end
  return nil
end

-- R85: pad settings are shared state but two players can view the same pad, so after a
-- handler writes a setting it is pushed into every other viewer's live panel — nobody
-- keeps a stale switch or an enabled picker while read_stats is off.
-- R92: each handler pushes ONLY its own setting group. Syncing all controls on every
-- change rewrote another viewer's in-progress priority text: A clears "50" to type 7, B
-- flips the switch, A's field gets "50" back, A types 7, the field reads "507" and the pad
-- gets 255. `what` is "priority", "fill" or "stats" (the checkbox plus all four pickers);
-- an unknown group syncs nothing. except_index skips the editing player: their controls
-- already show what they just did, and their textfield must not be rewritten while they
-- type. This deliberately does NOT run in the 30-tick refresh (Claude's ruling) — sync
-- only on change.
local function sync_controls(data, except_index, what)
  for player_index, id in pairs(storage.open) do
    if id == data.id and player_index ~= except_index then
      local player = game.get_player(player_index)
      local frame = player and player.gui.relative[GUI]
      if frame and frame.valid then
        if what == "priority" then
          local prio = named(frame, "wp_priority")
          if prio then prio.text = tostring(data.priority or C.DEFAULT_PRIORITY) end
        elseif what == "fill" then
          local switch = named(frame, "wp_fill_switch")
          if switch then switch.switch_state = data.fill and "right" or "left" end
        elseif what == "stats" then
          local check = named(frame, "wp_read_stats")
          if check then check.state = data.read_stats ~= false end
          local stats = named(frame, "wp_stats")
          if stats then
            for _, child in ipairs(stats.children) do
              if child.type == "choose-elem-button" and child.tags and child.tags.wp_stat then
                set_picker(child, data, child.tags.wp_stat)
              end
            end
          end
        end
      end
    end
  end
end

function gui.sync_pad(data, groups)
  for _, group in ipairs(groups) do
    sync_controls(data, nil, group)
  end
end

-- R93: a slot withdrawal changes the slot display for EVERY live viewer of the pad, not
-- just the clicker, so a second player can't see (and click) a slot the first one just
-- emptied until the next 30-tick pass. Going through gui.refresh keeps the R75 guards: a
-- viewer who lost the pad has its stale frame dropped rather than written to. Deleting a
-- key inside this pairs loop (refresh's destroy) is legal Lua.
local function refresh_viewers(data)
  for player_index, id in pairs(storage.open) do
    if id == data.id then
      local viewer = game.get_player(player_index)
      if viewer then gui.refresh(viewer) end
    end
  end
end

-- Typing a number sets the pad's priority, clamped to 0-255 (v1's handler). The
-- textfield itself blocks decimals and minus signs (numeric/allow_*), and a cleared
-- field (tonumber -> nil) leaves the stored priority alone until the next valid digit.
function gui.on_text_changed(event)
  if not from_us(event) or event.element.name ~= "wp_priority" then return end
  local data = open_data(event)
  if not data then return end
  local value = tonumber(event.element.text)
  if not value then
    -- R92: a cleared field is not a setting change. Syncing would push the OLD priority
    -- back into every other viewer's frame for no reason, so wait for a real digit.
    return
  end
  local previous = data.priority
  data.priority = math.max(C.MIN_PRIORITY, math.min(C.MAX_PRIORITY, math.floor(value)))
  if data.priority ~= value then
    -- R91: show the stored value when the clamp changed it (type 300, field ends
    -- at 255 instead of lying until the next rebuild). A script write does not
    -- raise on_gui_text_changed, so this cannot loop.
    event.element.text = tostring(data.priority)
  end
  if data.priority ~= previous then
    -- R92: "50" -> "5" -> nothing else changed; only the priority is pushed, and only
    -- when the stored value actually moved.
    sync_controls(data, event.player_index, "priority")
  end
end

-- Left = spread, right = fill (SPEC M5c's modes; the same record the remote set_fill
-- and the dispatcher read).
function gui.on_switch_state_changed(event)
  if not from_us(event) or event.element.name ~= "wp_fill_switch" then return end
  local data = open_data(event)
  if not data then return end
  data.fill = event.element.switch_state == "right"
  sync_controls(data, event.player_index, "fill") -- R92: a switch flip only changes fill
end

-- Unticking the checkbox disables the four pickers (and M8 stops publishing).
function gui.on_checked_state_changed(event)
  if not from_us(event) or event.element.name ~= "wp_read_stats" then return end
  local data = open_data(event)
  if not data then return end
  data.read_stats = event.element.state
  -- R100: no signal_cache reset here. Switching statistics changes the desired output
  -- (off = silent, on = the current values on the chosen signals), which the fingerprint
  -- comparison catches on the next pass; a no-op toggle leaves the wire alone.
  local stats = event.element.parent and event.element.parent.wp_stats
  if stats then
    for _, child in ipairs(stats.children) do
      if child.type == "choose-elem-button" then child.enabled = data.read_stats end
    end
  end
  -- R92: "stats" is this handler's group (checkbox + all four pickers); other viewers'
  -- priority fields and switches are left alone.
  sync_controls(data, event.player_index, "stats")
end

-- Picking a signal (or clearing the picker) sets that statistic's signal.
function gui.on_elem_changed(event)
  if not from_us(event) then return end
  local tags = event.element.tags
  local stat = tags and tags.wp_stat
  if not stat then return end
  local data = open_data(event)
  if not data then return end
  if data.read_stats == false then
    -- R85: statistics are off (another viewer turned them off while this frame's
    -- pickers were still enabled). Reject the write. R97: restore the picker through
    -- set_picker, which puts the stored signal back AND greys it out in one call —
    -- setting enabled alone left the rejected pick sitting in this player's field.
    -- Nothing in `data` changed, so no sync: the other frames were already pushed when
    -- read_stats was switched, and build() creates a new frame with pickers greyed out.
    set_picker(event.element, data, stat)
    return
  end
  local value = event.element.elem_value
  if value then
    -- R102/R106/R107: store circuits' normalised SignalID (quality as its prototype name,
    -- so a LuaQualityPrototype never reaches storage and the choice round-trips, R86).
    -- Anything that fails validation is rejected like the disabled-stats branch: restore
    -- the stored pick through set_picker and change nothing (in practice only the drone
    -- item, which must never become an output signal or a "Set requests" pad would ask
    -- its bots to deliver drones). R100: no signal_cache reset — a real change differs
    -- from the fingerprint and the next pass writes it.
    local signal = circuits.normalize_signal(value)
    if not signal then
      set_picker(event.element, data, stat)
      return
    end
    data.stat_signals[stat] = signal
  else
    data.stat_signals[stat] = nil
  end
  sync_controls(data, event.player_index, "stats") -- R92: a picker change is in "stats"
end

-- Clicking a drone slot button moves that slot's drones (up to 10) into the player's
-- inventory (SPEC M7b: "that slot's"). Slots fill in order, 10 each, so slot i holds
-- clamp(drones - (i-1)*10, 0, 10) — exactly the number shown on the button; taking
-- from it decrements the docked count and the refresh redistributes the rest.
function gui.on_click(event)
  if not from_us(event) then return end
  local tags = event.element.tags
  local slot = tags and tags.wp_drone_slot
  if not slot then return end
  local data = open_data(event)
  if not data then return end
  local count = math.max(0, math.min(C.DRONE_STACK, data.drones - (slot - 1) * C.DRONE_STACK))
  if count == 0 then return end
  local player = game.get_player(event.player_index)
  if not player then return end
  local inserted = player.insert({ name = C.DRONE, count = count })
  data.drones = data.drones - inserted
  -- R93: refresh every live viewer of this pad (the clicker included), so the slot that
  -- just emptied clears in all frames at once instead of up to 30 ticks later.
  refresh_viewers(data)
end

return gui
