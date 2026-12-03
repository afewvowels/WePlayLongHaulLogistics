-- [M9a] Blueprints and settings paste (issue #18, scripts/blueprints.lua).
-- Runs the SPEC M9a test plan, rows 1-4. A blueprint ghost is
-- surface.create_entity{name = "entity-ghost", inner_name = placer, tags = {...}}
-- built with ghost.revive{raise_revive = true}, which raises script_raised_revive.
-- Combinator readings happen 35 ticks after every pad has docked its drones
-- (statistics refresh every 30 ticks). Note pad A also gets 1 drone: with none
-- anywhere the "read_stats false outputs nothing" row would pass vacuously
-- (all-zero statistics emit no signals), so A must have something to say.
-- Saving a blueprint (on_player_setup_blueprint) can't run headless.

local C = require("common")
local test = { ticks = 1600 }

local SIG_ENT = "wp-long-haul-pad-signals"
local PAD_NAMES = {
  "wp-long-haul-pad-north", "wp-long-haul-pad-east",
  "wp-long-haul-pad-south", "wp-long-haul-pad-west",
}
local SIGNAL_A = { type = "virtual", name = "signal-A" }
local SIGNAL_B = { type = "virtual", name = "signal-B" }

local fp, fu = {}, {}   -- pad entities / unit numbers, keyed A B C S D
local steps = C.steps()

-- the pad's hidden signal combinator entity
local function comb(k)
  local p = fp[k]
  if not (p and p.valid) then return nil end
  return p.surface.find_entities_filtered({ name = SIG_ENT, position = p.position, radius = 2 })[1]
end

-- First-section output by signal name. A filter set to zero emits no signal.
local function out(k)
  local e = comb(k)
  if not (e and e.valid) then return nil end
  local m = {}
  local cb = e.get_control_behavior()
  if cb and cb.sections_count > 0 then
    local section = cb.get_section(1)
    for _, f in pairs(section and section.filters or {}) do
      if f.value and f.value.name and (f.min or 0) ~= 0 then
        m[f.value.name] = (m[f.value.name] or 0) + f.min
      end
    end
  end
  return m
end

local function show(m)
  if not m then return "no combinator" end
  local parts = {}
  for name, n in pairs(m) do parts[#parts + 1] = name .. "=" .. n end
  table.sort(parts)
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function matches(actual, expected)
  if not actual then return false end
  for name, count in pairs(expected) do
    if actual[name] ~= count then return false end
  end
  for name in pairs(actual) do
    if not expected[name] then return false end
  end
  return true
end

local function silent(k)
  local e = comb(k)
  if not e then return false end
  local cb = e.get_control_behavior()
  if cb then
    for index = 1, cb.sections_count do
      local section = cb.get_section(index)
      for _, filter in pairs(section and section.filters or {}) do
        if (filter.min or 0) ~= 0 then return false end
      end
    end
  end
  return true
end

-- a step that runs fn once, after waiting `wait` ticks
local function after(name, wait, fn)
  steps.add(name, wait + 80, function(t, waited)
    if waited < wait then return false end
    fn(t)
    return true
  end)
end

-- a step that waits until the pad reports exactly n docked drones
local function docked(k, n)
  steps.add("pad " .. k .. " docks " .. n .. " drones", 240, function(t)
    local pd = C.pad(t, fu[k])
    return pd ~= nil and pd.drones == n
  end)
end

-- Place a tagged placer ghost, revive it (script_raised_revive), and keep the
-- pad that stands there afterwards (the placer is swapped out inside the event).
local function build_ghost(t, key, pos, tags, dir)
  local g = t.surface.create_entity({
    name = "entity-ghost", inner_name = C.PLACER, position = pos,
    direction = dir or defines.direction.north, force = t.force, tags = tags,
  })
  if not (g and g.valid) then
    t.check(false, "the blueprint ghost for pad " .. key .. " could be created")
    return
  end
  g.revive({ raise_revive = true })
  local p = t.surface.find_entities_filtered({ name = PAD_NAMES, position = pos, radius = 2 })[1]
  if p and p.valid then
    fp[key], fu[key] = p, p.unit_number
  else
    t.check(false, "reviving the tagged ghost for pad " .. key .. " leaves a pad at "
      .. pos[1] .. ", " .. pos[2])
  end
end

function test.setup(t)
  -- Row 1: a fully tagged east-facing ghost at (40, 0).
  build_ghost(t, "A", { 40, 0 }, {
    wp_fill = true,
    wp_priority = 200,
    wp_read_stats = false,
    wp_stat_signals = { available = SIGNAL_A },
    wp_request_filters = {
      sections = {
        { index = 1, multiplier = 2,
          filters = { { index = 1, name = "iron-plate", quality = "normal", comparator = "=", count = 100 } } },
        { index = 2, multiplier = 1, active = false,
          filters = { { index = 1, name = "copper-plate", quality = "normal", comparator = "=", count = 50 } } },
      },
    },
  }, defines.direction.east)

  -- Row 2: a ghost carrying only the statistics tags, at (80, 0).
  build_ghost(t, "B", { 80, 0 }, {
    wp_read_stats = true,
    wp_stat_signals = { available = SIGNAL_A },
  })

  -- Row 3: an untagged ghost at (40, 40).
  build_ghost(t, "C", { 40, 40 }, nil)

  -- Row 4: two plainly built pads, paste source S and paste target D.
  local s = t.place(C.PAD, { 80, 40 })
  if s and s.valid then fp.S, fu.S = s, s.unit_number end
  local d = t.place(C.PAD, { 80, 80 })
  if d and d.valid then fp.D, fu.D = d, d.unit_number end
  if fu.S then
    C.call(t, "set_fill", fu.S, true)
    C.call(t, "set_priority", fu.S, 7)
    C.call(t, "set_stats", fu.S, true, { at_pad = SIGNAL_B })
  end

  -- Drones for the statistics readings: A 1, B 2, D 1 (S stays empty).
  if fp.A and fp.A.valid then C.inv(fp.A).insert({ name = C.DRONE, count = 1 }) end
  if fp.B and fp.B.valid then C.inv(fp.B).insert({ name = C.DRONE, count = 2 }) end
  if fp.D and fp.D.valid then C.inv(fp.D).insert({ name = C.DRONE, count = 1 }) end

  -- ------------------------------------------------------------ row 1 now
  local east = t.surface.find_entities_filtered({ name = "wp-long-haul-pad-east", position = { 40, 0 }, radius = 1 })
  t.equal(#east, 1, "the revived tagged ghost leaves an east-facing pad standing on its spot")
  local pa = C.pad(t, fu.A)
  t.equal(pa and pa.fill, true, "the wp_fill tag gives the new pad fill mode")
  t.equal(pa and pa.priority, 200, "the wp_priority tag gives the new pad priority 200")
  t.equal(pa and pa.direction, defines.direction.east, "pad() reports the east direction of its ghost")
  local sections = fp.A and fp.A.valid and fp.A.get_logistic_sections()
  local sec = sections and sections.get_section(1)
  local f1 = sec and sec.get_slot(1)
  t.check(f1 and f1.value ~= nil and f1.value.name == C.IRON and f1.min == 100,
    "wp_request_filters puts iron-plate with min 100 in slot 1 of the first logistic section"
      .. " (got " .. (f1 and (tostring(f1.value and f1.value.name) .. " min " .. tostring(f1.min)) or "no filter") .. ")")
  t.check(sec and sec.valid and sec.multiplier == 2 and sec.active == true,
    "the section keeps its tagged multiplier 2 and stays active"
      .. " (multiplier " .. tostring(sec and sec.valid and sec.multiplier) .. ", active " .. tostring(sec and sec.valid and sec.active) .. ")")

  local second = sections and sections.sections_count == 2 and sections.get_section(2)
  local copper = second and second.get_slot(1)
  t.check(second and second.active == false and copper and copper.value
      and copper.value.name == "copper-plate" and copper.min == 50,
    "the pad has exactly two request sections, with copper-plate min 50 in slot 1 of the inactive second section")

  -- ------------------------------------------------------------ row 3 now
  local pc = C.pad(t, fu.C)
  t.equal(pc and pc.fill, false, "a pad built from an untagged ghost gets the default spread mode")
  t.equal(pc and pc.priority, 50, "a pad built from an untagged ghost gets the default priority 50")

  -- ------------------------------------------------------------ row 4 now
  if fp.D and fp.D.valid and fp.S and fp.S.valid then
    C.call(t, "set_stats", fu.D, false, nil)
    fp.D.copy_settings(fp.S, t.player)
  else
    t.check(false, "both paste pads D and S exist to copy settings between")
  end
  local pd = C.pad(t, fu.D)
  t.equal(pd and pd.fill, true, "copy-paste carries fill mode from S to D")
  t.equal(pd and pd.priority, 7, "copy-paste carries priority 7 from S to D")
end

docked("A", 1)
docked("B", 2)
docked("D", 1)
after("rows 1, 2, 4: combinator readings one stats pass later", 35, function(t)
  t.check(silent("A"), "A's wp_read_stats=false tag took effect: its combinator outputs nothing"
    .. " (got " .. show(out("A")) .. ")")
  local mb = out("B")
  t.check(matches(mb, { ["signal-A"] = 2 }),
    "B builds its signals from the tags: only signal-A = 2 docked drones, none of the default signals"
      .. " (got " .. show(mb) .. ")")
  local md = out("D")
  t.check(matches(md, { ["signal-B"] = 1 }),
    "the pasted read_stats = true and at_pad signal choice drive D: only signal-B = 1"
      .. " (got " .. show(md) .. ")")
end)

test.at = {}
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

return test
