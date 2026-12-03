-- [M5c] Dispatcher: loads and the automatic pass (issue #15, part of #6).
-- Checks are tagged [M5c] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- Builds the SPEC M5c test plan (rows 1-5) plus the review's scenario G. The supplier's mode
-- decides how much each drone carries - "spread" (default) splits the shortfall over the
-- supplier's docked drones with a floor of 10% of a full load and a cap of one full drone,
-- "fill" sends whole drones; and the dispatch pass now also runs by itself every 60 ticks.
-- Rules proven:
--   * fill is off by default (pad().fill == false) and set_fill(unit, bool) flips it both ways
--     (row 4 turns it on and back off and proves the off really lands);
--   * spread splits 2P over 4 docked drones into 4 queued jobs, and - once A is powered -
--     R1 receives them as the ONCE-per-request split of the SPEC formula (P odd: 63,63,63,61
--     for coal, not a re-split 63,63,62,62);
--   * fill sends ceil(shortfall / P) full drones and leaves the rest docked;
--   * a spread load never drops under 10% of a full load (m = floor(P / 10) per drone);
--   * under a half-load shortfall, fill sends 1 job and spread still sends one per drone;
--   * scenario G (spread, 2 drones, P + floor(P/2) of steel): the planned load
--     ceil(4P / 2) = 2P is CAPPED to P by "items per drone", so drone 1 takes P and drone 2
--     the remaining floor(P/2) (the stock term); 2 jobs, 0 docked, 0 stock, 2 inbound - and
--     after powering G the requester receives two loads of P and floor(P/2) without spills;
--   * the pass runs by itself on a 60-tick schedule with hard timing bounds: the tick the
--     request appears F has 0 jobs queued; the first job must be queued within 70 ticks of
--     the request; the state after it must hold unchanged on every poll through T+55;
--     and the second job (request raised at T) must be queued by T+60.
--
-- P = items one drone carries of the scenario's item, computed from pad().payload and the real
-- item weight (the mod's own formula). Every scenario has its OWN item, so no pass can spend
-- another scenario's stock; pads are >= 18 apart within a scenario and scenarios are far apart.
--
-- Fairness devices:
--   * Suppliers are kept UNPOWERED (C.set_power(..., 0) right before each pass): loaded jobs
--     then sit on the runway, so queue/drones/inbound/stock freeze exactly as the plan reads
--     them. The row-1 and G delivery steps power exactly their own supplier.
--   * Requests are set and dispatch() called in the SAME step call (one Lua handler = one
--     tick), so no automatic pass can interfere with the explicit dispatch.
--   * HUB PRIMING: the reference build also runs M6's rebalancer (every 300 ticks non-hub pads
--     drop to 2 docked drones), which would strip this plan's 4/10/3-drone suppliers mid-wait.
--     A pad that supplies another pad is a hub for 5 minutes, so every supplier first ships ONE
--     priming item to its own throwaway pad (22-27 tiles away, powered until the job flies off
--     the runway). After that no rebalance pass can touch its drones, the receiver holds exactly
--     its 1 drone (reserve 2, never sent away), and the runway is empty again.
--   * The priming item is the scenario's OWN item for rows 1-5, whose requests are fully
--     covered by the scenario supplier, so the receiver's leftover 1 item can never be picked
--     as a second supplier (the shortfall is 0 by then). G asks for 4P but only holds 1.5P, so
--     its shortfall stays open and a receiver holding G's item WOULD ship its extra job - G is
--     primed with iron-plate instead, an item no pad in this file ever requests.
--   * Each scenario's stock sits so the counts match in BOTH builds:
--     fill load = P; spread load = min(P, max(floor(P/10), ceil(shortfall / docked drones))).
local C = require("common")
local DRONE = C.DRONE
local test = { ticks = 4000 }         -- delivery observations (rows 1 and G) need the room

function test.setup(t)
  -- payload 250 kg (capacity tier 1), like M5a/M5b
  local tech = t.force.technologies["wp-long-haul-cargo-capacity-1"]
  if tech then tech.researched = true end
end

-- One distinct item per scenario; all have an explicit prototype weight, and with a 250 kg
-- payload give P = 125/500/250/125/125/250/100 (>= 40, stock fits the 80-slot pads).
-- coal's P = 125 is ODD, which is what makes the row-1 delivery sequence tell the SPEC's
-- once-computed spread load apart from a per-drone re-split (proven in the loads step).
local IT = {
  s1 = "coal",            -- row 1: spread splits over 4 docked drones (+ delivery sequence check)
  s2 = "plastic-bar",     -- row 2: fill sends full drones
  s3 = "sulfur",          -- row 3: the 10% minimum load
  s4d = "stone",          -- row 4: fill side (D -> R4d)
  s4e = "wood",           -- row 4: spread side (E -> R4e)
  s5 = "solid-fuel",      -- row 5: the automatic pass
  sG = "steel-plate",     -- scenario G: the min(P, ...) cap and the stock term
}
local PRIME_ITEM = { g = "iron-plate" }  -- G's priming item (see the header); others = own item

-- Pads: supplier s, requester r, hub-priming receiver p, per scenario. Every scenario's stock
-- item exists nowhere else, so distance cannot cross-wire scenarios; these spacings also keep
-- each scenario's own supplier the nearest for its requester (18 < 22-27 to the priming pads).
local POS = {
  a = { -80, 78 },  r1 = { -62, 78 },  pa = { -80, 56 },
  b = {  80, 78 },  r2 = {  62, 78 },  pb = {  80, 56 },
  c = { -80, 20 },  r3 = { -62, 20 },  pc = { -80, -2 },
  d = {  80, 20 },  r4d = { 62, 20 },  pd = {  80, -2 },
  e = { -80, -42 }, r4e = { -62, -42 }, pe = { -62, -62 },
  f = {  80, -42 }, r5 = {  62, -42 },  pf = {  62, -62 },
  g = {  0, -80 },  rg = {  0, -62 },   pg = { 24, -80 },
}
local SUPS = { "a", "b", "c", "d", "e", "f", "g" }      -- suppliers, keyed by scenario
local PRIME = { a = "pa", b = "pb", c = "pc", d = "pd", e = "pe", f = "pf", g = "pg" }
local SUP_ITEM = { a = "s1", b = "s2", c = "s3", d = "s4d", e = "s4e", f = "s5", g = "sG" }
-- docked drones each supplier must have when its scenario starts (SPEC M5c plan; row 5's F
-- keeps 2 instead of the plan's 1 so its second, raised shortfall has a drone to wait for;
-- G has 2 docked drones so the capped load of P must spill onto a second drone)
local DOCK = { a = 4, b = 4, c = 10, d = 3, e = 3, f = 2, g = 2 }

local fp, fu = {}, {}      -- entities and unit numbers by key
local P = {}               -- items per drone, per scenario item (from the real payload)

local function pad(t, k) return C.pad(t, fu[k]) end
local function inv(t, k, item) return C.inv_count(fp[k], item) end
local function dispatch(t) return C.call(t, "dispatch") end
local function set_fill(t, k, on) return C.call(t, "set_fill", fu[k], on) end
local function put(e, item, n)
  e.get_inventory(defines.inventory.chest).insert({ name = item, count = n })
end
-- chest stock of the scenario item each supplier must hold when its scenario starts
-- (the priming item is extra on top; rows 1-5 prime with the scenario item itself)
local function plan_stock(key)
  if key == "s1" or key == "s2" then return 2 * P[key] end
  if key == "sG" then return P[key] + math.floor(P[key] / 2) end
  return P[key]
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
  for k, pos in pairs(POS) do
    local pad_e = mkpad(t, pos)
    if pad_e and pad_e.valid then fp[k], fu[k] = pad_e, pad_e.unit_number end
  end
  return true
end)

steps.add("every scenario pad is registered", 20, function(t)
  local missing = {}
  for k in pairs(POS) do
    if not pad(t, k) then missing[#missing + 1] = k end
  end
  t.check(#missing == 0, "every scenario pad is registered: remote pad() answers for all of them"
    .. (#missing > 0 and " (missing: " .. table.concat(missing, ", ") .. ")" or ""))
  return true
end)

-- P comes from the mod itself: pad().payload and the real prototype weights (SPEC formula).
steps.add("one-drone loads P computed from pad().payload and the item weights", 60, function(t)
  local p = pad(t, "a")
  if not (p and p.payload and p.payload > 0) then return false end
  for key, item in pairs(IT) do
    local proto = prototypes.item[item]
    local w = proto and proto.weight
    if not (w and w > 0) then return false end
    P[key] = math.max(1, math.floor(p.payload / w))
  end
  local small = {}
  for key in pairs(P) do
    if P[key] < 40 then small[#small + 1] = IT[key] .. " P=" .. P[key] end
  end
  t.check(#small == 0, "every scenario item carries at least 40 per drone (SPEC M5c plan)"
    .. (#small > 0 and " (too small: " .. table.concat(small, ", ") .. ")" or ""))
  t.log("payload " .. p.payload .. " g; one drone: " .. IT.s1 .. "=" .. P.s1
    .. ", " .. IT.s2 .. "=" .. P.s2 .. ", " .. IT.s3 .. "=" .. P.s3
    .. ", " .. IT.s4d .. "=" .. P.s4d .. ", " .. IT.s4e .. "=" .. P.s4e
    .. ", " .. IT.s5 .. "=" .. P.s5 .. ", " .. IT.sG .. "=" .. P.sG)
  -- Row 1 delivers 2P over 4 drones. The SPEC formula works the load out ONCE when the
  -- first drone is loaded (ceil(2P/4)) and each later drone carries min(load, shortfall
  -- left) -> L,L,L,2P-3L. An implementation that re-splits the REMAINDER over the REMAINING
  -- drones every time gives a different sorted multiset, but only when P is odd.
  local once = {}
  local rem = 2 * P.s1
  local load = math.min(P.s1, math.max(math.max(1, math.floor(P.s1 * 0.1)), math.ceil(rem / 4)))
  for i = 1, 4 do once[i] = math.min(load, rem); rem = rem - once[i] end
  table.sort(once)
  local rem2, drones2, resplit = 2 * P.s1, 4, {}
  for i = 1, 4 do
    resplit[i] = math.min(P.s1, math.max(math.max(1, math.floor(P.s1 * 0.1)),
      math.ceil(rem2 / drones2)), rem2)
    rem2 = rem2 - resplit[i]; drones2 = drones2 - 1
  end
  table.sort(resplit)
  local differs = false
  for i = 1, 4 do if once[i] ~= resplit[i] then differs = true end end
  t.log("row 1 delivery guard: once-computed split sorted {" .. table.concat(once, ",")
    .. "} vs re-split {" .. table.concat(resplit, ",") .. "} (differ: " .. tostring(differs) .. ")")
  t.check(P.s1 % 2 == 1 and differs,
    "coal's one-drone load P=" .. P.s1 .. " is odd, so row 1's 2P shortfall over 4 drones "
    .. "separates the SPEC once-per-request split {" .. table.concat(once, ",") .. "} from a "
    .. "per-drone re-split {" .. table.concat(resplit, ",") .. "} - the delivery check below "
    .. "can actually fail")
  return true
end)

-- One priming unit of the prime item and one extra drone per supplier fund the hub-priming
-- delivery. No scenario requests are set yet: an early request would let the reference's
-- automatic pass ship the priming job before all drones have docked, breaking the docking wait.
steps.add("stock and dock the suppliers", 300, function(t)
  for _, s in ipairs(SUPS) do
    local key = SUP_ITEM[s]
    put(fp[s], IT[key], plan_stock(key))
    put(fp[s], PRIME_ITEM[s] or IT[key], 1)
    put(fp[s], DRONE, DOCK[s] + 1)
  end
  return true
end)

steps.add("every supplier has its priming drones docked", 300, function(t)
  for _, s in ipairs(SUPS) do
    local p = pad(t, s)
    if not (p and p.drones == DOCK[s] + 1) then return false end
  end
  return true
end)

-- The priming requests are set and dispatch() is called in the SAME step call (one Lua
-- handler = one tick), so no automatic pass can have queued a job before that dispatch: after
-- it each supplier must show EXACTLY 1 queued job (more would mean a pass double-queued).
steps.add("hub-priming pass: every supplier ships one delivery", 40, function(t)
  for _, s in ipairs(SUPS) do
    C.set_power(t, fp[s], 0)
    local key = SUP_ITEM[s]
    C.request(fp[PRIME[s]], { [PRIME_ITEM[s] or IT[key]] = 1 })
  end
  dispatch(t)
  local wrong = 0
  for _, s in ipairs(SUPS) do
    local p = pad(t, s)
    if not (p and p.queue == 1) then wrong = wrong + 1 end
  end
  t.check(wrong == 0, "each supplier queued exactly one priming job and became a hub: all 7 "
    .. "suppliers show queue == 1, " .. wrong .. " did not")
  return true
end)

-- Loaded launches need >= 1 MJ: top every supplier's buffer up each poll until its job has
-- flown off the runway and the priming item has landed at the receiver.
steps.add("the priming deliveries land, leaving the runways empty", 900, function(t)
  for _, s in ipairs(SUPS) do C.set_power(t, fp[s], 2000000) end
  for _, s in ipairs(SUPS) do
    local p = pad(t, s)
    if not (p and p.queue == 0) then return false end
    local key = SUP_ITEM[s]
    if inv(t, PRIME[s], PRIME_ITEM[s] or IT[key]) ~= 1 then return false end
  end
  return true
end)

steps.add("suppliers hold exactly the plan's drones and stock", 20, function(t)
  local wrong = {}
  for _, s in ipairs(SUPS) do
    local p = pad(t, s)
    local key = SUP_ITEM[s]
    if not (p and p.drones == DOCK[s]) then
      wrong[#wrong + 1] = s .. " drones=" .. tostring(p and p.drones)
    elseif inv(t, s, IT[key]) ~= plan_stock(key) then
      wrong[#wrong + 1] = s .. " stock=" .. inv(t, s, IT[key])
    end
  end
  t.check(#wrong == 0, "after priming every supplier holds exactly the plan's docked drones and "
    .. "stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)"
    .. (#wrong > 0 and " (wrong: " .. table.concat(wrong, ", ") .. ")" or ""))
  return true
end)

-- ---------------------------------------------------------------- row 1: spread is the default
-- A: 4 docked, 2P coal; R1 asks 2P. Spread: load = min(P, max(floor(P/10), ceil(2P/4))), the 4
-- drones together cover 2P exactly (last load = shortfall left), so 4 jobs and nothing docked.
steps.add("spread is the default mode and splits the shortfall over all docked drones", 40, function(t)
  C.set_power(t, fp.a, 0)
  local p = pad(t, "a")
  t.equal(p and p.fill, false, "a new pad's load mode is spread: pad() reports fill == false")
  C.request(fp.r1, { [IT.s1] = 2 * P.s1 })   -- request and pass in the same tick
  dispatch(t)
  local a, r = pad(t, "a"), pad(t, "r1")
  t.check(a and a.queue == 4 and a.drones == 0 and inv(t, "a", IT.s1) == 0
    and r and r.inbound_drones == 4,
    "spread ships the " .. 2 * P.s1 .. " shortfall with ALL " .. DOCK.a .. " docked drones: A has 4 "
    .. "queued jobs, 0 drones and 0 " .. IT.s1 .. " left, and R1 counts 4 inbound drones (the loads "
    .. "are split, not one full drone at a time)")
  return true
end)

-- Now power ONLY A: its 4 jobs launch one per 60 ticks, so arrivals at R1 are ~60 ticks apart
-- and a 5-tick poll sees each load land on its own. The chest's growth steps are the four
-- loads; sorted, they must be the SPEC once-per-request split (for coal P=125: 63,63,63,61 - a
-- dispatcher that re-splits each remaining shortfall over the remaining drones would deliver
-- 63,63,62,62, and one that stops at the planned load would not reach four arrivals).
local r1_seen, r1_prev = {}, 0
steps.add("the four spread loads arrive at R1 as the once-computed split", 1500, function(t)
  C.set_power(t, fp.a, 2000000)
  local n = inv(t, "r1", IT.s1)
  if n > r1_prev then
    r1_seen[#r1_seen + 1] = n - r1_prev
    r1_prev = n
  end
  if #r1_seen < 4 then return false end
  local got = {}
  for i = 1, 4 do got[i] = r1_seen[i] end
  table.sort(got)
  local plan = math.min(P.s1, math.max(math.max(1, math.floor(P.s1 * 0.1)),
    math.ceil((2 * P.s1) / DOCK.a)))
  local exp, rem = {}, 2 * P.s1
  for i = 1, DOCK.a do exp[i] = math.min(plan, rem); rem = rem - exp[i] end
  table.sort(exp)
  local same = rem == 0
  for i = 1, DOCK.a do if got[i] ~= exp[i] then same = false end end
  t.check(same,
    "each drone carries the load worked out ONCE when the request's first drone was loaded "
    .. "(ceil(" .. 2 * P.s1 .. " / " .. DOCK.a .. ") = " .. plan .. "), the last one only the "
    .. "shortfall left: R1's chest grew in 4 arrivals of sorted {" .. table.concat(got, ",")
    .. "}, expected {" .. table.concat(exp, ",") .. "} (a per-drone re-split gives "
    .. "{" .. math.ceil(2 * P.s1 / 4) .. "," .. math.ceil(2 * P.s1 / 4) .. ","
    .. math.floor(P.s1 / 2) .. "," .. math.floor(P.s1 / 2) .. "})")
  return true
end)

-- ---------------------------------------------------------------- row 2: fill sends full drones
-- B: 4 docked, 2P plastic; fill load = P = 500, so 2P needs exactly 2 drones; the other 2 stay.
steps.add("set_fill(unit, true) makes the supplier send full drones", 40, function(t)
  set_fill(t, "b", true)
  t.equal((pad(t, "b") or {}).fill, true, "set_fill(unit, true) ran without error and pad() "
    .. "reports fill == true")
  C.set_power(t, fp.b, 0)
  C.request(fp.r2, { [IT.s2] = 2 * P.s2 })   -- request and pass in the same tick
  dispatch(t)
  local b, r = pad(t, "b"), pad(t, "r2")
  t.check(b and b.queue == 2 and b.drones == 2 and inv(t, "b", IT.s2) == 0
    and r and r.inbound_drones == 2,
    "fill sends whole drones: " .. 2 * P.s2 .. " of " .. IT.s2 .. " (2 x " .. P.s2
    .. ") left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 "
    .. "counts 2 inbound drones")
  return true
end)

-- ---------------------------------------------------------------- row 3: the 10% minimum load
-- C: 10 docked, P sulfur; R3 asks 3m with m = floor(P/10). ceil(3m/10) is far below m, so only
-- the 10% floor lifts the load to m: exactly 3 drones leave with m each. Without the floor the
-- same shortfall would go out as ~10 tiny loads.
steps.add("a spread load is never less than 10% of a full load", 40, function(t)
  local m = math.floor(P.s3 / 10)
  C.set_power(t, fp.c, 0)
  C.request(fp.r3, { [IT.s3] = 3 * m })      -- request and pass in the same tick
  dispatch(t)
  local c = pad(t, "c")
  t.check(c and c.queue == 3 and c.drones == 7,
    "a " .. 3 * m .. " shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one "
    .. "per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, "
    .. m .. " = floor(" .. P.s3 .. "/10))")
  local r = pad(t, "r3")
  t.check(inv(t, "c", IT.s3) == P.s3 - 3 * m and r and r.inbound_drones == 3,
    "and the cargo is only what was asked: C holds " .. P.s3 - 3 * m .. " " .. IT.s3
    .. " of its " .. P.s3 .. ", and R3 counts 3 inbound drones (3 x " .. m .. ")")
  return true
end)

-- ---------------------------------------------------------------- row 4: fill vs spread, small shortfall
-- Same shape both sides: 3 docked, P of the item, requester wants floor(P/2) (< one full load).
-- Fill: one drone carries all of it. Spread: ceil(floor(P/2)/3) each, so all 3 drones go.
steps.add("under a sub-full-load shortfall fill sends one drone and spread sends one per drone",
  40, function(t)
  set_fill(t, "d", true)                     -- default mode check lives in row 1; D must be fill
  set_fill(t, "e", true)
  set_fill(t, "e", false)                    -- a setter that ignores false would leave E on fill
  C.set_power(t, fp.d, 0)
  C.set_power(t, fp.e, 0)
  local fd = math.floor(P.s4d / 2)
  local fe = math.floor(P.s4e / 2)
  C.request(fp.r4d, { [IT.s4d] = fd })       -- requests and pass in the same tick
  C.request(fp.r4e, { [IT.s4e] = fe })
  set_fill(t, "r4e", true)
  dispatch(t)
  local d, e = pad(t, "d"), pad(t, "e")
  t.check(d and d.queue == 1 and d.drones == 2 and (pad(t, "r4d") or {}).inbound_drones == 1,
    "the fill pair: a " .. fd .. " shortfall (< one " .. P.s4d
    .. "-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 "
    .. "inbound drone")
  t.check(e and e.fill == false and e.queue == 3 and e.drones == 0
    and (pad(t, "r4e") or {}).inbound_drones == 3,
    "the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves "
    .. "pad() reporting fill == false, and the same-size " .. fe .. " shortfall splits over all 3 "
    .. "docked drones at " .. math.ceil(fe / 3) .. " each: E has 3 queued jobs, none docked, "
    .. "R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode")
  t.check(inv(t, "d", IT.s4d) == P.s4d - fd and inv(t, "e", IT.s4e) == P.s4e - fe,
    "both suppliers shipped only the shortfall: D holds " .. P.s4d - fd .. " " .. IT.s4d
    .. " and E holds " .. P.s4e - fe .. " " .. IT.s4e .. " (P - floor(P/2) each)")
  return true
end)

-- ---------------------------------------------------------------- G: the load cap and the stock term
-- G: spread (default), 2 docked, P + floor(P/2) steel; RG asks 4P. The once-computed spread
-- load is ceil(4P / 2) = 2P, and ONLY the "min(items per drone, ...)" cap pulls it back to P:
-- drone 1 carries P (the cap), then the stock term limits drone 2 to the remaining
-- floor(P/2). 2 jobs, 0 drones docked, 0 stock left, RG counts 2 inbound drones.
-- A build without the cap plans 2P and drone 1 sweeps all the stock out (1 job, 1 drone still
-- docked); a build that skips a drone whose remaining shortfall is under the planned load
-- sends only 1 job. Neither current row reaches this: rows 1-4 cap out at or under P.
steps.add("spread caps the planned load at one full drone and the stock term caps the last one",
  40, function(t)
  C.set_power(t, fp.g, 0)
  C.request(fp.rg, { [IT.sG] = 4 * P.sG })   -- request and pass in the same tick
  dispatch(t)
  local g, r = pad(t, "g"), pad(t, "rg")
  local left = math.floor(P.sG / 2)
  t.check(g and g.fill == false and g.queue == 2 and g.drones == 0 and inv(t, "g", IT.sG) == 0
    and r and r.inbound_drones == 2,
    "the spread load ceil(4P / 2 drones) = " .. 2 * P.sG .. " is capped to one full drone ("
    .. P.sG .. "), so G's 2 drones leave with " .. P.sG .. " and the remaining " .. left
    .. " (the stock term): G has 2 queued jobs, 0 docked drones and 0 " .. IT.sG
    .. " of its " .. P.sG + left .. ", and RG counts 2 inbound drones")
  return true
end)

-- The jobs launch 60 ticks apart, so the chest increases expose each load.
local rg_seen, rg_prev = {}, 0
steps.add("RG receives one full load and one stock-limited load", 900, function(t)
  C.set_power(t, fp.g, 2000000)
  local n = inv(t, "rg", IT.sG)
  if n > rg_prev then
    rg_seen[#rg_seen + 1] = n - rg_prev
    rg_prev = n
  end
  if #rg_seen < 2 then return false end
  table.sort(rg_seen)
  local half = math.floor(P.sG / 2)
  t.check(#rg_seen == 2 and rg_seen[1] == half and rg_seen[2] == P.sG
    and C.spilled(t, IT.sG, fp.rg.position, 12) == 0,
    "RG receives two loads of " .. half .. " and " .. P.sG .. " " .. IT.sG
    .. " without spills (observed sorted loads {" .. table.concat(rg_seen, ",") .. "})")
  return true
end)

-- ---------------------------------------------------------------- row 5: the automatic pass
-- F: 2 docked, P solid-fuel; set_fill(F, true) so each pass loads exactly ONE drone.
-- R5 asks floor(P/2) and NO dispatch() is ever called here: the mod's own schedule must queue
-- the job (F stays unpowered so both jobs sit visibly on the runway). Hard bounds, checked as
-- separate deadlines so a failure names the one that broke:
--   * the tick the request is set, F still has 0 queued jobs (the pass is scheduled, not now);
--   * the first job must be queued within 70 ticks of the request (deadline check 1);
--   * through T+55 every poll must see 1 queued job, 1 drone docked, P - half stock
--     and 1 inbound drone after the request is raised to half+quarter at T;
--   * the second job must be queued by T+60 (deadline check 2).
local r5 = { started = false, steady = true, half = 0, quarter = 0 }
steps.add("the dispatch pass runs by itself on a 60-tick schedule", 200, function(t)
  C.set_power(t, fp.f, 0)
  local f, r = pad(t, "f"), pad(t, "r5")
  if not (f and r) then return false end
  if not r5.started then
    r5.half, r5.quarter = math.floor(P.s5 / 2), math.floor(P.s5 / 4)
    set_fill(t, "f", true)                        -- the automatic pass must honour fill
    C.request(fp.r5, { [IT.s5] = r5.half })       -- only a request, never dispatch()
    r5.started, r5.Tr = true, game.tick
    local f0 = pad(t, "f")                        -- fresh read, same tick as the request
    t.equal(f0 and f0.queue, 0,
      "setting a request queues no job at once: on the very tick the request appears, pad(F) "
      .. "still has 0 queued jobs (the dispatch pass is scheduled, not immediate)")
    return false
  end
  local since = game.tick - r5.Tr
  if not r5.T then
    if f.queue == 1 then
      t.check(since <= 70,
        "deadline 1: the mod's own pass queued the first job within 70 ticks of the request "
        .. "(observed after " .. since .. " ticks, no dispatch() call)")
      r5.T = game.tick
      C.request(fp.r5, { [IT.s5] = r5.half + r5.quarter })  -- fresh shortfall of floor(P/4)
      return false
    elseif since > 70 then
      t.check(false,
        "deadline 1: the automatic pass never queued the job - " .. since .. " ticks after the "
        .. "request, F still has " .. f.queue .. " queued jobs (the pass is not running by "
        .. "itself every 60 ticks)")
      return true
    end
    return false
  end
  local dt = game.tick - r5.T
  if dt <= 55 then
    if not (f.queue == 1 and f.drones == 1 and inv(t, "f", IT.s5) == P.s5 - r5.half
      and r.inbound_drones == 1) then
      r5.steady = false
    end
    return false
  end
  if dt == 60 then
    t.check(r5.steady,
      "the gap between passes is not a fast loop: through T+55 every poll saw "
      .. "F unchanged at 1 queued job, 1 drone docked, " .. P.s5 - r5.half .. " " .. IT.s5
      .. " left and R5 with 1 inbound drone (the request was raised to " .. r5.half + r5.quarter
      .. " on tick T, so a pass running every few ticks would already have queued the second job)")
  end
  if f.queue == 2 then
    t.check(dt <= 60 and f.drones == 0 and r.inbound_drones == 2
      and inv(t, "f", IT.s5) == P.s5 - r5.half - r5.quarter,
      "deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after "
      .. dt .. "): F now has 2 queued jobs, 0 docked drones and " .. P.s5 - r5.half - r5.quarter
      .. " " .. IT.s5 .. " left, R5 counts 2 inbound drones - the pass is automatic, honours "
      .. "fill, and runs every 60 ticks")
    return true
  elseif dt >= 60 then
    t.check(false,
      "deadline 2: the second job was missing at T+60. After " .. dt .. " ticks F still has "
      .. f.queue .. " queued jobs, so the automatic schedule is slower than 60 ticks (or fires "
      .. "only once)")
    return true
  end
  return false
end)

return test
