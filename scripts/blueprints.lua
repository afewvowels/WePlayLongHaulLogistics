-- WePlay: Long Haul Logistics Drones (v2) — M9a (issue #18).
-- Blueprints and settings paste.
--  * Saving:  on_player_setup_blueprint makes ONE pass over the blueprint entity
--    snapshot and submits the transformed list once (R115/R122): every pad entry
--    becomes a fresh placer entry (entity_number, name, position, direction,
--    quality, mirror, tags) — the container-only fields (request_filters, bar,
--    control_behavior, items, wires) do not exist on a simple-entity-with-owner
--    and are left behind; requests ride along in the wp_request_filters tag.
--    Wires touching a converted pad are dropped from the other entries too (a
--    placer has no circuit connector). The write is pcall-guarded: on failure
--    the blueprint stays as the game made it, logged, instead of a script error
--    in the player's hand. Headless tests cannot set up a blueprint, so this
--    half is checked by review and on the desktop (D4).
--  * Building: control.lua's one build handler returns the freshly registered pad
--    from pads.on_built and routes it here with the event's tags, so a placer
--    revived/built from a tagged ghost gets the tagged fill, priority, statistics
--    and request sections. Filters keep their comparator and quality inside the
--    SignalFilter and max-only rows survive (R116); the multiplier stays the
--    finite float it was saved as (R117). No tags (plain build,
--    script_raised_built) leaves the M2 defaults.
--  * Copy-paste: on_entity_settings_pasted between two pads copies fill, priority,
--    read_stats and the four signal choices (the game copies the requests itself).
-- SPEC rule 7: this module never registers events; control.lua routes them here.
-- All state lives on the pad records in storage.

local C = require("scripts.constants")
local pads = require("scripts.pads")
local circuits = require("scripts.circuits")

local blueprints = {}

-- Tag helpers -------------------------------------------------------------------------

-- A plain, save/Tags-safe copy of the pad's four signal choices: only validated
-- SignalIDs (circuits.normalize_signal, R106/R107) survive, keyed by statistic.
-- Statistics with no signal are simply absent, which reads as "no signal".
local function copy_stat_signals(data)
  local copy = {}
  local choices = data.stat_signals or {}
  for _, stat in ipairs(C.STATS) do
    local signal = circuits.normalize_signal(choices[stat])
    if signal then copy[stat] = signal end
  end
  return copy
end

-- One saved BlueprintLogisticFilter -> a LogisticFilter for section.set_slot, or
-- nil to drop it. The signal goes through the M8 validator, so an unknown
-- prototype (a removed mod's item), a bad quality or the drone item (M3/R107:
-- bots must never deliver drones) is dropped instead of raising in the build
-- handler. U48 settled (R116/Claude): the comparator lives inside `value`
-- (SignalFilter {type, name, quality, comparator}), not at the top level of
-- LogisticFilter, and the runtime accepts it there. A positive `count` (min)
-- requires comparator "=" and an explicit quality in 2.1.25, so quality nil
-- falls back to "normal" like v1 does; dropping the comparator for those rows
-- is harmless because "=" is the only legal value. With count 0 or absent (a
-- max-only row) the saved comparator and quality pass through as they are and
-- `max` is kept, so a "keep at most N" request survives (R116: restore the
-- zero-minimum filters that the old count < 1 test used to drop).
local function request_filter(saved)
  if type(saved) ~= "table" then return nil end
  if type(saved.name) ~= "string" then return nil end
  -- Requester sections take item/fluid signals only; anything else in a hand-made
  -- tag is dropped before set_slot could reject it.
  local kind = saved.type or "item"
  if kind ~= "item" and kind ~= "fluid" then return nil end
  local signal = circuits.normalize_signal({
    type = kind,
    name = saved.name,
    quality = saved.quality,
  })
  if not signal then return nil end
  local value = { type = signal.type, name = signal.name }
  if signal.quality then value.quality = signal.quality end
  local filter = { value = value }
  local count = saved.count
  if type(count) == "number" and count == count and count >= 1 then
    filter.min = math.floor(count)
    filter.value.comparator = "="
    if not filter.value.quality then filter.value.quality = "normal" end
  elseif type(saved.comparator) == "string" then
    filter.value.comparator = saved.comparator
  end
  local max = saved.max_count
  if type(max) == "number" and max == max and max >= 0 then filter.max = max end
  return filter
end

-- R123 (nit, taken): a saved section that names a group the force does not have
-- yet creates a brand-new group nobody else shares, so writing the saved filters
-- into it keeps the requests and is safe. When the group already exists its
-- filters belong to every member (R12), so they stay skipped as before.
-- LuaForce.get_logistic_group(name, type) confirmed with api.py (2.1.25). api.py
-- does not say which of the two group types (defines.logistic_group_type.
-- roboport / .with_trash) a requester section's group registers under, so the
-- probe checks BOTH and reads "new" only when neither knows the name — a wrong
-- guess then costs the R123 improvement, never R12's protection. Any failing
-- call likewise reads as "exists" (conservative).
local GROUP_TYPES = {
  defines.logistic_group_type.roboport,
  defines.logistic_group_type.with_trash,
}

local function group_is_new(force, name)
  if not (force and name) then return false end
  for _, group_type in ipairs(GROUP_TYPES) do
    local ok, group = pcall(function()
      return force.get_logistic_group(name, group_type)
    end)
    if not ok or group ~= nil then return false end
  end
  return true
end

-- Apply a wp_request_filters tag (BlueprintLogisticSections shape) to a pad: the
-- fresh pad's default manual section(s) go away and the saved sections come back,
-- in order, with each section's filters, multiplier and active flag. Named-group
-- sections join the group; their filters are written only when the group did not
-- exist before (R123), otherwise skipped (R12): group filters live in the
-- force-wide shared group and set_slot there would edit every other member.
-- Every individual write is guarded and rejected writes are logged (R116:
-- diagnosable), so a tag nobody hand-crafted costs that slot, not the build.
local function apply_request_sections(entity, tag)
  if type(tag) ~= "table" then return end
  local point = entity.get_requester_point()
  if not point then return end
  local sections = tag.sections
  if type(sections) == "table" then
    -- Same clear-then-rewrite as pads.write_sections (rotation): remove_section
    -- returns false for non-manual sections, which are left alone.
    for i = point.sections_count, 1, -1 do
      local section = point.get_section(i)
      if section and section.is_manual then point.remove_section(i) end
    end
    for _, saved in ipairs(sections) do
      -- R125 (Claude's one-line form): set_slot raises on_entity_logistic_slot_changed
      -- instantly, so another mod's handler can destroy or replace this pad mid-loop.
      -- Stop restoring rather than read entity.force for group_is_new on an invalid
      -- entity (unguarded).
      if not entity.valid then return end
      if type(saved) == "table" then
        local group = type(saved.group) == "string" and saved.group ~= "" and saved.group or nil
        local write_filters = (not group) or group_is_new(entity.force, group)
        local ok, section = pcall(function() return point.add_section(group) end)
        if ok and section then
          -- R117: LogisticSection.multiplier is a float on both sides of 2.1.25.
          -- Pass the saved finite float through as it is (no math.floor: a saved
          -- 1.5 must not become 1, a 1.5-with-no-floor is the engine's call) and
          -- let the API's own range check reject what it dislikes.
          local multiplier = saved.multiplier
          if type(multiplier) == "number" and multiplier == multiplier
            and multiplier > 0 and multiplier ~= math.huge then
            local mok, merr = pcall(function() section.multiplier = multiplier end)
            if not mok then
              log("wp-long-haul: rejected request section multiplier "
                .. tostring(multiplier) .. ": " .. tostring(merr))
            end
          end
          pcall(function() section.active = saved.active ~= false end)
          if write_filters and type(saved.filters) == "table" then
            for slot, saved_filter in ipairs(saved.filters) do
              local filter = request_filter(saved_filter)
              if filter then
                local index = saved_filter.index
                if type(index) ~= "number" or index < 1 or index ~= index then index = slot end
                local fok, ferr = pcall(function() section.set_slot(math.floor(index), filter) end)
                if not fok then
                  -- R128: `saved` is the section (it has no name); the filter's own name goes in the log.
                  log("wp-long-haul: rejected request filter " .. tostring(saved_filter.name)
                    .. " in slot " .. tostring(index) .. ": " .. tostring(ferr))
                end
              end
            end
          end
        end
      end
    end
  end
  if type(tag.trash_not_requested) == "boolean" then
    pcall(function() point.trash_not_requested = tag.trash_not_requested end)
  end
end

-- Building from a tagged placer (control.lua, all five build events) ---------------

-- The pad pads.on_built just registered, wearing its ghost's tags. `tags` is the
-- build/revive event's Tags table (nil for plain and script-built pads, which keep
-- the register_pad defaults). Each tag is applied only when it has a usable type;
-- anything else is ignored, not defaulted over.
function blueprints.on_pad_built(data, tags)
  if type(tags) ~= "table" then return end
  local entity = data.entity
  if not (entity and entity.valid) then return end

  if tags.wp_fill ~= nil then data.fill = tags.wp_fill and true or false end
  local priority = tags.wp_priority
  if type(priority) == "number" and priority == priority then
    priority = math.floor(priority)
    data.priority = math.max(C.MIN_PRIORITY, math.min(C.MAX_PRIORITY, priority))
  end
  if tags.wp_read_stats ~= nil then data.read_stats = tags.wp_read_stats and true or false end

  -- Like remote set_stats: the table REPLACES all four choices, and a missing or
  -- invalid entry leaves that statistic with no signal (R106 validation at store
  -- time, R107 drone-item rejection through the shared normaliser).
  if type(tags.wp_stat_signals) == "table" then
    local choices = {}
    for _, stat in ipairs(C.STATS) do
      choices[stat] = circuits.normalize_signal(tags.wp_stat_signals[stat])
    end
    data.stat_signals = choices
  end

  if tags.wp_request_filters ~= nil then apply_request_sections(entity, tags.wp_request_filters) end
end

-- Saving a blueprint (on_player_setup_blueprint, SPEC M9a) --------------------------

-- The blueprint being set up is the cursor stack, or the library record when the
-- player selected from the blueprint library (that record is writable even from the
-- "my blueprints" shelf, per the event docs), or — R118 — the stack on
-- player.blueprint_to_setup while the setup is still open (api.py: LuaPlayer
-- .blueprint_to_setup: LuaItemStack).
local function blueprint_holder(event)
  -- R126: both LuaItemStack paths check `valid` before `valid_for_read` — the
  -- properties are documented separately (valid is true for a blank stack whose
  -- holder is alive), so a stale handle raises on valid_for_read instead of
  -- falling through to the next holder.
  local stack = event.stack
  if stack and stack.valid and stack.valid_for_read and stack.is_blueprint then return stack end
  local record = event.record
  if record and record.valid and record.type == "blueprint" then return record end
  local player = event.player_index and game.get_player(event.player_index)
  if player then
    local to_setup = player.blueprint_to_setup
    if to_setup and to_setup.valid and to_setup.valid_for_read and to_setup.is_blueprint then return to_setup end
  end
  return nil
end

-- R115/R122: one pass over the snapshot, then one guarded write. The old code
-- tagged live entries with set_blueprint_entity_tags and then replaced the whole
-- entity list with the pre-tag snapshot, so the tags (and with them fill,
-- priority, statistics and the requests cleared off the entry) never reached the
-- saved blueprint. Now the five keys are merged into each converted entry's own
-- tags table and the transformed list is submitted exactly once; on failure the
-- blueprint is left exactly as the game made it, logged (a script error in a
-- player's hand can end a single-player game).
function blueprints.on_setup_blueprint(event)
  local holder = blueprint_holder(event)
  if not holder then return end
  local ok, entities = pcall(function() return holder.get_blueprint_entities() end)
  if not ok or type(entities) ~= "table" then return end

  -- event.mapping: blueprint entity_number -> the real source entity (2.1.25), which
  -- resolves a blueprint entry to the pad record in storage. It only feeds the four
  -- SETTING tags; a missing or unusable mapping must not abandon the conversion
  -- (R118), pad entries still become placers carrying their serialized requests.
  local mapping
  if event.mapping then
    local mok, got = pcall(function() return event.mapping.get() end)
    if mok and type(got) == "table" then mapping = got end
  end

  -- First find which entries are pads, so their wires can be dropped from the
  -- other entries too. SPEC: "each pad in it becomes a placer" — every entry
  -- whose name is a pad prototype converts, with or without pad data (R118).
  local converting = {}
  for _, bp in ipairs(entities) do
    if type(bp) == "table" and C.DIR_BY_PAD[bp.name] then converting[bp.entity_number] = true end
  end
  if not next(converting) then return end

  local out = {}
  for _, bp in ipairs(entities) do
    if type(bp) ~= "table" then
      out[#out + 1] = bp
    elseif converting[bp.entity_number] then
      -- Build the placer entry from scratch (R122). The pad entry's
      -- control_behavior, filters, bar, request_filters, items and wires have no
      -- place on a simple-entity-with-owner (BlueprintEntity has no such variant),
      -- and its wires reference connectors a placer does not have. Requests ride
      -- in the wp_request_filters tag, exactly as the blueprint stored them.
      local merged = {}
      if type(bp.tags) == "table" then
        for k, v in pairs(bp.tags) do merged[k] = v end
      end
      merged.wp_request_filters = bp.request_filters
      local real = mapping and mapping[bp.entity_number]
      -- Check the mapped source's prototype before trusting its settings: a mod
      -- (or the player mid-setup) can make the mapping point elsewhere (R118).
      if real and real.valid and real.name == bp.name then
        local data = pads.get_data(real)
        if data then
          merged.wp_fill = data.fill == true
          merged.wp_priority = data.priority or C.DEFAULT_PRIORITY
          merged.wp_read_stats = data.read_stats ~= false
          merged.wp_stat_signals = copy_stat_signals(data)
        end
      end
      out[#out + 1] = {
        entity_number = bp.entity_number,
        name = C.PLACER,
        position = bp.position,
        direction = C.DIR_BY_PAD[bp.name],
        quality = bp.quality,
        mirror = bp.mirror,
        tags = merged,
      }
    else
      -- Ordinary entry: keep it, minus every wire whose source or target is a
      -- converted pad (those references cannot survive the conversion).
      -- R124: BlueprintWire is {source_entity_number, source_wire_connector_id,
      -- target_entity_number, target_wire_connector_id} — the entity numbers live
      -- in fields 1 and 3. Field 2 is a small connector id, so testing it dropped
      -- unrelated wires whenever a pad was blueprint entity 1 or 2, and let a wire
      -- targeting a pad through with a connector the placer does not have.
      if type(bp.wires) == "table" then
        local kept = {}
        local dropped = false
        for _, wire in pairs(bp.wires) do
          if type(wire) == "table" and (converting[wire[1]] or converting[wire[3]]) then
            dropped = true
          else
            kept[#kept + 1] = wire
          end
        end
        if dropped then bp.wires = #kept > 0 and kept or nil end
      end
      out[#out + 1] = bp
    end
  end

  local wok, werr = pcall(function() holder.set_blueprint_entities(out) end)
  if not wok then
    log("wp-long-haul: could not store pad settings in the blueprint: " .. tostring(werr))
  end
end

-- Copy-paste between two pads (on_entity_settings_pasted) ---------------------------

-- fill, priority, read_stats and the four signal choices ride from source to
-- destination; the game copies the logistic requests and circuit settings itself.
-- Fires for any entity pair, so both ends must resolve to registered pads, and the
-- signal copy is re-validated (a pad record can predate the M8 validator).
function blueprints.on_settings_pasted(event)
  local source, destination = event.source, event.destination
  if not (source and destination) or source == destination then return end
  local from, to = pads.get_data(source), pads.get_data(destination)
  if not (from and to) then return end
  local fill = from.fill == true
  local priority = from.priority or C.DEFAULT_PRIORITY
  local groups = {"stats"}
  if fill ~= (to.fill == true) then groups[#groups + 1] = "fill" end
  if priority ~= (to.priority or C.DEFAULT_PRIORITY) then groups[#groups + 1] = "priority" end

  to.fill = fill
  to.priority = priority
  to.read_stats = from.read_stats ~= false
  to.stat_signals = copy_stat_signals(from)
  return to, groups
end

return blueprints
