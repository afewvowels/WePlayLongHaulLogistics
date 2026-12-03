-- [M5a] Dispatcher: shortfalls and suppliers (issue #13, part of #6).
-- Checks are tagged [M5a] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- One scenario per rule, each in its own corner of the map. Every scenario uses its OWN ITEM, so the
-- pads of all scenarios can coexist while dispatch passes also run on their own (M5c automates them):
-- a shortfall of item X can only ever be supplied by pads that stock X, which only exist in scenario X.
-- Suppliers hold a single docked drone and, except for S13, every shortfall fits in one drone's load
-- (Cargo capacity 1 is researched: 250 kg payload, so >= 100 of every item used here), so M5c's load
-- modes cannot change the results. S13 is the deliberate exception that proves the payload cap; it is
-- still independent of M5c because its supplier has exactly ONE docked drone: fill gives
-- min(ipd, shortfall, stock) and spread gives ceil(shortfall / 1) capped at ipd — the same load.
-- Suppliers are left unpowered, so dispatch jobs stay queued on the runway (like send() did in M4)
-- until a scenario needs a flight. S1 powers sa to verify delivery; S5 powers s5a to test airborne cargo.
local C = require("common")
local DRONE = C.DRONE
local test = { ticks = 6000 }

function test.setup(t)
  -- payload 250 kg per drone: one drone carries at least 100 of every item below except S13's
  local tech = t.force.technologies["wp-long-haul-cargo-capacity-1"]
  if tech then tech.researched = true end
end

-- One distinct cargo per scenario, all vanilla items. (Item weights come back in grams, e.g.
-- uranium-238 weighs 50000 g = 50 kg, so one drone carries exactly floor(payload / weight).)
local IT = {
  s1  = C.IRON,               -- a shortfall becomes a job on the nearest supplier's runway
  s2  = "copper-plate",       -- stock held in the pad counts off the request
  s3  = "coal",               -- a shortfall of zero or less sends nothing
  s4  = "stone",              -- drone requests are ignored
  s5  = "plastic-bar",        -- cargo already flying to the pad counts too
  s6  = "sulfur",             -- pad stock and own-network stock are each counted once
  s7  = "steel-plate",        -- a pad on the requester's own robot network never supplies
  s8  = "electronic-circuit", -- a requesting pad on a network that cannot top it up does not supply
  s9  = "copper-cable",       -- ...but a requesting pad whose network tops it up may supply
  s10 = "iron-gear-wheel",    -- a supplier needs a docked drone AND the item in stock
  s11 = "iron-stick",         -- stock limit, next supplier, stop once covered; dispatch-created
                              -- cargo counts as inbound (proved by a second pass)
  s12 = "solid-fuel",         -- section 2: running out of suppliers mid-request
  s12p = "pipe",              -- section 1: a second request served in the same pass
  s13 = "uranium-238",        -- payload cap: 50 kg each, so one drone carries far less than asked
  s15 = "stone-brick",        -- requests add up across active sections and multipliers (R43)
  s16 = "iron-ore",           -- one supplier sends one drone per load in a single pass (R42)
}

-- Scenario layouts. Pads are >= 12 tiles apart; a roboport's logistics radius is 25 tiles, so every
-- pad not meant to be on a network sits >= 31 tiles from every roboport.
-- rp8 is S8's network: it holds ONLY s8a, so s8a's robot network has no electronic-circuit outside
-- the pad. r8 (25 tiles from s8a, 37 from rp8) and s8b (39 from r8, 72 from rp8) stay outside it:
-- a dispatcher that only asks "does this supplier have a network?" rather than "does that network
-- hold the item outside the pad?" would wrongly skip s8a... and then s8b's distance from r8 still
-- fails it, because s8a is the NEARER pad: a correct nearest-first dispatcher must reach for s8a
-- first and ship nothing unless it applies the top-up rule.
local POS = {
  r1 = { -80, -80 }, sa = { -20, -80 }, sb = { 20, -80 },
  r2 = { -80, -30 }, s2s = { -60, -30 },
  r3 = { -80, 10 },  s3s = { -60, 10 },
  r4 = { -80, 50 },  s4a = { -60, 50 }, s4b = { -80, 75 },
  r5 = { -40, 80 },  s5a = { 35, 60 },  s5b = { -20, 65 },
  r6 = { 10, 80 },   s6s = { 55, 88 },
  r7 = { 75, 58 },   s7b = { 87, 58 },  s7c = { 55, 35 },
  r8 = { 25, -25 },  s8a = { 0, -25 },  s8b = { 60, -40 },
  r9 = { -30, 10 },  s9a = { -10, 30 }, s9b = { 25, 55 },
  r10 = { 30, -60 }, a10 = { 30, -45 }, b10 = { 40, -60 }, c10 = { 50, -60 },
  r11 = { 80, -80 }, s11a = { 80, -60 }, s11b = { 65, -45 }, s11c = { 50, -25 },
  r12 = { 55, -10 }, s12s = { 70, -15 }, s12p = { 40, 5 },
  r13 = { -80, 90 }, s13 = { -60, 75 },
  ox = { -75, -80 },  -- same spot 5 tiles from r1, but on ANOTHER surface
  r15 = { -50, 30 }, s15 = { -50, -5 },   -- added after review (R43): no network, >= 31 tiles from roboports
  r16 = { -45, -55 }, s16 = { -45, -40 }, -- added after review (R42): no network
}
local ROBO = { rp6 = { 16, 85 }, ch6 = { 16, 81 }, rp7 = { 81, 62 }, rp8 = { -12, -20 },
               rp9 = { 0, 35 }, ch9 = { 4, 38 } }
local PADS = {
  "r1", "sa", "sb", "r2", "s2s", "r3", "s3s", "r4", "s4a", "s4b",
  "r5", "s5a", "s5b", "r6", "s6s", "r7", "s7b", "s7c", "r8", "s8a", "s8b",
  "r9", "s9a", "s9b", "r10", "a10", "b10", "c10", "r11", "s11a", "s11b", "s11c",
  "r12", "s12s", "s12p", "r13", "s13", "ox", "r15", "s15", "r16", "s16",
}

-- What goes into each pad's chest at placement.
local GIVE = {
  sa  = { { IT.s1, 200 }, { DRONE, 1 } },
  sb  = { { IT.s1, 200 }, { DRONE, 1 } },
  ox  = { { IT.s1, 200 }, { DRONE, 1 } },
  r2  = { { IT.s2, 40 } },
  s2s = { { IT.s2, 100 }, { DRONE, 1 } },
  r3  = { { IT.s3, 100 } },
  s3s = { { IT.s3, 150 }, { DRONE, 1 } },
  s4a = { { IT.s4, 150 }, { DRONE, 1 } },
  -- s4b gets its drones later, against its real capacity (see the top-up step): docked to the brim,
  -- yet with spare drone ITEMS left in the chest, so a dispatcher that honours drone requests has
  -- everything it needs to fail the S4 check.
  s5a = { { IT.s5, 200 }, { DRONE, 1 } },
  s5b = { { IT.s5, 100 }, { DRONE, 1 } },
  r6  = { { IT.s6, 20 } },
  s6s = { { IT.s6, 100 }, { DRONE, 1 } },
  s7b = { { IT.s7, 20 }, { DRONE, 1 } },
  s7c = { { IT.s7, 100 }, { DRONE, 1 } },
  s8a = { { IT.s8, 150 }, { DRONE, 1 } },
  s8b = { { IT.s8, 150 }, { DRONE, 1 } },
  s9a = { { IT.s9, 100 }, { DRONE, 1 } },
  s9b = { { IT.s9, 100 }, { DRONE, 1 } },
  a10 = { { DRONE, 1 } },
  b10 = { { IT.s10, 100 } },
  c10 = { { IT.s10, 100 }, { DRONE, 1 } },
  s11a = { { IT.s11, 30 }, { DRONE, 1 } },
  s11b = { { IT.s11, 100 }, { DRONE, 1 } },
  s11c = { { IT.s11, 100 }, { DRONE, 1 } },
  s12s = { { IT.s12, 30 }, { DRONE, 1 } },
  s12p = { { IT.s12p, 100 }, { DRONE, 1 } },
  r15 = { { IT.s15, 10 } },
  s15 = { { IT.s15, 200 }, { DRONE, 1 } },
  s16 = { { DRONE, 2 } },               -- its iron ore comes later, against the real payload (S16's step)
  -- s13 gets ipd + 10 of the heavy item later, against its real payload (see its step).
}
-- Drones that must be DOCKED (not lying in the chest) before dispatching. s4b is not listed (it
-- fills to capacity in its own step) and neither is s13 (one drone, also its own step); by M6,
-- rebalancing may later send surplus drones home, which is why queue checks are deltas.
local DOCK = {
  sa = 1, sb = 1, ox = 1, s2s = 1, s3s = 1, s4a = 1,
  s5a = 1, s5b = 1, s6s = 1, s7b = 1, s7c = 1,
  s8a = 1, s8b = 1, s9a = 1, s9b = 1, a10 = 1, c10 = 1,
  s11a = 1, s11b = 1, s11c = 1, s12s = 1, s12p = 1, s15 = 1, s16 = 2,
}

local fp, fu = {}, {}   -- entities and unit numbers by key
local other = nil       -- the second surface
local sent5 = {}        -- one-shot guard for the S5 send()
local ipd13 = nil       -- items one drone carries of S13's heavy item, from the real payload
local stocked13 = false
local ipd16 = nil       -- items one drone carries of S16's iron ore
local stocked16 = false

local function pad(t, k) return C.pad(t, fu[k]) end
local function inv(t, k, item) return C.inv_count(fp[k], item) end
local function dispatch(t) return C.call(t, "dispatch") end
local function flights(t) return C.call(t, "flights") end
local function put(e, item, n)
  e.get_inventory(defines.inventory.chest).insert({ name = item, count = n })
end
-- Is a (manual) drone request still sitting in the pad's first logistic section right now?
local function has_drone_request(pad_e)
  local sections = pad_e.get_logistic_sections()
  local sec = sections and sections.get_section(1)
  if not sec then return false end
  for _, f in pairs(sec.filters) do
    local v = f.value
    local name = type(v) == "table" and v.name or v
    if name == DRONE and (f.min or 0) > 0 then return true end
  end
  return false
end
-- Append a request in section 2 while preserving section 1.
local function request_in_section2(pad_e, item, count)
  local rp = pad_e.get_requester_point()
  if not rp then return nil end
  if rp.sections_count < 1 then rp.add_section() end   -- section 1 must exist
  local sec = rp.add_section()                          -- appended: this is section 2
  if sec then sec.set_slot(1, { value = item, min = count }) end
  return sec
end
-- The pad prototype registers itself through raise_built; create_entity (not t.place) so nothing
-- gets nudged off its requested spot by find_non_colliding_position.
local function mkpad(t, surface, pos)
  return surface.create_entity({ name = C.PAD, position = pos, force = t.force, raise_built = true })
end

local steps = C.steps()
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

-- ------------------------------------------------------------------ setup
steps.add("build every scenario: pads, cargo, three roboport networks and a second surface", 40, function(t)
  for _, k in pairs(PADS) do
    if k == "ox" then
      other = game.create_surface("wp-m5a-other", { seed = 1337 })
      other.request_to_generate_chunks(POS.ox, 2)
      other.force_generate_chunk_requests()
      local pad_e = mkpad(t, other, POS.ox)
      if pad_e and pad_e.valid then
        fp[k], fu[k] = pad_e, pad_e.unit_number
        for _, g in pairs(GIVE[k]) do put(pad_e, g[1], g[2]) end
      end
    else
      local pad_e = mkpad(t, t.surface, POS[k])
      if pad_e and pad_e.valid then
        fp[k], fu[k] = pad_e, pad_e.unit_number
        for _, g in pairs(GIVE[k] or {}) do put(pad_e, g[1], g[2]) end
      end
    end
  end
  -- S6 network: requester r6 + a passive provider holding part of the wanted item.
  local rp6 = t.surface.create_entity({ name = "roboport", position = ROBO.rp6, force = t.force, raise_built = true })
  local ch6 = t.surface.create_entity({ name = "passive-provider-chest", position = ROBO.ch6, force = t.force, raise_built = true })
  if ch6 and ch6.valid then put(ch6, IT.s6, 30) end
  -- S7 network: requester r7 + supplier-candidate s7b inside it; s7c sits outside it.
  t.surface.create_entity({ name = "roboport", position = ROBO.rp7, force = t.force, raise_built = true })
  -- S8 network: ONLY s8a inside it (its electronic-circuit is all inside the pad), so s8a's network
  -- holds none of the item outside the pad; r8 and s8b are deliberately outside.
  t.surface.create_entity({ name = "roboport", position = ROBO.rp8, force = t.force, raise_built = true })
  -- S9 network: s9a + a passive provider that tops s9a up; r9 and s9b stay outside it.
  t.surface.create_entity({ name = "roboport", position = ROBO.rp9, force = t.force, raise_built = true })
  local ch9 = t.surface.create_entity({ name = "passive-provider-chest", position = ROBO.ch9, force = t.force, raise_built = true })
  if ch9 and ch9.valid then put(ch9, IT.s9, 200) end
  return true
end)

steps.add("every scenario pad is registered", 20, function(t)
  local missing = {}
  for _, k in pairs(PADS) do
    if not pad(t, k) then missing[#missing + 1] = k end
  end
  t.check(#missing == 0, "every scenario pad is registered: remote pad() answers for all of them"
    .. (#missing > 0 and " (missing: " .. table.concat(missing, ", ") .. ")" or ""))
  return true
end)

steps.add("all supplier drones are docked", 300, function(t)
  for k, want in pairs(DOCK) do
    local p = pad(t, k)
    if not (p and p.drones == want) then return false end
  end
  -- documentation, never pass/fail: the real weights behind the per-drone-load assumption above
  local p = pad(t, "sa")
  local ws = {}
  for _, k in pairs({ "s1", "s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9", "s10", "s11", "s12", "s12p" }) do
    local w = prototypes.item[IT[k]].weight
    ws[#ws + 1] = IT[k] .. "=" .. tostring(w) .. "g(" .. tostring(p and w and math.floor(p.payload / w)) .. "/drone)"
  end
  t.log("payload " .. tostring(p and p.payload) .. " g; " .. table.concat(ws, ", "))
  return true
end)

-- S13's precondition: the heavy item's exact per-drone load, computed from the real payload.
steps.add("s13 docks one drone and holds ten more than one drone's load of uranium-238", 200, function(t)
  local p = pad(t, "s13")
  local w = p and prototypes.item[IT.s13].weight
  if p and p.payload and w and w > 0 and not ipd13 then
    ipd13 = math.max(1, math.floor(p.payload / w))
    t.log("uranium-238 weighs " .. tostring(w) .. " g, payload " .. tostring(p.payload)
      .. " g -> one drone carries " .. tostring(ipd13))
  end
  if not ipd13 then return false end
  if not stocked13 then
    put(fp.s13, IT.s13, ipd13 + 10)
    put(fp.s13, DRONE, 1)
    stocked13 = true
  end
  return p.drones == 1 and inv(t, "s13", IT.s13) == ipd13 + 10
end)

-- ---------------------------------------------------------------- S1
steps.add("a dispatch pass turns the request into one job on the nearest same-surface supplier", 60, function(t)
  C.set_power(t, fp.sa, 0)
  C.set_power(t, fp.sb, 0)
  C.request(fp.r1, { [IT.s1] = 100 })
  dispatch(t)
  local sa, sb, r1 = pad(t, "sa"), pad(t, "sb"), pad(t, "r1")
  t.check(sa and sa.queue == 1 and sa.drones == 0 and sb and sb.queue == 0 and sb.drones == 1,
    "the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched")
  t.check(sa and inv(t, "sa", IT.s1) == 100 and r1 and r1.inbound_drones == 1,
    "the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1")
  local ox = pad(t, "ox")
  t.check(ox and ox.queue == 0 and ox.drones == 1 and inv(t, "ox", IT.s1) == 200
    and sa and inv(t, "sa", IT.s1) == 100,
    "the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships")
  return true
end)

steps.add("the dispatch-created job lands at r1", 1500, function(t)
  C.set_power(t, fp.sa, 2000000)
  return inv(t, "r1", IT.s1) >= 100
end)

steps.add("check the delivered cargo and cleared inbound count", 60, function(t)
  local r1 = pad(t, "r1")
  t.check(inv(t, "r1", IT.s1) == 100 and r1 and r1.inbound_drones == 0,
    "the job dispatch queued delivers exactly the 100 iron plates to r1")
  return true
end)

-- ---------------------------------------------------------------- S2
steps.add("stock held in the pad counts against the request", 60, function(t)
  C.set_power(t, fp.s2s, 0)
  C.request(fp.r2, { [IT.s2] = 100 })
  dispatch(t)
  t.equal(inv(t, "s2s", IT.s2), 40, "with 40 already held in the pad, only the 60 short are shipped (100 - 40)")
  return true
end)

-- ---------------------------------------------------------------- S3
steps.add("zero shortfall sends nothing", 60, function(t)
  C.set_power(t, fp.s3s, 0)
  C.request(fp.r3, { [IT.s3] = 100 })
  dispatch(t)
  local s3 = pad(t, "s3s")
  t.check(s3 and s3.queue == 0 and s3.drones == 1 and inv(t, "s3s", IT.s3) == 150,
    "a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere")
  return true
end)

-- ---------------------------------------------------------------- S4
-- S4's precondition: drone slots FULL but spare drone ITEMS in the chest, so s4b is a perfectly
-- eligible supplier for a drone request and only ignoring drone requests can keep it idle.
-- Keeps topping up every poll: from M6 on, rebalance may fly s4b's surplus home mid-wait.
steps.add("s4b's slots are full and spare drones still sit in its chest", 200, function(t)
  local p = pad(t, "s4b")
  if not (p and p.capacity) then return false end
  local in_chest = inv(t, "s4b", DRONE)
  local need = p.capacity + 5 - p.drones - in_chest
  if need > 0 then put(fp.s4b, DRONE, need) end
  return p.drones == p.capacity and in_chest == 5
end)

steps.add("drone requests are ignored", 60, function(t)
  C.set_power(t, fp.s4a, 0)
  C.set_power(t, fp.s4b, 0)
  -- compare against the state just before the pass: by M6, rebalance may have queued its own
  -- (empty) jobs on s4b's runway, and those are not this dispatch's doing
  local s4a0, s4b0, r40 = pad(t, "s4a"), pad(t, "s4b"), pad(t, "r4")
  local qa, qb, inb = (s4a0 and s4a0.queue) or 0, (s4b0 and s4b0.queue) or 0, (r40 and r40.inbound_drones) or 0
  C.request(fp.r4, { [IT.s4] = 50, [DRONE] = 20 })
  -- set and dispatch in the SAME tick, and assert the drone request is still there at dispatch:
  -- M3 strips it on its own 30-tick bookkeeping, and a dispatcher must see the full request table
  local drone_req = has_drone_request(fp.r4)
  dispatch(t)
  local s4a, s4b, r4 = pad(t, "s4a"), pad(t, "s4b"), pad(t, "r4")
  t.check(drone_req
    and s4a and s4a.queue == qa + 1 and inv(t, "s4a", IT.s4) == 100
    and s4b and s4b.queue == qb and inv(t, "s4b", DRONE) == 5
    and r4 and r4.inbound_drones == inb + 1,
    "drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: "
    .. "the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its "
    .. "chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound")
  return true
end)

-- ---------------------------------------------------------------- S5
steps.add("fly 60 plastic to r5 with send()", 600, function(t)
  C.set_power(t, fp.s5a, 2000000)
  if not sent5.queued then
    sent5.base = flights(t) or 0       -- flights already in the air, so an unrelated one can't count (R44)
    t.equal(C.call(t, "send", fu.s5a, fu.r5, IT.s5, 60), true, "send() accepts S5's 60-plastic delivery")
    sent5.queued = true
    return false
  end
  -- done only once THIS job has taken off: runway clear and one more drone in the air (no landing escape)
  local s5a = pad(t, "s5a")
  return s5a and s5a.queue == 0 and (flights(t) or 0) >= sent5.base + 1
end)

steps.add("cargo already flying to the pad counts against the shortfall", 60, function(t)
  C.set_power(t, fp.s5b, 0)
  local r5 = pad(t, "r5")
  t.check((flights(t) or 0) >= (sent5.base or 0) + 1 and inv(t, "r5", IT.s5) == 0
    and r5 and r5.inbound_drones == 1,
    "before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)")
  C.request(fp.r5, { [IT.s5] = 100 })
  dispatch(t)
  t.equal(inv(t, "s5b", IT.s5), 60, "with 60 already inbound, dispatch ships only the remaining 40 (100 - 60)")
  return true
end)

-- ---------------------------------------------------------------- S6
steps.add("pad stock and own-network stock are each counted once", 60, function(t)
  C.set_power(t, fp.s6s, 0)
  C.request(fp.r6, { [IT.s6] = 100 })
  dispatch(t)
  t.equal(inv(t, "s6s", IT.s6), 50, "of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped")
  return true
end)

-- ---------------------------------------------------------------- S7
steps.add("a pad on the requester's network never supplies it", 60, function(t)
  C.set_power(t, fp.s7b, 0)
  C.set_power(t, fp.s7c, 0)
  C.request(fp.r7, { [IT.s7] = 40 })
  dispatch(t)
  local s7b = pad(t, "s7b")
  t.check(s7b and s7b.queue == 0 and s7b.drones == 1 and inv(t, "s7b", IT.s7) == 20
    and inv(t, "s7c", IT.s7) == 80,
    "the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)")
  return true
end)

-- ---------------------------------------------------------------- S8
steps.add("a requesting pad whose network holds none of the item does not supply", 60, function(t)
  C.set_power(t, fp.s8a, 0)
  C.set_power(t, fp.s8b, 0)
  C.request(fp.r8, { [IT.s8] = 100 })
  C.request(fp.s8a, { [IT.s8] = 50 })
  dispatch(t)
  local s8a = pad(t, "s8a")
  t.check(s8a and s8a.drones == 1 and s8a.queue == 0 and inv(t, "s8a", IT.s8) == 150
    and inv(t, "s8b", IT.s8) == 50,
    "the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it "
    .. "outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther "
    .. "non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too")
  return true
end)

-- ---------------------------------------------------------------- S9
steps.add("a requesting pad whose network tops it up may still supply", 60, function(t)
  C.set_power(t, fp.s9a, 0)
  C.set_power(t, fp.s9b, 0)
  C.request(fp.r9, { [IT.s9] = 60 })
  C.request(fp.s9a, { [IT.s9] = 50 })
  dispatch(t)
  local s9a, s9b = pad(t, "s9a"), pad(t, "s9b")
  t.check(s9a and s9a.queue == 1 and s9a.drones == 0 and inv(t, "s9a", IT.s9) == 40
    and s9b and s9b.queue == 0 and s9b.drones == 1 and inv(t, "s9b", IT.s9) == 100,
    "the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched")
  return true
end)

-- ---------------------------------------------------------------- S10
steps.add("a supplier needs a docked drone AND the item in stock", 60, function(t)
  C.set_power(t, fp.a10, 0)
  C.set_power(t, fp.b10, 0)
  C.set_power(t, fp.c10, 0)
  C.request(fp.r10, { [IT.s10] = 100 })
  dispatch(t)
  local a10, b10 = pad(t, "a10"), pad(t, "b10")
  t.check(a10 and a10.queue == 0 and a10.drones == 1
    and b10 and b10.queue == 0 and b10.drones == 0
    and inv(t, "c10", IT.s10) == 0,
    "the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100")
  return true
end)

-- ---------------------------------------------------------------- S11
steps.add("one job per drone across suppliers: stock limit, next supplier, stop once covered", 60, function(t)
  C.set_power(t, fp.s11a, 0)
  C.set_power(t, fp.s11b, 0)
  C.set_power(t, fp.s11c, 0)
  local s11c0 = pad(t, "s11c")
  local w = prototypes.item[IT.s11].weight
  -- precondition, documentation only: iron-stick (0.5 kg) is light enough that one drone covers 100
  t.log("iron-stick " .. tostring(w) .. " g at payload " .. tostring(s11c0 and s11c0.payload)
    .. " g -> " .. tostring(s11c0 and w and math.floor(s11c0.payload / w)) .. " per drone")
  C.request(fp.r11, { [IT.s11] = 100 })
  dispatch(t)
  t.check(inv(t, "s11a", IT.s11) == 0 and inv(t, "s11b", IT.s11) == 30,
    "nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)")
  local c, r11 = pad(t, "s11c"), pad(t, "r11")
  t.check(c and c.queue == 0 and c.drones == 1 and inv(t, "s11c", IT.s11) == 100
    and r11 and r11.inbound_drones == 2,
    "sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones")
  -- Second pass in the same tick: s11a/s11b's docked drones are still tied up on the unpowered
  -- runway, so only an inbound count of the CARGO the first pass queued (30 + 70) can keep this
  -- pass from loading a third drone from s11c to top r11 up again.
  dispatch(t)
  local c2, r11b = pad(t, "s11c"), pad(t, "r11")
  t.check(c2 and c2.queue == 0 and c2.drones == 1 and inv(t, "s11c", IT.s11) == 100
    and r11b and r11b.inbound_drones == 2,
    "a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its "
    .. "suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 "
    .. "still counts exactly two inbound drones")
  return true
end)

-- ---------------------------------------------------------------- S12
steps.add("sending stops when the suppliers run out; requests in every section count", 60, function(t)
  C.set_power(t, fp.s12s, 0)
  C.set_power(t, fp.s12p, 0)
  -- One pass serves both sections of r12, including the solid fuel request it can only partially fill.
  C.request(fp.r12, { [IT.s12p] = 50 })
  local sec = request_in_section2(fp.r12, IT.s12, 100)
  dispatch(t)
  local s12s, s12p, r12 = pad(t, "s12s"), pad(t, "s12p"), pad(t, "r12")
  t.check(sec and sec.index == 2
    and s12s and s12s.queue == 1 and s12s.drones == 0 and inv(t, "s12s", IT.s12) == 0
    and s12p and s12p.queue == 1 and s12p.drones == 0 and inv(t, "s12p", IT.s12p) == 50
    and r12 and r12.inbound_drones == 2,
    "one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel "
    .. "toward the 100 requested in section 2, with two drones inbound")
  return true
end)

-- ---------------------------------------------------------------- S13
steps.add("one drone never carries more than its payload allows", 60, function(t)
  C.set_power(t, fp.s13, 0)
  C.request(fp.r13, { [IT.s13] = ipd13 + 1 })
  dispatch(t)
  local s13, r13 = pad(t, "s13"), pad(t, "r13")
  -- min(items per drone, shortfall, stock) = ipd: exactly a full drone load leaves the supplier,
  -- not the ipd + 1 that were asked for and not the ipd + 10 it holds.
  t.check(s13 and s13.queue == 1 and s13.drones == 0
    and inv(t, "s13", IT.s13) == 10 and r13 and r13.inbound_drones == 1,
    "capped at items per drone: r13 asks for " .. tostring(ipd13 + 1) .. " uranium-238, the supplier holds "
    .. tostring(ipd13 + 10) .. ", and exactly one drone load of " .. tostring(ipd13)
    .. " is taken out (stock " .. tostring(ipd13 + 10) .. " -> 10), one job queued, one drone inbound")
  return true
end)

-- ---------------------------------------------------------------- S15 (added after review, R43)
steps.add("requests add up across active sections and multipliers; inactive sections don't count", 60, function(t)
  C.set_power(t, fp.s15, 0)
  local sections = fp.r15.get_logistic_sections()
  local first = sections.get_section(1) or sections.add_section()
  first.set_slot(1, { value = IT.s15, min = 30 })
  local doubled = sections.add_section()
  doubled.set_slot(1, { value = IT.s15, min = 20 })
  doubled.multiplier = 2
  local off = sections.add_section()
  off.set_slot(1, { value = IT.s15, min = 500 })
  off.active = false
  dispatch(t)
  t.equal(inv(t, "s15", IT.s15), 140,
    "r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks "
    .. "for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140)")
  return true
end)

-- ---------------------------------------------------------------- S16 (added after review, R42)
steps.add("s16 docks two drones and holds two drone loads of iron ore plus 5", 200, function(t)
  local p = pad(t, "s16")
  local w = prototypes.item[IT.s16].weight
  if p and p.payload and w and w > 0 and not ipd16 then
    ipd16 = math.max(1, math.floor(p.payload / w))
    t.log("iron-ore weighs " .. tostring(w) .. " g -> one drone carries " .. tostring(ipd16))
  end
  if not ipd16 then return false end
  if not stocked16 then
    put(fp.s16, IT.s16, 2 * ipd16 + 5)
    stocked16 = true
  end
  return p.drones == 2 and inv(t, "s16", IT.s16) == 2 * ipd16 + 5
end)

steps.add("one supplier sends a drone per load in a single pass", 60, function(t)
  C.set_power(t, fp.s16, 0)
  C.request(fp.r16, { [IT.s16] = 2 * ipd16 })
  dispatch(t)
  local s16, r16 = pad(t, "s16"), pad(t, "r16")
  t.check(s16 and s16.queue == 2 and s16.drones == 0 and inv(t, "s16", IT.s16) == 5
    and r16 and r16.inbound_drones == 2,
    "r16 asks for exactly two drone loads (" .. tostring(2 * ipd16) .. " iron ore) and the only supplier has "
    .. "two docked drones: one pass queues two jobs of " .. tostring(ipd16) .. ", leaves 5 behind, and r16 "
    .. "counts two inbound drones")
  return true
end)

return test
