-- WePlay: Long Haul Logistics Drones (v2) — M9a (issue #18).
-- Blueprints and settings paste.
--  * Saving:  on_player_setup_blueprint turns every pad in the blueprint into a
--    wp-long-haul-pad-placer facing the pad's direction, carrying the tags
--    wp_fill / wp_priority / wp_read_stats / wp_stat_signals / wp_request_filters,
--    and clears the pad entry's own request_filters and bar (SPEC M9a). The pads
--    themselves are untouched. Headless tests cannot set up a blueprint, so this
--    half is checked by review and on the desktop (D4).
--  * Building: control.lua's one build handler returns the freshly registered pad
--    from pads.on_built and routes it here with the event's tags, so a placer
--    revived/built from a tagged ghost gets the tagged fill, priority, statistics
--    and request sections. No tags (plain build, script_raised_built) leaves the
--    M2 defaults.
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

-- One saved BlueprintLogisticFilter -> a LogisticFilter for section.set_slot, or nil
-- to skip it. The signal goes through the M8 validator, so an unknown prototype
-- (a removed mod's item), a bad quality or the drone item (M3/R107: bots must never
-- deliver drones, and wp_stat_signals could otherwise smuggle the item back as a
-- request) is dropped instead of raising in the build handler. 2.1.25's runtime
-- LogisticFilter has no comparator field (the blueprint format keeps one); a
-- BlueprintLogisticFilter's `count` is the section's `min`.
local function request_filter(saved)
  if type(saved) ~= "table" or type(saved.name) ~= "string" then return nil end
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
  local count = saved.count
  if type(count) ~= "number" or count < 1 or count ~= count then return nil end
  local filter = { value = signal, min = math.floor(count) }
  if type(saved.max_count) == "number" and saved.max_count >= 0 then filter.max = saved.max_count end
  return filter
end

-- Apply a wp_request_filters tag (BlueprintLogisticSections shape) to a pad: the
-- fresh pad's default manual section(s) go away and the saved sections come back,
-- in order, with each section's filters, multiplier and active flag. Named-group
-- sections are re-added to the group but their filters are skipped (R12): group
-- filters live in the force-wide shared group and set_slot there would edit every
-- other member of it. Every individual section write is guarded, so a tag nobody
-- hand-crafted (or a value the API rejects) costs that section, not the build.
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
      if type(saved) == "table" then
        local group = type(saved.group) == "string" and saved.group ~= "" and saved.group or nil
        local ok, section = pcall(function() return point.add_section(group) end)
        if ok and section then
          local multiplier = saved.multiplier
          if type(multiplier) == "number" and multiplier == multiplier and multiplier >= 1 then
            pcall(function() section.multiplier = math.floor(multiplier) end)
          end
          pcall(function() section.active = saved.active ~= false end)
          if not group and type(saved.filters) == "table" then
            for slot, saved_filter in ipairs(saved.filters) do
              local filter = request_filter(saved_filter)
              if filter then
                local index = saved_filter.index
                if type(index) ~= "number" or index < 1 then index = slot end
                pcall(function() section.set_slot(math.floor(index), filter) end)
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
-- "my blueprints" shelf, per the event docs).
local function blueprint_holder(event)
  local stack = event.stack
  if stack and stack.valid_for_read and stack.is_blueprint then return stack end
  local record = event.record
  if record and record.valid and record.type == "blueprint" then return record end
  return nil
end

function blueprints.on_setup_blueprint(event)
  local holder = blueprint_holder(event)
  if not holder then return end
  local entities = holder.get_blueprint_entities()
  if not entities then return end
  -- event.mapping: blueprint entity_number -> the real source entity (2.1.25), which
  -- is what resolves a blueprint entry to the pad record in storage.
  local mapping
  if event.mapping then
    local ok, got = pcall(function() return event.mapping.get() end)
    if ok and type(got) == "table" then mapping = got end
  end
  if not mapping then return end

  local changed = false
  for _, bp in ipairs(entities) do
    local direction = C.DIR_BY_PAD[bp.name]
    if direction then
      local real = mapping[bp.entity_number]
      local data = real and real.valid and pads.get_data(real) or nil
      if data then
        local ok = pcall(function()
          holder.set_blueprint_entity_tags(bp.entity_number, {
            wp_fill = data.fill == true,
            wp_priority = data.priority or C.DEFAULT_PRIORITY,
            wp_read_stats = data.read_stats ~= false,
            wp_stat_signals = copy_stat_signals(data),
            -- the pad's logistic sections exactly as the blueprint stored them
            wp_request_filters = bp.request_filters,
          })
          bp.name = C.PLACER
          bp.direction = direction
          -- the placer carries the requests through the tag instead
          bp.request_filters = nil
          bp.bar = nil
        end)
        if ok then changed = true else
          log("wp-long-haul: could not tag blueprint pad entity " .. tostring(bp.entity_number))
        end
      end
    end
  end
  if changed then holder.set_blueprint_entities(entities) end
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
  to.fill = from.fill == true
  to.priority = from.priority or C.DEFAULT_PRIORITY
  to.read_stats = from.read_stats ~= false
  to.stat_signals = copy_stat_signals(from)
end

return blueprints
