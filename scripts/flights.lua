-- WePlay: Long Haul Logistics Drones (v2) — M4 (issue #5).
-- The launch queue and the Flight Library calls: send() queues a job
-- {dest_id, cargo, kind} on the origin's runway (one launch per pad per
-- LAUNCH_DELAY ticks; loaded launches wait for >= 1 MJ in the pad's power
-- buffer, empty drones may launch unpowered; a launch draws 1 MW for its
-- second). Each drone in the air is one flight table in storage.flights: the
-- library's fields plus the mod's own — id, dest_id, cargo, kind, to. On
-- landing the cargo goes into the destination's inventory (spill what doesn't
-- fit) and the drone docks, or flies on empty to the nearest pad with room,
-- or parks in the inventory, or is spilled. A destination removed mid-flight
-- reroutes the drone; with no pad anywhere it spills cargo and drone where it
-- is. Removed before takeoff: unload and re-dock.
-- SPEC rule 7: this module never registers events; control.lua routes on_tick
-- and the 30-tick bookkeeping here. All state lives in storage.

local C = require("scripts.constants")
local pads = require("scripts.pads")
local docking = require("scripts.docking")
local Flight = require("__WePlayFlightLib__/flight")

local flights = {}
local DRONE = C.DRONE

-- v1 timings (Long Haul Logistics 1.1 parity)
local RENDER_RANGE = 160   -- tiles: drones further than this from every player aren't redrawn
local CULL_INTERVAL = 15   -- ticks between "is anyone close enough to see it?" checks per drone
local DEST_CHECK = 10      -- ticks between checks that a drone's destination pad still exists
-- Straight stretches at least this long ride an engine projectile instead of being
-- stepped every tick (Flight Library coasting; ~1.3 s at cruise speed).
local COAST_MIN = 32       -- tiles
local SOUND_INTERVAL = 28  -- ticks between flying sound loops (clip is ~0.46 s)
local SOUND_RANGE = 48     -- tiles from a player to hear a drone
local MAX_SOUNDS = 6       -- flying sounds per loop, so a swarm doesn't get deafening

-- Traffic pattern: departures and arrivals both turn right, which puts them on
-- opposite circles around every pad, so the two streams don't overlap.
local TRAFFIC_TURN = "R"
local DRONE_ANIM = "wp-long-haul-drone-" -- + "loaded"/"unloaded" (+ "-hull"/"-shadow" bank frames)

-- M9b (issue #19): the alt-mode cargo icon riding above a loaded drone (v1's trio:
-- the game's own dark entity-info plate, the cargo's item icon, and a quality badge
-- for non-normal cargo). All only_in_alt_mode; they follow the drone every tick and
-- die with the flight (land, spill), never with the pad.
local ICON_BACKGROUND = "utility/entity_info_dark_background"
local ICON_LAYER = "air-entity-info-icon"
local ICON_KEYS = { "r_icon_bg", "r_icon", "r_icon_quality" }

-- Helpers -------------------------------------------------------------------------------

-- R51: one shared inbound-key rule, now in constants.lua (used by pads.lua and
-- dispatcher.lua too, so reservations always cancel out).
local item_key = C.item_key

local function distance_sq(a, b)
  local dx, dy = a.x - b.x, a.y - b.y
  return dx * dx + dy * dy
end

-- false: empty drones can leave unpowered pads, so they never get stuck (v1).
local function is_powered(data)
  return not (data.power and data.power.valid) or data.power.energy >= C.MIN_LAUNCH_ENERGY
end
-- M7a: the panel's power_label reads the same predicate the launch gate uses.
flights.is_powered = is_powered

-- Free drone slots at a pad. After on_research_reversed data.drones can exceed the
-- capacity, and inbound flights also take room: room can be negative (M3 review note).
local function free_room(data)
  return docking.capacity_for(data.entity.force) - data.drones - data.inbound_drones
end

-- Settings are read fresh in every pass (nothing cached in upvalues: save/load safe
-- and setting changes take effect for new flights at once; drones already in the air
-- get their map dots shown/hidden live through flights.on_setting_changed (M9b).
local function read_cfg()
  local g = settings.global
  return {
    fancy = g[C.SETTING_FANCY_FLIGHTS].value,
    banking = g[C.SETTING_BANKING].value,
    traffic = g[C.SETTING_TRAFFIC_PATTERN].value,
    map_dots = g[C.SETTING_SHOW_MAP_DRONES].value,
  }
end

-- Rendered bank frames, if the starter sheets are in the mod (prototypes/graphics.lua
-- counts them into mod-data "wp-long-haul"): 5 -> split_banks mode, 1 -> squeeze trick.
-- mod-data is static per game load, so this memoisation needs no invalidation, and it
-- only computes on first use (module load never touches prototypes).
local banks_cache
local function bank_frames()
  if banks_cache == nil then
    local info = prototypes.mod_data[C.MOD_DATA]
    banks_cache = (info and info.data.banks) or 1
  end
  return banks_cache
end

-- Creating and destroying flights ---------------------------------------------------------

local function flight_options(surface, position, direction, cargo, kind)
  local c = read_cfg()
  local banks = bank_frames()
  local name = DRONE_ANIM .. (cargo and "loaded" or "unloaded")
  return {
    surface = surface,
    position = position,
    direction = direction,
    -- with bank frames: "wp-long-haul-drone-<v>-hull" / "-shadow" + "-<bank>" (split mode)
    sprites = { body = banks > 1 and (name .. "-hull") or name, shadow = name .. "-shadow" },
    map = { sprite = "item/" .. DRONE, tint = C.COLOR[kind] or C.COLOR.delivery, scale = 3, visible = c.map_dots },
    banks = banks,
    split_banks = banks > 1,
    banking_off = not c.banking,
    coast_min = COAST_MIN,
  }
end

-- M9b (issue #19): the cargo icon trio, created when a loaded flight takes off (v1's
-- add_cargo_icon). The plate is the game's own dark entity-info background; a missing
-- sprite (some other mod's data quirk) simply means the icon rides without it.
local function add_cargo_icon(f)
  local cargo = f.cargo
  if not cargo then return end
  local target = Flight.air(f)
  if helpers.is_valid_sprite_path(ICON_BACKGROUND) then
    f.r_icon_bg = rendering.draw_sprite({
      sprite = ICON_BACKGROUND, target = target, surface = f.surface,
      x_scale = 0.5, y_scale = 0.5, only_in_alt_mode = true, render_layer = ICON_LAYER,
    })
  end
  f.r_icon = rendering.draw_sprite({
    sprite = "item/" .. cargo.name, target = target, surface = f.surface,
    x_scale = 0.45, y_scale = 0.45, only_in_alt_mode = true, render_layer = ICON_LAYER,
  })
  if cargo.quality and cargo.quality ~= "normal" and helpers.is_valid_sprite_path("quality/" .. cargo.quality) then
    f.r_icon_quality = rendering.draw_sprite({
      sprite = "quality/" .. cargo.quality, target = target, surface = f.surface,
      x_scale = 0.2, y_scale = 0.2, only_in_alt_mode = true, render_layer = ICON_LAYER,
    })
  end
end

-- Follow the drone every tick (one property write per object; the plate and the icon
-- sit on the drone's air position, the quality badge on its lower-left corner, v1).
local function move_cargo_icon(f)
  if not f.r_icon then return end
  local air = Flight.air(f)
  for _, key in pairs(ICON_KEYS) do
    local r = f[key]
    if r and r.valid then
      if key == "r_icon_quality" then r.target = { x = air.x - 0.22, y = air.y + 0.22 } else r.target = air end
    end
  end
end

-- While a drone coasts, its icons ride the same projectile as the drone, so the
-- engine moves them too. Flight.step's "coast_end" moves them back off it.
local function attach_cargo_icon(f)
  if not (f.r_icon and Flight.carrier(f)) then return end
  local alt = f.altitude
  for _, key in pairs(ICON_KEYS) do
    local r = f[key]
    if r and r.valid then
      -- carrier_target adds back the projectile's snap to the tile grid
      if key == "r_icon_quality" then
        r.target = Flight.carrier_target(f, -0.22, 0.22 - alt)
      else
        r.target = Flight.carrier_target(f, 0, -alt)
      end
    end
  end
end

-- Track a new flight heading for `dest`. Counts it as inbound there. (Cargo is already
-- counted: send/dispatcher counted it when the job was queued, launch_next takes the
-- drone-count back before calling this.)
local function register_flight(f, dest, cargo, kind)
  f.id = storage.next_flight_id
  storage.next_flight_id = storage.next_flight_id + 1
  f.dest_id = dest.id
  f.cargo = cargo
  f.kind = kind
  local to = dest.entity.position
  f.to = { x = to.x, y = to.y }
  dest.inbound_drones = dest.inbound_drones + 1
  add_cargo_icon(f)
  storage.flights[f.id] = f
  return f
end

-- Take off from a pad's runway and fly to land on another pad.
local function launch_flight(origin, dest, cargo, kind)
  local c = read_cfg()
  local pad = origin.entity
  local f = Flight.new(flight_options(pad.surface, pad.position, origin.direction, cargo, kind))
  Flight.fly_to_pad(f, dest.entity.position, Flight.dir_vector(dest.direction), {
    from_pad = pad.position,
    from_dir = Flight.dir_vector(origin.direction),
    straight = not c.fancy,
    first_turn = c.traffic and TRAFFIC_TURN or nil,
    last_turn = c.traffic and TRAFFIC_TURN or nil,
  })
  return register_flight(f, dest, cargo, kind)
end

local function destroy_flight(f)
  -- render objects parked by culling (f.held) have to be back on the table first
  if f.held then
    for key, r in pairs(f.held) do f[key] = r end
    f.held = nil
  end
  Flight.destroy(f)
  -- M9b: the cargo icon goes with the flight (SPEC row 3: the icons go when it lands)
  for _, key in pairs(ICON_KEYS) do
    local r = f[key]
    if r and r.valid then r.destroy() end
    f[key] = nil
  end
end

-- Drones far from every player are hidden and not redrawn: the library skips
-- render objects that aren't on the flight table, so park them in f.held.
local DRAWN_KEYS = { "r_body", "r_shadow", "r_glow" }

local function set_drawn(f, drawn)
  if (not f.hidden) == drawn then return end
  if drawn then
    for key, r in pairs(f.held or {}) do
      f[key] = r
      if r.valid then
        r.visible = true
        if f.split_banks and f.anim[key] then r.animation = f.anim[key] .. "-" .. f.bank_index end
      end
    end
    f.held, f.hidden = nil, nil
    f.frame = -1 -- refresh the heading frame on the next redraw
  else
    f.held = {}
    for _, key in pairs(DRAWN_KEYS) do
      local r = f[key]
      if r then
        f.held[key] = r
        if r.valid then r.visible = false end
        f[key] = nil
      end
    end
    f.hidden = true
  end
  -- M9b: the cargo icon rides the same cull switch (it stays on the flight table,
  -- the library never touches these keys), and snaps to the drone on the way back.
  for _, key in pairs(ICON_KEYS) do
    local r = f[key]
    if r and r.valid then r.visible = drawn end
  end
  if drawn then move_cargo_icon(f) end
end

-- Launch queue -----------------------------------------------------------------------------

local function queue_job(data, job)
  table.insert(data.queue, job)
  storage.launching[data.id] = true
end

-- Nearest pad on a surface with a free drone slot (room = capacity - docked - inbound).
local function nearest_with_room(surface, position, except_id)
  local best, best_dist
  for _, data in pairs(storage.pads) do
    if data.id ~= except_id and data.entity and data.entity.valid
      and data.entity.surface == surface and free_room(data) > 0 then
      local dist = distance_sq(position, data.entity.position)
      if not best or dist < best_dist then best, best_dist = data, dist end
    end
  end
  return best
end

local function spill(surface, position, stack)
  surface.spill_item_stack({ position = position, stack = stack, enable_looted = true })
end

-- true while a queued job's destination pad is still on the map.
local function job_dest_alive(job)
  local dest = storage.pads[job.dest_id]
  return dest ~= nil and dest.entity ~= nil and dest.entity.valid
end

-- Destination vanished before takeoff: unload and re-dock. No launch effects.
-- R29: between send() and the cancellation, docking.update may have refilled the
-- freed slot from the inventory, so only raise the docked count while there is room —
-- otherwise park the drone item in the chest (spill it if that fails), like arrive.
local function refund_job(data, job)
  local pad = data.entity
  local inv = pad.get_inventory(defines.inventory.chest)
  if data.drones < docking.capacity_for(pad.force) then
    data.drones = data.drones + 1
  elseif inv.insert({ name = DRONE, count = 1 }) == 0 then
    spill(pad.surface, pad.position, { name = DRONE, count = 1 })
  end
  if job.cargo then
    local inserted = inv.insert(job.cargo)
    if inserted < job.cargo.count then
      spill(pad.surface, pad.position,
        { name = job.cargo.name, quality = job.cargo.quality, count = job.cargo.count - inserted })
    end
  end
end

-- Takes off the head of the queue. Returns true only when a flight actually started;
-- a destination that vanished in the meantime is refunded instead and returns false.
local function launch_next(data)
  local job = table.remove(data.queue, 1)
  if not job then return false end
  local dest = storage.pads[job.dest_id]
  -- R37: safety net only — process_launches drains dead-destination head jobs before
  -- it calls this, so today this branch cannot run. Kept in case a future caller
  -- launches straight from a queue (behaviour unchanged).
  if not (dest and dest.entity and dest.entity.valid) then
    refund_job(data, job)
    return false
  end

  -- launch_flight counts the drone inbound; it was pre-counted when queued.
  dest.inbound_drones = dest.inbound_drones - 1
  launch_flight(data, dest, job.cargo, job.kind)
  local pad = data.entity
  pad.surface.play_sound({ path = C.SOUND_LAUNCH, position = pad.position })
  return true
end

-- One launch per pad per LAUNCH_DELAY ticks; loaded launches wait for power.
local function process_launches(tick)
  for id in pairs(storage.launching) do
    local data = storage.pads[id]
    if not (data and data.entity and data.entity.valid) then
      storage.launching[id] = nil
    else
      -- R19: a job whose destination is gone is cancelled at once, BEFORE the cooldown
      -- and energy gates and with no launch effects: an unpowered origin must never be
      -- stuck holding a refund-only job on its runway (drone, cargo and queue blocked
      -- forever behind the 1 MJ gate), and cancelling must not draw a 1 MW spike or
      -- consume the pad's launch cadence.
      while data.queue[1] and not job_dest_alive(data.queue[1]) do
        refund_job(data, table.remove(data.queue, 1))
      end
      if data.queue[1] and tick >= (data.next_launch_tick or 0) then
        local job = data.queue[1]
        local needs_power = job.cargo ~= nil
        if not needs_power or is_powered(data) then
          -- Launch effects (cadence + 1 MW spike) only when a flight starts.
          -- The launch sound is launch_next's, on the same condition.
          if launch_next(data) then
            data.next_launch_tick = tick + C.LAUNCH_DELAY
            -- Draw 1 MW for the second this launch takes (bookkeeping drops it back).
            if data.power and data.power.valid then
              data.power.power_usage = C.POWER_LAUNCH
              data.spike_until = tick + C.LAUNCH_DELAY
            end
          end
        end
      end
      if #data.queue == 0 then storage.launching[id] = nil end
    end
  end
end

-- Arrival, rerouting -------------------------------------------------------------------------

-- Unload at the destination, then dock, or take off again empty if it's full.
local function arrive(f, dest)
  dest.inbound_drones = dest.inbound_drones - 1

  if f.cargo then
    local cargo = f.cargo
    local key = item_key(cargo.name, cargo.quality)
    dest.inbound[key] = math.max(0, (dest.inbound[key] or 0) - cargo.count)
    local inserted = dest.entity.get_inventory(defines.inventory.chest).insert(cargo)
    if inserted < cargo.count then
      spill(f.surface, f.to, { name = cargo.name, quality = cargo.quality, count = cargo.count - inserted })
    end
  end

  if dest.drones < docking.capacity_for(dest.entity.force) then
    dest.drones = dest.drones + 1
  else
    local home = nearest_with_room(f.surface, f.to, dest.id)
    if home then
      -- Send it empty to the nearest pad with room (no power gate, unqueued: v1,
      -- R20/R30). R30: a launch plays the launch sound, so this hop does too.
      launch_flight(dest, home, nil, "return")
      dest.entity.surface.play_sound({ path = C.SOUND_LAUNCH, position = dest.entity.position })
    else
      -- Nowhere to go: park it in the pad's inventory (it docks once a slot frees
      -- up), or drop it next to the pad if the inventory is full too.
      local parked = dest.entity.get_inventory(defines.inventory.chest).insert({ name = DRONE, count = 1 })
      if parked == 0 then spill(f.surface, f.to, { name = DRONE, count = 1 }) end
    end
  end
end

-- The destination vanished: turn (in the air) toward the nearest pad with room,
-- cargo and all. Nothing anywhere? Drop everything where the drone is.
local function reroute(f)
  local pos = Flight.ground(f)
  local fallback = nearest_with_room(f.surface, pos)
  if not fallback then
    if f.cargo then spill(f.surface, pos, f.cargo) end
    spill(f.surface, pos, { name = DRONE, count = 1 })
    destroy_flight(f)
    storage.flights[f.id] = nil
    return
  end
  if f.cargo then
    local key = item_key(f.cargo.name, f.cargo.quality)
    fallback.inbound[key] = (fallback.inbound[key] or 0) + f.cargo.count
  end
  fallback.inbound_drones = fallback.inbound_drones + 1
  f.dest_id, f.kind = fallback.id, "reroute"
  local to = fallback.entity.position
  f.to = { x = to.x, y = to.y }
  local c = read_cfg()
  Flight.fly_to_pad(f, to, Flight.dir_vector(fallback.direction), {
    straight = not c.fancy,
    last_turn = c.traffic and TRAFFIC_TURN or nil,
  })
  -- re-planning ends any coasting: bring the icons back from the projectile
  move_cargo_icon(f)
  if f.r_map and f.r_map.valid then f.r_map.color = C.COLOR.reroute end
end

-- Stepping all flights -----------------------------------------------------------------------

local function update_flights(tick)
  local c = read_cfg()
  local banking_off = not c.banking

  -- Where players are, per surface, for culling far-away drones.
  local viewers = {}
  for _, player in pairs(game.connected_players) do
    local index = player.surface_index
    viewers[index] = viewers[index] or {}
    table.insert(viewers[index], player.position)
  end
  local range_sq = RENDER_RANGE * RENDER_RANGE
  local check_dest = tick % DEST_CHECK == 0
  local landed, rerouted = {}, {}

  for id, f in pairs(storage.flights) do
    if not f.surface.valid then
      -- Its surface was deleted (Space Exploration and others do this); drop it.
      destroy_flight(f)
      storage.flights[id] = nil
    else
      f.banking_off = banking_off
      -- A coasting drone is carried by the engine: its render objects are attached
      -- to the projectile and must stay on the flight table, so no culling until
      -- the stretch ends (f.pos isn't updated meanwhile either).
      if not f.coast and (tick + id) % CULL_INTERVAL == 0 then
        local near = false
        for _, pos in pairs(viewers[f.surface.index] or {}) do
          local dx, dy = pos.x - f.pos.x, pos.y - f.pos.y
          if dx * dx + dy * dy < range_sq then near = true break end
        end
        set_drawn(f, near)
      end

      local event = Flight.step(f)
      if event == "landed" then
        landed[#landed + 1] = f
      else
        if event == "coast" then
          -- Culling stops while it coasts, so a culled drone would stay invisible for
          -- the whole stretch and pop in at the end. Show it and put it on the
          -- projectile instead: once attached the engine draws it, so it costs nothing.
          if f.hidden then
            set_drawn(f, true)
            Flight.render(f)
            Flight.attach(f)
          end
          attach_cargo_icon(f)
        elseif event == "coast_end" then
          -- even when culled: the projectile is destroyed on the next step
          move_cargo_icon(f)
        elseif not (f.hidden or f.coast) then
          -- M9b: the cargo icon follows the drone (skip while culled — the library's own
          -- render objects aren't updated either; set_drawn moves it back when un-hidden).
          move_cargo_icon(f)
        end
        if check_dest then
          local dest = storage.pads[f.dest_id]
          if not (dest and dest.entity.valid) then rerouted[#rerouted + 1] = f end
        end
      end
    end
  end

  -- These can start new flights, so do them after walking the table.
  for _, f in pairs(rerouted) do reroute(f) end
  for _, f in pairs(landed) do
    local dest = storage.pads[f.dest_id]
    if dest and dest.entity.valid then
      destroy_flight(f)
      storage.flights[f.id] = nil
      arrive(f, dest)
    else
      reroute(f) -- the pad vanished in the last few ticks: take off again
    end
  end
end

-- Event handlers (control.lua routes these) ---------------------------------------------------

function flights.on_tick(event)
  local tick = event.tick
  if next(storage.launching) then process_launches(tick) end
  if next(storage.flights) then
    update_flights(tick)
    if tick % SOUND_INTERVAL == 0 then
      Flight.play_sounds(storage.flights, C.SOUND_FLYING, SOUND_RANGE, MAX_SOUNDS)
    end
  end
end

-- M9b (issue #19): toggling wp-long-haul-show-map-drones applies at once to every
-- drone already in the air (SPEC bullet 1; v1 did the same in its setting handler).
-- Flight.set_map_visible shows/hides the dot and, on the way back on, re-targets it to
-- the drone — the library skips moving a hidden dot, so it would otherwise be stale.
-- The other map settings are read fresh by read_cfg in every pass; new flights pick up
-- the dot setting at launch through flight_options.
function flights.on_setting_changed(event)
  if event.setting ~= C.SETTING_SHOW_MAP_DRONES then return end
  local show = settings.global[C.SETTING_SHOW_MAP_DRONES].value
  for _, f in pairs(storage.flights) do
    if f.mode then Flight.set_map_visible(f, show) end
  end
end

-- The launch power spike lasts one second; drop the usage back to idle (v1 did this in
-- the same 30-tick bookkeeping pass that docks drones).
function flights.on_bookkeeping(event)
  for _, data in pairs(storage.pads) do
    if data.spike_until and event.tick >= data.spike_until then
      if data.power and data.power.valid then data.power.power_usage = C.POWER_IDLE end
      data.spike_until = nil
    end
  end
end

-- Remote interface backing (scripts/remote.lua) -----------------------------------------------

-- Shared delivery primitive (M4's send, M5's dispatcher). Takes `count` of an item out
-- of the origin's chest and one of its docked drones, queues a delivery job on the
-- origin's runway, and pre-counts the drone and the cargo inbound at the destination
-- (v1 counted at queue time, R24 — that is what keeps `free_room` honest and lets the
-- dispatcher subtract in-flight cargo). `quality` nil means normal. Callers check the
-- pads themselves: both data entries must have valid entities on the same surface.
-- Returns the number of items actually taken out; a partial removal is put straight
-- back and reads as 0 (nothing taken, nothing queued).
function flights.queue_delivery(origin, dest, name, quality, count)
  local inv = origin.entity.get_inventory(defines.inventory.chest)
  local removed = inv.remove({ name = name, quality = quality, count = count })
  if removed < count then
    if removed > 0 then inv.insert({ name = name, quality = quality, count = removed }) end
    return 0
  end
  origin.drones = origin.drones - 1
  queue_job(origin, { dest_id = dest.id, cargo = { name = name, quality = quality, count = count }, kind = "delivery" })
  local key = item_key(name, quality)
  dest.inbound[key] = (dest.inbound[key] or 0) + count
  dest.inbound_drones = dest.inbound_drones + 1
  return removed
end

-- SPEC M6: queue one EMPTY drone (kind "rebalance"). The mirror of queue_delivery
-- without the cargo: a docked drone leaves the origin, the job queues on the origin's
-- runway, and the destination counts the drone inbound from the queueing tick (R24
-- accounting, so free_room stays honest and a pad never reserves the same slot twice).
-- Empty jobs have no power gate — process_launches only gates jobs with cargo (M4).
-- Callers check the pads themselves, like queue_delivery: both records must have live
-- entities on the same surface, and the origin must have a docked drone to give up.
function flights.queue_empty(origin, dest, kind)
  origin.drones = origin.drones - 1
  queue_job(origin, { dest_id = dest.id, kind = kind })
  dest.inbound_drones = dest.inbound_drones + 1
end

-- SPEC M4: queue one delivery, taking the cargo out of the origin's inventory and one
-- docked drone. true, or false if it can't. The payload formula is the dispatcher's
-- (M5) business: an explicit send ships what it's asked to, on one drone.
function flights.send(from_unit, to_unit, item_name, count)
  -- R23: the remote contract is a boolean — validate the arguments before querying
  -- or mutating any inventory. Stack counts are uint32: require a positive whole
  -- number (NaN fails the >= comparison, fractions and > 2^32-1 fail the rest), and
  -- item_name must name a real item prototype. A bare name selects normal quality in
  -- both get_item_count and remove below: the same identifier in both operations.
  if type(item_name) ~= "string" or prototypes.item[item_name] == nil then return false end
  if type(count) ~= "number" or not (count >= 1) or count % 1 ~= 0 or count > 0xFFFFFFFF then
    return false
  end
  local origin = pads.data_for_unit(from_unit)
  local dest = pads.data_for_unit(to_unit)
  if not (origin and origin.entity and origin.entity.valid) then return false end
  if not (dest and dest.entity and dest.entity.valid) then return false end
  if origin.id == dest.id then return false end
  -- R21: flights are same-surface ("at any distance on the same surface", SPEC): the
  -- library takes its surface from the origin, so a cross-surface send would fly a
  -- coordinate path on the wrong map. Refuse before anything is taken. Force-blind on
  -- purpose, like v1 (the reviewer's R21 note: no force checks).
  if origin.entity.surface ~= dest.entity.surface then return false end
  if origin.drones < 1 then return false end
  local inv = origin.entity.get_inventory(defines.inventory.chest)
  if not inv or inv.get_item_count(item_name) < count then return false end
  return flights.queue_delivery(origin, dest, item_name, nil, count) > 0
end

-- Drones in the air (runway-queued jobs don't count).
function flights.count_in_air()
  local n = 0
  for _ in pairs(storage.flights) do n = n + 1 end
  return n
end

return flights
