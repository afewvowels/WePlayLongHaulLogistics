-- WePlay: Long Haul Logistics Drones (v2) — M2 (issue #3).
-- The pad registry: building (swapping the placer), removing, rotating, and the
-- two hidden helpers under every pad (power interface + signal combinator).
-- SPEC rule 7: this module never registers events; control.lua routes them here.
-- All state lives in storage (see SPEC "Storage").

local C = require("scripts.constants")

local pads = {}
local D = defines.direction

-- Event filters for control.lua's registrations (SPEC rule 7: it registers, here are the names).
pads.BUILD_FILTER = { { filter = "name", name = C.PLACER } }
pads.PAD_FILTER = {}
for _, name in ipairs(C.PAD_NAMES) do
  pads.BUILD_FILTER[#pads.BUILD_FILTER + 1] = { filter = "name", name = name }
  pads.PAD_FILTER[#pads.PAD_FILTER + 1] = { filter = "name", name = name }
end

-- Lookups -----------------------------------------------------------------------------

function pads.is_pad(entity)
  return entity ~= nil and entity.valid and C.DIR_BY_PAD[entity.name] ~= nil
end

function pads.get_data(entity)
  local id = entity and entity.valid and storage.by_unit[entity.unit_number]
  return id and storage.pads[id] or nil
end

function pads.data_for_unit(unit_number)
  local id = unit_number and storage.by_unit[unit_number]
  return id and storage.pads[id] or nil
end

-- Pad data survives rotation, but a swap gets a new unit number: rebind, and register
-- the entity so on_object_destroyed cleans the pad up however it is removed.
local function bind(data, entity)
  data.entity = entity
  data.direction = C.DIR_BY_PAD[entity.name]
  storage.by_unit[entity.unit_number] = data.id
  script.register_on_object_destroyed(entity)
end

-- Hidden helpers ----------------------------------------------------------------------

-- The power interface (M4 raises its usage while launching) and the signal combinator
-- (M8 writes drone statistics), joined to the pad by invisible script wires so they sit
-- on whatever network the pad's own wires reach.
function pads.ensure_companions(data)
  local pad = data.entity
  if not (data.power and data.power.valid) then
    data.power = pad.surface.create_entity({ name = C.POWER, position = pad.position, force = pad.force })
    if data.power then
      data.power.destructible = false
      data.power.power_usage = C.POWER_IDLE
      data.power.electric_buffer_size = C.POWER_BUFFER
    end
  end
  if not (data.signals and data.signals.valid) then
    data.signals = pad.surface.create_entity({ name = C.SIGNALS, position = pad.position, force = pad.force })
    if data.signals then
      data.signals.destructible = false
      -- R100: a freshly created combinator holds nothing we wrote. Forget the last
      -- fingerprint so M8 republishes on the next pass (this is the re-create path
      -- M9b's on_configuration_changed will use for missing helpers).
      data.signal_cache = nil
    end
  end
  if data.signals then
    for _, id in pairs(C.CIRCUIT_IDS) do
      local a = pad.get_wire_connector(id, true)
      local b = data.signals.get_wire_connector(id, true)
      if a and b and not a.is_connected_to(b, defines.wire_origin.script) then
        a.connect_to(b, false, defines.wire_origin.script)
      end
    end
  end
end

function pads.destroy_companions(data)
  if data.power and data.power.valid then data.power.destroy() end
  if data.signals and data.signals.valid then data.signals.destroy() end
end

-- Registering and building -------------------------------------------------------------

local function default_stat_signals()
  local copy = {}
  for stat, signal in pairs(C.DEFAULT_STAT_SIGNALS) do copy[stat] = { type = signal.type, name = signal.name } end
  return copy
end

function pads.register_pad(entity)
  local data = {
    id = storage.next_id,
    drones = 0,
    fill = false,
    priority = C.DEFAULT_PRIORITY,
    queue = {},
    inbound = {},
    inbound_drones = 0,
    -- R40: deliberately NOT 0. v1's hub predicate counts any non-nil timestamp in
    -- the window as a recent supply; a 0 default would make a never-supplied pad a
    -- hub for the first five minutes of the game. nil = never supplied, and M6's
    -- hub check must treat nil as "not a hub".
    next_launch_tick = 0,
    read_stats = true,
    stat_signals = default_stat_signals(),
  }
  storage.next_id = storage.next_id + 1
  storage.pads[data.id] = data
  bind(data, entity)
  pads.ensure_companions(data)
  return data
end

-- The placer is what actually gets built; swap it for the pad that matches its
-- direction at once (same position, force, quality, last user).
local function swap_placer(placer, player_index)
  local surface, position = placer.surface, placer.position
  local direction, force, quality = placer.direction, placer.force, placer.quality
  local last_user = placer.last_user
  placer.destroy()

  local pad = surface.create_entity({
    name = C.PAD_BY_DIR[direction] or C.PAD_BY_DIR[D.north],
    position = position,
    force = force,
    quality = quality,
    player = player_index or last_user,
    create_build_effect_smoke = false,
  })
  -- M9a: the caller hands these records to blueprints.on_pad_built, so the swap's
  -- result travels back out of pads.on_built.
  if pad then return pads.register_pad(pad) end
end

local function count_for_force(force)
  local n = 0
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid and data.entity.force == force then n = n + 1 end
  end
  return n
end

-- Over the max-pads limit: remove the placer (or directly built pad) and give the item
-- back (into the player, or spilled on the ground marked for deconstruction), with a
-- flying text. spill_item_stack marks the items itself when given a force (api.py).
local function refuse_pad(entity, event, limit)
  local surface, position, force = entity.surface, entity.position, entity.force
  local item = { name = C.PAD_ITEM, count = 1, quality = entity.quality.name }
  -- destroy() eats container contents (confirmed by probe), and a pad built straight from
  -- a blueprint can come with contents: put them on the ground first.
  if pads.is_pad(entity) then
    local inv = entity.get_inventory(defines.inventory.chest)
    if inv then
      for i = #inv, 1, -1 do
        if inv[i].valid_for_read then
          surface.spill_item_stack({ position = position, stack = inv[i], enable_looted = true, force = force })
        end
      end
    end
  end
  entity.destroy()
  local player = event.player_index and game.get_player(event.player_index)
  local message = { "wp-long-haul.pad-limit", limit }
  if player and player.insert(item) > 0 then
    player.create_local_flying_text({ text = message, position = position })
    return
  end
  surface.spill_item_stack({ position = position, stack = item, enable_looted = true, force = force })
  rendering.draw_text({
    text = message, surface = surface, target = position, color = C.COLOR.refused,
    scale = 1.2, alignment = "center", time_to_live = 300, forces = { force },
  })
end

-- Only real builds respect the limit; script builds and revives (tests, blueprints,
-- undo) are allowed through.
local LIMITED_BUILDS = {
  [defines.events.on_built_entity] = true,
  [defines.events.on_robot_built_entity] = true,
  [defines.events.on_space_platform_built_entity] = true,
}

-- true + the limit when this entity is one pad over the max-pads setting.
local function pad_limit_hit(entity, event)
  if not LIMITED_BUILDS[event.name] then return false end
  local limit = settings.global[C.SETTING_MAX_PADS].value
  return limit > 0 and count_for_force(entity.force) >= limit, limit
end

-- Returns the pad record when this event registered a pad (nil on refusals and on
-- entities that are not ours), so control.lua can apply M9a's blueprint tags to it.
function pads.on_built(event)
  local entity = event.entity
  if not (entity and entity.valid) then return end
  local over, limit = pad_limit_hit(entity, event)
  if entity.name == C.PLACER then
    if over then
      refuse_pad(entity, event, limit)
      return
    end
    return swap_placer(entity, event.player_index)
  elseif pads.is_pad(entity) and not pads.get_data(entity) then
    -- A pad prototype built directly (editor, script) registers too. It bypasses the
    -- placer, so the limit applies to it here as well (R8).
    if over then
      refuse_pad(entity, event, limit)
      return
    end
    return pads.register_pad(entity)
  end
end

-- Removing -----------------------------------------------------------------------------

-- Undo one queued job's destination-side reservation (send() counts the drone and the
-- cargo inbound at the destination when the job is queued, R24). Mining and death go
-- through pad_contents, which empties the queue here, so on_object_destroyed only sees
-- still-queued jobs when the pad left the map another way (script destroy) — each
-- reservation is then released exactly once. A phantom inbound count would otherwise
-- steal real slots from flights.lua's nearest_with_room (R22).
local function release_reservation(job)
  local dest = storage.pads[job.dest_id]
  if not dest then return end
  dest.inbound_drones = dest.inbound_drones - 1
  if job.cargo then
    local key = C.item_key(job.cargo.name, job.cargo.quality) -- R51: shared with flights/dispatcher
    dest.inbound[key] = (dest.inbound[key] or 0) - job.cargo.count
  end
end

-- Docked drones plus drones still waiting on the runway (with their cargo), and the
-- destination inbound counts reversed. (Drones and queues fill up from M3/M4; before
-- that this is simply empty.)
local function pad_contents(data)
  local stacks = {}
  local drones = (data.drones or 0) + #(data.queue or {})
  if drones > 0 then stacks[#stacks + 1] = { name = C.DRONE, count = drones } end
  for _, job in pairs(data.queue or {}) do
    if job.cargo then stacks[#stacks + 1] = job.cargo end
    release_reservation(job)
  end
  data.drones, data.queue = 0, {}
  storage.launching[data.id] = nil
  return stacks
end

-- Mined pads hand their drones and runway cargo back, like a roboport does.
function pads.on_mined(event)
  local data = pads.get_data(event.entity)
  if not (data and event.buffer) then return end
  for _, stack in pairs(pad_contents(data)) do event.buffer.insert(stack) end
end

-- A pad that dies spills them on the ground instead.
function pads.on_died(event)
  local data = pads.get_data(event.entity)
  if not data then return end
  for _, stack in pairs(pad_contents(data)) do
    event.entity.surface.spill_item_stack({
      position = event.entity.position,
      stack = stack,
      enable_looted = true,
      force = event.entity.force,
    })
  end
end

function pads.on_object_destroyed(event)
  local id = storage.by_unit[event.useful_id]
  if not id then return end -- rotating unbinds first, so this only fires for real removals
  storage.by_unit[event.useful_id] = nil
  local data = storage.pads[id]
  if data then
    -- R22: a pad removed by script.destroy() never passes through on_mined/on_died, so
    -- whatever is still queued here has left reservations on live destination pads.
    -- (pad_contents already cleared them on mining/death, which emptied the queue.)
    for _, job in pairs(data.queue or {}) do release_reservation(job) end
    pads.destroy_companions(data)
  end
  storage.pads[id] = nil
  storage.launching[id] = nil
end

-- M9b (issue #19): the save/update pass for control.lua's on_configuration_changed
-- (SPEC bullet 3; checked by review and on the desktop, D4). Three things, like v1's
-- handler: forget pad records whose entity is gone (same cleanup as on_object_destroyed,
-- including R22's reservation release, so a stale by_unit/launching entry or a stranded
-- helper can't survive a mod change), register pad entities that have no record (editor
-- placements, saves that lost the data) with the register_pad defaults, and re-create the
-- hidden helpers of every live pad. ensure_companions is idempotent and forgets the M8
-- signal fingerprint when it makes a fresh combinator (R100), so statistics republish.
function pads.on_configuration_changed()
  for id, data in pairs(storage.pads) do
    if not (data.entity and data.entity.valid) then
      for _, job in pairs(data.queue or {}) do release_reservation(job) end
      pads.destroy_companions(data)
      storage.pads[id] = nil
      storage.launching[id] = nil
    end
  end
  for unit, id in pairs(storage.by_unit) do
    if not storage.pads[id] then storage.by_unit[unit] = nil end
  end
  for _, surface in pairs(game.surfaces) do
    for _, entity in pairs(surface.find_entities_filtered({ name = C.PAD_NAMES })) do
      if not pads.get_data(entity) then pads.register_pad(entity) end
    end
  end
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid then pads.ensure_companions(data) end
  end
end

-- Rotating a placed pad ------------------------------------------------------------------
-- (The build preview rotates on its own, because the placer is rotatable.)

local function next_dir(dir, reverse)
  return (dir + (reverse and 12 or 4)) % 16
end

-- Snapshot a pad's logistic sections, then write them to another pad (rotating).
-- Only manual sections: point.sections also lists the circuit-controlled section a
-- buffer chest holds while "Set requests" is on (verified by probe: type
-- `circuit_controlled`, is_manual false). Copying it through add_section would leave
-- the circuit's momentary values behind as a permanent manual request; restoring
-- set_requests below brings the engine's own section back on its own.
local function read_sections(entity)
  local point = entity.get_requester_point()
  local snapshot = {}
  if not point then return snapshot end
  for _, section in pairs(point.sections) do
    if section.is_manual then
      local entry = { group = section.group, active = section.active, multiplier = section.multiplier, filters = {} }
      -- Filters are skipped for named-group sections on purpose (R12): they belong to
      -- the shared force-wide logistic group, not the section, and `add_section(group)`
      -- on the new pad brings the same group (and its filters) back. Writing them with
      -- set_slot would touch the shared group and affect every other entity using it.
      if section.group == "" then
        for index, filter in pairs(section.filters) do
          if filter.value then entry.filters[index] = filter end
        end
      end
      snapshot[#snapshot + 1] = entry
    end
  end
  return snapshot
end

local function write_sections(entity, snapshot)
  local point = entity.get_requester_point()
  if not point then return end
  -- remove_section returns false for non-manual sections (verified by probe): skip those.
  for i = point.sections_count, 1, -1 do
    local section = point.get_section(i)
    if section and section.is_manual then point.remove_section(i) end
  end
  for _, entry in pairs(snapshot) do
    local copy = point.add_section(entry.group ~= "" and entry.group or nil)
    if copy then
      copy.active = entry.active
      copy.multiplier = entry.multiplier
      for index, filter in pairs(entry.filters) do copy.set_slot(index, filter) end
    end
  end
end

-- 2.x names on a logistic container's control behavior (v1 carried the 1.1 keys).
-- All of these exist on LuaLogisticContainerControlBehavior / its LuaControlBehavior
-- parent in 2.1.25 (api.py), so no pcall guards.
local BEHAVIOR_KEYS = {
  "circuit_condition_enabled", "circuit_condition", "set_requests",
  "read_contents", "read_empty_slots", "empty_slots_signal",
  -- Circuit network selection (2.x LuaControlBehavior). A behaviour that cannot
  -- choose them reads nil, which the snapshot simply leaves out.
  "input_networks", "output_networks",
}

local function read_behavior(entity)
  local behavior = {}
  local cb = entity.get_control_behavior()
  if not cb then return behavior end
  for _, key in pairs(BEHAVIOR_KEYS) do
    local value = cb[key]
    if value ~= nil then
      if key == "input_networks" or key == "output_networks" then
        -- plain copy; a live view would die with the old entity (fields default true)
        value = { red = value.red ~= false, green = value.green ~= false }
      end
      behavior[key] = value
    end
  end
  return behavior
end

local function rotate_pad(data, reverse)
  local old = data.entity
  local surface, position, force, quality = old.surface, old.position, old.force, old.quality
  local health, last_user = old.health, old.last_user

  -- Park the contents in a script inventory while the entity is swapped.
  local old_inv = old.get_inventory(defines.inventory.chest)
  local temp = game.create_inventory(#old_inv)
  for i = 1, #old_inv do temp[i].transfer_stack(old_inv[i]) end

  local viewers = {}
  for player_index, id in pairs(storage.open) do
    if id == data.id then
      -- R75: storage.open can briefly hold a stale entry (the engine closes a GUI
      -- without raising on_gui_closed on death, disconnect or controller switch, and
      -- a rotation can beat the next refresh pass). Reopen only for a player who
      -- still has the old pad entity open.
      local viewer = game.get_player(player_index)
      if viewer and viewer.opened == old then viewers[#viewers + 1] = player_index end
    end
  end

  local sections = read_sections(old)
  local trash -- requester point's "trash not requested" flag (R9)
  local old_point = old.get_requester_point()
  if old_point then trash = old_point.trash_not_requested end

  -- Player-made wires and circuit settings, to put back on the new pad.
  local wires = {}
  for _, id in pairs(C.CIRCUIT_IDS) do
    local connector = old.get_wire_connector(id, false)
    if connector then
      for _, connection in pairs(connector.connections) do
        if connection.origin == defines.wire_origin.player then
          wires[#wires + 1] = { id = id, target = connection.target }
        end
      end
    end
  end
  local behavior = read_behavior(old)

  storage.by_unit[old.unit_number] = nil -- unbind first: this is not a removal
  old.destroy()

  local pad = surface.create_entity({
    name = C.PAD_BY_DIR[next_dir(data.direction, reverse)],
    position = position,
    force = force,
    quality = quality,
    player = last_user,
    create_build_effect_smoke = false,
  })
  write_sections(pad, sections)
  local new_point = pad.get_requester_point()
  if new_point and trash ~= nil then new_point.trash_not_requested = trash end

  local new_inv = pad.get_inventory(defines.inventory.chest)
  for i = 1, #temp do new_inv[i].transfer_stack(temp[i]) end
  temp.destroy()
  pad.health = health
  bind(data, pad)
  pads.ensure_companions(data)

  for _, wire in pairs(wires) do
    if wire.target.valid then
      pad.get_wire_connector(wire.id, true).connect_to(wire.target, false, defines.wire_origin.player)
    end
  end
  if next(behavior) then
    local new_cb = pad.get_or_create_control_behavior()
    for key, value in pairs(behavior) do new_cb[key] = value end
  end

  for _, player_index in pairs(viewers) do
    local player = game.get_player(player_index)
    if player then player.opened = pad end
  end
end

function pads.on_rotate(event, reverse)
  local player = game.get_player(event.player_index)
  if not player then return end
  -- is_cursor_empty also counts ghosts and library blueprints, unlike cursor_stack:
  -- if the cursor holds anything, the game's own rotate applies to it, not to the pad.
  if not player.is_cursor_empty() then return end

  local selected = player.selected
  local data = pads.get_data(selected)
  -- R11: the game doesn't rotate entities marked for deconstruction, and swapping a
  -- marked pad would silently drop the order and redirect its robots.
  if data and selected.force == player.force and not selected.to_be_deconstructed() then
    rotate_pad(data, reverse)
    return data.id -- (D6/R38: inbound flights are deliberately NOT re-planned here)
  end
end

-- Remote interface backing (scripts/remote.lua) -----------------------------------------

function pads.count_for_force(force)
  return count_for_force(force)
end

return pads
