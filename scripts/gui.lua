-- WePlay: Long Haul Logistics Drones (v2) — M7a (issue #16, part of #8).
-- The pad panel's display half: opening a registered pad docks any drones waiting in
-- its chest right away (M3's rule, applied now instead of at the next bookkeeping
-- pass), builds the `wp_long_haul_panel` frame in player.gui.relative anchored to the
-- right of the buffer chest's own GUI, and records storage.open[player_index]. While a
-- panel is open its labels and drone slots refresh every 30 ticks (control.lua routes
-- the existing bookkeeping pass here); closing destroys the frame. Opening any other
-- entity builds nothing. M7b adds the controls below the slots.
-- SPEC rule 7: this module never registers events; control.lua routes them here.
-- All state lives in storage (storage.open); ported from v1's GUI section
-- (build_gui/refresh_gui/destroy_gui), display parts only.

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

return gui
