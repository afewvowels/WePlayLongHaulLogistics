-- [M5b] Dispatcher: priorities and taking turns (issue #14, part of #6).
-- Checks are tagged [M5b] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- One scenario per rule, each in its own corner of the map, each on its OWN ITEM (like M5a), so the
-- reference build's automatic 60-tick passes and its M6 rebalancer cannot disturb an unrelated
-- scenario. Rules under test, for the case "there aren't enough drones for every shortfall":
--   * a higher-priority pad (0-255, default 50) is served first, all of them before any
--     lower-priority pad. A priority-0 pad is served once higher pads have no shortfall;
--   * within one priority, pads take turns: one drone per pad per round, until no pad can get
--     another; within a pad, its requests take turns the same way;
--   * the pad and the request that go first rotate from one pass to the next;
--   * remote set_priority(unit, p) changes the pad, and pad() reports priority.
--
-- Fairness devices:
--   - Suppliers hold at most 2 docked drones (M6's reserve is 2, so its rebalancer can never
--     strip a mid-wait supplier), every pad runs unpowered (C.set_power(..., 0) before each pass)
--     so queued jobs stay on the runway: queue counts, inbound counts and supplier stocks freeze.
--   - Requests are set and the pass is run in the SAME tick, so no automatic pass can spend the
--     scenario's stock before the first explicit dispatch().
--   - Cross-pass rotation runs both passes in one step call (same tick): the two dispatches are
--     consecutive passes of the implementation's rotation. Before the deciding pass B, the two
--     competitors' shortfalls are LEVELLED (one drone and one load sent to the pass-A loser by
--     send() in S5; the served item's request raised by one load in S6b), so the only thing that
--     can still pick the pass-A-skipped pad is the rotation itself - a dispatcher that always
--     starts at the same pad, or at the biggest shortfall with a fixed tie-break, fails pass B.
--     (A "biggest shortfall, fixed tie-break" dispatcher would pass if the shortfalls stayed
--     unequal, which is why pass A's winner is never assumed and never needed.)
--   - The current mod (M5a's storage-order dispatcher) must fail the priority/rotation checks, so
--     in every order-sensitive story the pad or slot it would wrongly favour is built/loaded
--     FIRST: l2 before h2 (S2), m before n (S4b), the slot-1 item as r6b's first request slot
--     (S6b), q07 before q50 before q255 (S7).
--   - S5 runs BEFORE any later scenario can create leftover requests at the default priority 50,
--     so during S5 the only 50-priority pads with needs are p15 and p25 and the pass-to-pass
--     alternation is forced. S2/S4/S4b use priorities 40/120/200, which keeps them out of that group;
--     later scenarios leave only needs whose suppliers have no drone+stock, so they never ship.
--   - S6 has two drones at the nearer supplier and one at the farther supplier. The nearer
--     supplier's remaining stock shows whether both requests had a turn before the second round.
--   - S7 uses one docked drone and one steel load per pass. The first pass starts with all
--     three requests active. Each of the next two steps inserts one drone and polls for docking.
--   - L is the item's full drone load, computed from payload and weight. The stock and request
--     sizes keep the expected shipments the same in both M5c load modes.
local C = require("common")
local DRONE = C.DRONE
local test = { ticks = 3000 }

function test.setup(t)
  -- payload 250 kg (capacity tier 1), like M5a; the per-item loads come from pad() anyway
  local tech = t.force.technologies["wp-long-haul-cargo-capacity-1"]
  if tech then tech.researched = true end
end

-- One distinct cargo per scenario (all vanilla items with weights, M5a's verified list).
local IT = {
  s1 = C.IRON,          -- set_priority + pad().priority reporting
  s2 = "copper-plate",  -- higher priority served first (S2)
  s4 = "coal",          -- equal priority: one drone per pad per round, until none can get another
  s4b = "electronic-circuit", -- two equal-priority pads share two drones
  s5 = "stone",         -- the pad that goes first rotates from pass to pass (S5)
  s6a = "plastic-bar",  -- within a pad, its requests take turns (S6)
  s6b = "sulfur",
  s6x = "iron-gear-wheel", -- S6b slot 1: requests take turns ACROSS passes
  s6y = "solid-fuel",      -- S6b slot 2
  s7 = "steel-plate",   -- 255 / 50 / 0 across three passes (S7)
}

-- Scenario layouts: pads >= 12 tiles apart, no roboports anywhere (no logistics networks in this
-- file, so every pad always qualifies as a supplier; M5a covered the network rules).
-- Creation order matters for the pre-M5b FAIL proof (see the header), so within a story the pad
-- M5a's storage order would wrongly favour is built first. h5 is S5's one-drone courier, far from
-- s5s and from both competitors; x6s is S6b's NEARER supplier, y6s the farther one.
local POS = {
  s1pad = { 85, 85 },
  l2    = { -68, 60 }, ss2 = { -80, 60 }, h2 = { -30, 60 },
  a4    = { 60, 20 },  b4  = { 60, 36 },  c4 = { 74, 28 }, s4s = { 44, 28 }, t4s = { 44, 44 },
  m     = { 48, -40 }, n = { 72, -40 }, s4bs = { 60, -40 },
  p15   = { -45, -60 }, p25 = { -62, -44 }, s5s = { -45, -45 }, h5 = { 0, -72 },
  r6    = { -45, 5 },  s6s = { -62, 5 }, s6t = { -82, 5 },
  r6b   = { 60, 60 },  x6s = { 60, 74 },  y6s = { 44, 60 },
  q07   = { 5, 80 },   q50 = { 30, 64 },  q255 = { 45, 92 }, s7s = { 20, 79 },
}
local PADS = { "s1pad", "l2", "ss2", "h2", "a4", "b4", "c4", "s4s", "t4s",
               "m", "n", "s4bs", "p15", "p25", "s5s", "h5", "r6", "s6s", "s6t", "r6b", "x6s", "y6s",
               "q07", "q50", "q255", "s7s" }
-- docked drones each supplier waits for before its first pass
local DOCK = { ss2 = 2, s4s = 2, t4s = 2, s4bs = 2, s5s = 2, s6s = 2, s6t = 1, h5 = 1, x6s = 1, y6s = 1, s7s = 1 }

local fp, fu = {}, {}     -- entities and unit numbers by key
local L = {}              -- items per drone, per scenario item (from the real payload)
local S7P = nil           -- S7's one-drone request size (see the loads step)

local function pad(t, k) return C.pad(t, fu[k]) end
local function inv(t, k, item) return C.inv_count(fp[k], item) end
local function dispatch(t) return C.call(t, "dispatch") end
local function set_priority(t, k, p) return C.call(t, "set_priority", fu[k], p) end
local function put(e, item, n)
  e.get_inventory(defines.inventory.chest).insert({ name = item, count = n })
end
-- C.request always writes from slot 1, so re-requesting one item would wipe the other item's
-- slot. This helper pins item1 to slot 1 and item2 to slot 2 and can be called again to change
-- the counts while keeping both filters.
local function request_two(pad_e, item1, n1, item2, n2)
  local sections = pad_e.get_logistic_sections()
  local sec = sections.get_section(1) or sections.add_section()
  sec.set_slot(1, { value = item1, min = n1 })
  sec.set_slot(2, { value = item2, min = n2 })
end
-- create_entity with raise_built (not t.place): pads stay exactly on their requested spot
local function mkpad(t, pos)
  return t.surface.create_entity({ name = C.PAD, position = pos, force = t.force, raise_built = true })
end

local steps = C.steps()
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

-- ------------------------------------------------------------------ setup
steps.add("build all scenario pads", 40, function(t)
  for _, k in ipairs(PADS) do
    local pad_e = mkpad(t, POS[k])
    if pad_e and pad_e.valid then
      fp[k], fu[k] = pad_e, pad_e.unit_number
    end
  end
  return true
end)

steps.add("every scenario pad is registered", 20, function(t)
  local missing = {}
  for _, k in ipairs(PADS) do
    if not pad(t, k) then missing[#missing + 1] = k end
  end
  t.check(#missing == 0, "every scenario pad is registered: remote pad() answers for all of them"
    .. (#missing > 0 and " (missing: " .. table.concat(missing, ", ") .. ")" or ""))
  return true
end)

-- All scenario quantities are multiples of the true one-drone load, read from the mod.
steps.add("one-drone loads computed from pad().payload and the real item weights", 60, function(t)
  local p = pad(t, "ss2")
  if not (p and p.payload and p.payload > 0) then return false end
  for _, key in pairs({ "s1", "s2", "s4", "s4b", "s5", "s6a", "s6b", "s6x", "s6y", "s7" }) do
    local w = prototypes.item[IT[key]] and prototypes.item[IT[key]].weight
    if w and w > 0 then L[key] = math.max(1, math.floor(p.payload / w)) end
  end
  for _, key in pairs({ "s1", "s2", "s4", "s4b", "s5", "s6a", "s6b", "s6x", "s6y", "s7" }) do
    if not L[key] then return false end
  end
  S7P = L.s7
  t.log("payload " .. p.payload .. " g; one drone: "
    .. IT.s2 .. "=" .. L.s2 .. ", " .. IT.s4 .. "=" .. L.s4 .. ", " .. IT.s5 .. "=" .. L.s5
    .. ", " .. IT.s6a .. "=" .. L.s6a .. ", " .. IT.s6b .. "=" .. L.s6b
    .. ", " .. IT.s6x .. "=" .. L.s6x .. ", " .. IT.s6y .. "=" .. L.s6y .. ", " .. IT.s7 .. "=" .. L.s7)
  return true
end)

steps.add("stock and dock the suppliers", 300, function(t)
  put(fp.ss2, IT.s2, 3 * L.s2); put(fp.ss2, DRONE, 2)
  put(fp.s4s, IT.s4, 2 * L.s4); put(fp.s4s, DRONE, 2)
  put(fp.t4s, IT.s4, 2 * L.s4); put(fp.t4s, DRONE, 2)
  put(fp.s4bs, IT.s4b, 2 * L.s4b); put(fp.s4bs, DRONE, 2)
  put(fp.s5s, IT.s5, 1 * L.s5); put(fp.s5s, DRONE, 2)
  put(fp.s6s, IT.s6a, 2 * L.s6a); put(fp.s6s, IT.s6b, 2 * L.s6b); put(fp.s6s, DRONE, 2)
  put(fp.s6t, IT.s6a, L.s6a); put(fp.s6t, IT.s6b, L.s6b); put(fp.s6t, DRONE, 1)
  put(fp.x6s, IT.s6x, 1 * L.s6x); put(fp.x6s, IT.s6y, 1 * L.s6y); put(fp.x6s, DRONE, 1)
  put(fp.y6s, DRONE, 1)                        -- Y starts empty; its stock arrives between passes
  put(fp.h5, DRONE, 1)                         -- S5's courier: a drone only, never stock yet
  put(fp.s7s, IT.s7, S7P); put(fp.s7s, DRONE, 1)
  return true
end)

steps.add("every supplier has its docked drones ready", 300, function(t)
  for k, want in pairs(DOCK) do
    local p = pad(t, k)
    if not (p and p.drones == want) then return false end
  end
  return true
end)

-- ---------------------------------------------------------------- S1: set_priority reporting
steps.add("remote set_priority changes the pad and pad() reports it", 40, function(t)
  local fresh = pad(t, "s1pad")
  t.equal(fresh and fresh.priority, 50, "a pad's priority defaults to 50 (SPEC: default pad priority 50)")
  set_priority(t, "s1pad", 200)
  local p1 = pad(t, "s1pad")
  t.equal(p1 and p1.priority, 200, "set_priority(unit, 200) makes pad() report priority 200")
  return true
end)

-- ---------------------------------------------------------------- S2: higher first
steps.add("the higher-priority pad takes every scarce drone before the lower one", 40, function(t)
  set_priority(t, "h2", 200)
  set_priority(t, "l2", 40)
  C.set_power(t, fp.ss2, 0)
  -- set requests and dispatch in the same tick, before any automatic pass can spend the stock
  C.request(fp.h2, { [IT.s2] = 2 * L.s2 })
  C.request(fp.l2, { [IT.s2] = 1 * L.s2 })
  dispatch(t)
  local h, l, s = pad(t, "h2"), pad(t, "l2"), pad(t, "ss2")
  t.check(s and s.queue == 2 and s.drones == 0 and inv(t, "ss2", IT.s2) == 1 * L.s2
    and h and h.inbound_drones == 2
    and l and l.inbound_drones == 0 and inv(t, "l2", IT.s2) == 0,
    "all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock "
    .. 3 * L.s2 .. " -> " .. L.s2 .. ") are queued for the priority-200 pad's whole 2 x " .. L.s2
    .. " request, while the priority-40 pad has no inbound drone and none of the " .. L.s2
    .. " it requested")
  return true
end)

-- ---------------------------------------------------------------- S4: one drone per pad per round
-- Two suppliers x (2 docked drones, 2 x L coal) = 4 drones and 4 loads against three 120-pads
-- asking 3 x L each: one sweep can only spend 3 drones, so a dispatcher that stops after the
-- first round leaves a drone idle and a pad at 1. Sorted inbound must be exactly {1,1,2} -
-- which pad gets the second drone is unspecified.
steps.add("equal-priority pads take turns for scarce drones", 40, function(t)
  set_priority(t, "a4", 120)
  set_priority(t, "b4", 120)
  set_priority(t, "c4", 120)
  C.set_power(t, fp.s4s, 0)
  C.set_power(t, fp.t4s, 0)
  C.request(fp.a4, { [IT.s4] = 3 * L.s4 })
  C.request(fp.b4, { [IT.s4] = 3 * L.s4 })
  C.request(fp.c4, { [IT.s4] = 3 * L.s4 })
  dispatch(t)
  local a, b, c = pad(t, "a4"), pad(t, "b4"), pad(t, "c4")
  local qs = { (a and a.inbound_drones) or -1, (b and b.inbound_drones) or -1, (c and c.inbound_drones) or -1 }
  table.sort(qs)
  t.check(qs[1] == 1 and qs[2] == 1 and qs[3] == 2,
    "within one priority pads take turns one drone per round, and the rounds keep going: sorted "
    .. "inbound drones of the three 120-pads are exactly {1,1,2} (got {" .. qs[1] .. "," .. qs[2]
    .. "," .. qs[3] .. "}) - no pad took a second drone while another had none, and no drone stayed "
    .. "idle while a pad still had a shortfall")
  local s1, s2 = pad(t, "s4s"), pad(t, "t4s")
  t.check(s1 and s1.drones == 0 and s1.queue == 2 and inv(t, "s4s", IT.s4) == 0
    and s2 and s2.drones == 0 and s2.queue == 2 and inv(t, "t4s", IT.s4) == 0,
    "the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 "
    .. "docked drones, 2 queued jobs and 0 coal each")
  return true
end)

-- ---------------------------------------------------------------- S4b: one turn each
steps.add("two equal-priority pads share two drones", 40, function(t)
  set_priority(t, "m", 120)
  set_priority(t, "n", 120)
  C.set_power(t, fp.s4bs, 0)
  C.request(fp.m, { [IT.s4b] = 3 * L.s4b })
  C.request(fp.n, { [IT.s4b] = 3 * L.s4b })
  dispatch(t)
  local m, n, supplier = pad(t, "m"), pad(t, "n"), pad(t, "s4bs")
  t.check(m and m.inbound_drones == 1 and n and n.inbound_drones == 1
    and supplier and supplier.queue == 2 and supplier.drones == 0,
    "two equal-priority pads each get one of the supplier's two drones")
  return true
end)

-- ---------------------------------------------------------------- S5: the first pad rotates
-- Only p15 and p25 have needs at the default priority here (S6/S6b/S7 run later, S2/S4/S4b use 40 /
-- 120 / 200), so a rotating start must flip between the two consecutive same-tick passes.
steps.add("the pad that goes first rotates from one pass to the next", 40, function(t)
  C.set_power(t, fp.s5s, 0)
  C.set_power(t, fp.h5, 0)
  C.request(fp.p15, { [IT.s5] = 3 * L.s5 })
  C.request(fp.p25, { [IT.s5] = 3 * L.s5 })
  dispatch(t)   -- pass A: one stone load, one winner - which pad, unspecified
  local a15, a25 = pad(t, "p15"), pad(t, "p25")
  local q15, q25 = (a15 and a15.inbound_drones) or -1, (a25 and a25.inbound_drones) or -1
  t.check((q15 == 1 and q25 == 0) or (q15 == 0 and q25 == 1),
    "pass A hands its single affordable load to exactly one of the two equal-priority pads and none "
    .. "to the other (inbound drones " .. math.max(q15, 0) .. "/" .. math.max(q25, 0) .. ")")
  local winner = (q15 == 1) and "p15" or "p25"
  local loser = (q15 == 1) and "p25" or "p15"
  -- level the shortfalls before pass B, on the same tick: the courier sends the pass-A loser one
  -- drone with one load, so BOTH pads then hold 1 inbound drone + 1 inbound load, both shortfalls
  -- 2 x L, and only the pass-to-pass rotation can still decide who gets the restocked drone
  put(fp.h5, IT.s5, L.s5)
  local sent = C.call(t, "send", fu.h5, fu[loser], IT.s5, L.s5)
  put(fp.s5s, IT.s5, L.s5)
  dispatch(t)   -- pass B: the consecutive pass -> the skipped pad must go first
  local bw, bl = pad(t, winner), pad(t, loser)
  local wi = bw and bw.inbound_drones or -1
  local li = bl and bl.inbound_drones or -1
  local s5 = pad(t, "s5s")
  t.check(sent == true and li == 2 and wi == 1
    and s5 and s5.drones == 0 and s5.queue == 2 and inv(t, "s5s", IT.s5) == 0,
    "with both pads level to 1 inbound drone and a 2 x " .. L.s5 .. " shortfall, pass B's restocked "
    .. "drone (and stone load) goes to the pad pass A skipped: " .. loser .. " has " .. li
    .. " inbound drones (want 2) while " .. winner .. " stays at " .. wi .. " (want 1); the supplier "
    .. "spent its second drone and both stone loads - the starting pad rotates from pass to pass, so "
    .. "no pad can monopolise the turns")
  return true
end)

-- ---------------------------------------------------------------- S6: requests take turns
steps.add("within a pad, its requests take turns the same way", 40, function(t)
  C.set_power(t, fp.s6s, 0)
  C.set_power(t, fp.s6t, 0)
  request_two(fp.r6, IT.s6a, 3 * L.s6a, IT.s6b, 3 * L.s6b)
  dispatch(t)
  local near, far, requester = pad(t, "s6s"), pad(t, "s6t"), pad(t, "r6")
  local far_a, far_b = inv(t, "s6t", IT.s6a), inv(t, "s6t", IT.s6b)
  t.check(inv(t, "s6s", IT.s6a) == L.s6a and inv(t, "s6s", IT.s6b) == L.s6b
    and near and near.drones == 0 and near.queue == 2
    and far and far.drones == 0 and far.queue == 1
    and ((far_a == 0 and far_b == L.s6b) or (far_a == L.s6a and far_b == 0))
    and requester and requester.inbound_drones == 3,
    "a pad's requests each get one load from the nearer supplier in round one, then either "
    .. "request gets the farther supplier's only load in round two")
  return true
end)

-- ---------------------------------------------------------------- S6b: request rotation across passes
-- r6b wants one load of item x and one of item y; X is the nearer supplier (both items, one
-- drone), Y the farther one (empty until pass B). Pass A can only ship one load from X - which
-- item, unspecified. Pass B's only drone is on Y, and both shortfalls are levelled to 3 loads,
-- so only the pass-to-pass request rotation can send the item pass A did NOT ship.
steps.add("a pad's requests keep taking turns across passes", 40, function(t)
  C.set_power(t, fp.x6s, 0)
  C.set_power(t, fp.y6s, 0)
  request_two(fp.r6b, IT.s6x, 3 * L.s6x, IT.s6y, 3 * L.s6y)
  dispatch(t)   -- pass A
  local x = pad(t, "x6s")
  local gx, gy = inv(t, "x6s", IT.s6x), inv(t, "x6s", IT.s6y)
  local served, other, lserve = nil, nil, 0
  if gx == 0 and gy == 1 * L.s6y then
    served, other, lserve = IT.s6x, IT.s6y, L.s6x
  elseif gy == 0 and gx == 1 * L.s6x then
    served, other, lserve = IT.s6y, IT.s6x, L.s6y
  end
  local r0 = pad(t, "r6b")
  t.check(served ~= nil and x and x.drones == 0 and x.queue == 1 and r0 and r0.inbound_drones == 1,
    "pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of "
    .. "each item in stock): " .. (served or "no single load left X") .. " went out, X holds none of it, "
    .. "all of the other item, and r6b counts one inbound drone")
  if not served then return true end
  -- level the shortfalls on the same tick: bump the SERVED item's request by one load (its inbound
  -- cargo already covers the shipped one), so both requests then short 3 loads; stock Y with one
  -- load of each item and run the consecutive pass B
  request_two(fp.r6b,
    IT.s6x, (served == IT.s6x) and 4 * L.s6x or 3 * L.s6x,
    IT.s6y, (served == IT.s6y) and 4 * L.s6y or 3 * L.s6y)
  put(fp.y6s, IT.s6x, L.s6x)
  put(fp.y6s, IT.s6y, L.s6y)
  dispatch(t)   -- pass B
  local y = pad(t, "y6s")
  local r1 = pad(t, "r6b")
  t.check(inv(t, "y6s", other) == 0 and inv(t, "y6s", served) == lserve
    and y and y.drones == 0 and y.queue == 1 and r1 and r1.inbound_drones == 2,
    "with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) "
    .. "carries the OTHER item: " .. other .. " went " .. lserve .. " -> 0 while the pass-A item "
    .. served .. " stayed whole at " .. lserve .. ", and r6b counts exactly two inbound drones - the "
    .. "request that goes first rotates from pass to pass")
  return true
end)

-- ---------------------------------------------------------------- S7: 255, 50, 0
local function s7_inbound(t, high, default, low)
  local q255, q50, q0 = pad(t, "q255"), pad(t, "q50"), pad(t, "q07")
  return q255 and q255.inbound_drones == high and q50 and q50.inbound_drones == default
    and q0 and q0.inbound_drones == low
end

steps.add("priority 255 gets the first drone", 40, function(t)
  set_priority(t, "q255", 255)
  set_priority(t, "q07", 0)
  local high, low = pad(t, "q255"), pad(t, "q07")
  t.check(high and high.priority == 255 and low and low.priority == 0,
    "set_priority accepts both endpoints and pad() reports 255 and 0")
  C.set_power(t, fp.s7s, 0)
  C.request(fp.q255, { [IT.s7] = S7P })
  C.request(fp.q50, { [IT.s7] = S7P })
  C.request(fp.q07, { [IT.s7] = S7P })
  dispatch(t)
  local s = pad(t, "s7s")
  t.check(s7_inbound(t, 1, 0, 0) and s and s.queue == 1 and s.drones == 0,
    "priority 255 takes the only drone ahead of priorities 50 and 0")
  return true
end)

local function s7_resupply(queue, low, message)
  local stocked = false
  steps.add(message, 300, function(t)
    if not stocked then
      put(fp.s7s, DRONE, 1)
      put(fp.s7s, IT.s7, S7P)
      stocked = true
    end
    local s = pad(t, "s7s")
    if s and s.drones == 1 then
      C.set_power(t, fp.s7s, 0)
      dispatch(t)
      s = pad(t, "s7s")
    end
    -- The automatic pass may have spent the drone before this poll.
    if not (s and s.queue == queue) then return false end
    t.check(s7_inbound(t, 1, 1, low) and s.drones == 0 and inv(t, "s7s", IT.s7) == 0,
      message)
    return true
  end)
end

s7_resupply(2, 0, "priority 50 gets the next drone ahead of priority 0")
s7_resupply(3, 1, "priority 0 gets the last drone once higher-priority requests are covered")

return test
