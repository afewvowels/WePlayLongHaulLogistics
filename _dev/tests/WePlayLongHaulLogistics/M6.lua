-- [M6] Rebalancing (issue #7, scripts/rebalancing.lua).
-- Checks are tagged [M6] automatically. Don't edit this file to make a check pass. Fix the mod.
--
-- Runs the SPEC M6 test plan in this order: rows 5, 1, 2, 3, 4, 7, 6 in that order
-- (row 5 runs before any usable hub exists; rows 6 and 7 depend on the ordering).
-- Rules proven:
--   * a non-hub with more than 2 docked drones keeps 2 and sends the rest, empty,
--     to the nearest hub with room (row 1: all 5 to H1a, none to H1b);
--   * the nearest hub is filled to its room first, then the next hub takes the rest
--     (row 2: H2a receives 5 and H2b receives 5; all 8 refill drones go to H2b
--     because H2a has already reserved those 5 slots);
--   * a pad that never supplied anything is NOT a hub, even when it is the nearest
--     pad to the surplus (row 3: all 4 go past N3 to H3; N3 stays empty);
--   * hubs keep all their own drones (row 4: H4 stays at 9 docked with only its
--     priming delivery queued, and the other hub H4b receives 0);
--   * drones only go to hubs ON THE SAME SURFACE, and a full hub has no room
--     (row 5: O5's 6 drones all stay, even though hub H5x with room 28 exists on a
--     second surface and full hub H5 exists on this one);
--   * the pass runs by itself every 300 ticks, and not faster (row 7: first drop
--     within 310 ticks of a hub appearing; a refill is held at 5 docked from
--     T1+60 through T1+290 and is sent away again by T1+320, all without a single
--     rebalance() call in that scenario);
--   * hub status ends after 5 minutes (18000 ticks) after the last supply
--     (row 6: H6 still keeps its 9 at T+17000, and by T+18060 it is down to
--     exactly 2 docked with all 7 received by H6b, the hub primed at T+1000).
--
-- Fairness devices (per the plan's general setup):
--   * every pad is a pad prototype built with create_entity{raise_built=true} so it
--     sits exactly on its planned spot (t.place may shift pads near the character);
--   * NOTHING is ever powered: loaded hub-priming deliveries (10 wood to the pad's
--     own Q) stay queued on their runway forever - the hub loses that one docked
--     drone and gains hub status from the queueing tick - while EMPTY rebalance
--     drones still launch and fly (M4);
--   * "received" = pad().inbound_drones + pad().drones - the docked count recorded
--     right after that hub was primed (the plan's definition). It counts drones
--     queued on runways, in the air and landed alike, so the checks are invariant
--     to launch pacing (one drone per 60 ticks) and to automatic passes;
--   * scenario waits accept the converged state: an automatic rebalance pass may
--     fire inside an O-pad's docking window and already leave it at 2 docked with
--     the hub's full received count - the expectations below are the same either
--     way, so no check can flake on where the 300-tick grid falls;
--   * two deliberate micro-deviations from the plan's letter, both for determinism:
--       - rows 1–3 remove their pads after their rebalance drones dock (row 5's O5 is
--         removed by the plan itself; H5/Q5 and row 7's pads still wait for the
--         plan's scenario-6 removal step). Leftover live hubs would strip a later
--         scenario's pre-priming hubs mid-setup - e.g. H2a's 26 docked drones would
--         ship away to a still-alive H1a before row 2 ever starts. Nothing any row
--         asserts depends on an earlier scenario's pads still standing;
--       - H6b gets 2 drones, not the plan's 3: with 3 it is a 3-drone NON-hub while
--         H6 is already a hub with room, and an automatic pass inside its docking
--         window would send 1 drone to H6 (~13% of runs), making row 6's "H6:
--         9 docked" wrong on a correct implementation. At 2 it is untouchable
--         (reserve). Every number row 6 asserts is unchanged: H6 9+1 at T+17000,
--         H6 exactly 2 and H6b received 7 at T+18060.
--   * scenario 6 also waits for flights() == 0 after every earlier pad is gone, so
--     no old hub can expire into it and no in-flight drone can reroute onto its pads.
local C = require("common")
local DRONE = C.DRONE
local WOOD = "wood"                     -- the hub-priming item (P = 250 >= the 10 asked)
local test = { ticks = 24000 }          -- row 6 alone waits 18060 ticks (SPEC M6 plan)

local s2 = nil                          -- second surface (row 5: the per-surface rule)

function test.setup(t)
  -- Cargo capacity 1: 3 slots x 10 drones = 30 docked per pad (the room numbers below).
  local tech = t.force.technologies["wp-long-haul-cargo-capacity-1"]
  if tech then tech.researched = true end
  -- A bare second surface: no autoplace (no enemies/trees/water), chunks forced so
  -- create_entity works there. The harness deletes non-baseline surfaces after this file.
  s2 = game.create_surface("wp-m6-offworld", {
    default_enable_all_autoplace_controls = false,
    seed = 987654321,
  })
  s2.peaceful_mode = true
  s2.request_to_generate_chunks({ 75, 14 }, 2)
  s2.force_generate_chunk_requests()
end

-- Pad spots from the SPEC M6 plan table. h6/q6/h6b/q6b are built only in row 6, after
-- every earlier pad is gone.
local POS = {
  o5 = { 70, 10 }, h5 = { 80, 10 }, q5 = { 80, 18 },
  o1 = { -70, -70 }, h1a = { -60, -70 }, q1a = { -60, -62 }, h1b = { -84, -58 }, q1b = { -90, -50 },
  o2 = { 0, -70 }, h2a = { 10, -70 }, q2a = { 10, -62 }, h2b = { -12, -58 }, q2b = { -18, -50 },
  o3 = { 70, -70 }, n3 = { 78, -70 }, h3 = { 60, -58 }, q3 = { 54, -50 },
  h4 = { -70, 10 }, q4 = { -70, 18 }, h4b = { -58, 10 }, q4b = { -58, 18 },
  o7 = { 60, 75 }, h7 = { 70, 75 }, q7 = { 70, 83 },
}
local POS_S2 = { h5x = { 70, 10 }, q5x = { 70, 18 } }
local POS_S6 = { h6 = { -70, 75 }, q6 = { -70, 83 }, h6b = { -55, 75 }, q6b = { -55, 83 } }

local fp, fu = {}, {}      -- entities and unit numbers by key
local base = {}            -- docked drones right after each hub was primed

local function reg(t, k) return C.pad(t, fu[k]) end
local function docked(t, k)
  local p = reg(t, k)
  return p and p.drones or -1
end
-- The plan's "what a hub received": inbound + docked - post-priming docked.
local function received(t, k)
  local p = reg(t, k)
  return p and (p.inbound_drones + p.drones - (base[k] or 0)) or -1
end
local function landed(t, origin, destinations)
  local source = reg(t, origin)
  if not source or source.queue ~= 0 then return false end
  for hub, count in pairs(destinations) do
    local pad = reg(t, hub)
    if not pad or pad.inbound_drones ~= 0 or pad.drones ~= base[hub] + count then
      return false
    end
  end
  return true
end

local function in_air(t) return C.call(t, "flights") or -1 end
local function rebalance(t) return C.call(t, "rebalance") end
local function put(k, item, n)
  fp[k].get_inventory(defines.inventory.chest).insert({ name = item, count = n })
end
local function mkpad(t, k, pos, surface)
  local e = surface.create_entity({ name = C.PAD, position = pos, force = t.force, raise_built = true })
  if e and e.valid then fp[k], fu[k] = e, e.unit_number end
end
-- Prime a hub (the plan's general recipe): its own requester Q asks for 10 wood and
-- dispatch() runs in the SAME handler tick, so the hub marks last_supply_tick on that
-- tick and loses exactly one docked drone to a job that stays queued (unpowered).
-- Records the post-priming docked count that "received" is measured against.
local function make_hub(t, hub_key, q_key)
  C.request(fp[q_key], { [WOOD] = 10 })
  C.call(t, "dispatch")
  local p = reg(t, hub_key)
  base[hub_key] = p and p.drones or -1
end
local function drop_keys(t, keys)
  for _, k in ipairs(keys) do
    if fp[k] and fp[k].valid then t.remove(fp[k]) end
  end
  return true
end

local steps = C.steps()
test.every_interval = 5
test.every = steps.poll
test.done = steps.done
test.finally = steps.finished

-- ------------------------------------------------------------------ pads + registration
steps.add("build all planned pads on both surfaces", 60, function(t)
  for k, pos in pairs(POS) do mkpad(t, k, pos, t.surface) end
  for k, pos in pairs(POS_S2) do mkpad(t, k, pos, s2) end
  return true
end)

steps.add("every pad used so far is registered", 60, function(t)
  local missing = {}
  for k in pairs(POS) do if not reg(t, k) then missing[#missing + 1] = k end end
  for k in pairs(POS_S2) do if not reg(t, k) then missing[#missing + 1] = k end end
  t.check(#missing == 0, "remote pad() answers for every pad on both surfaces"
    .. (#missing > 0 and " (missing: " .. table.concat(missing, ", ") .. ")" or ""))
  return true
end)

-- ------------------------------------------------------------------ row 5 (runs FIRST)
steps.add("row 5 stock: H5 gets 31 drones + 10 wood, H5x (other surface) 3 + wood", 60, function(t)
  put("h5", DRONE, 31); put("h5", WOOD, 10)
  put("h5x", DRONE, 3); put("h5x", WOOD, 10)
  return true
end)

steps.add("row 5: both stocked hubs docked, then primed as hubs on their own surfaces", 300, function(t)
  if docked(t, "h5") == 30 and docked(t, "h5x") == 3 then
    make_hub(t, "h5", "q5")
    make_hub(t, "h5x", "q5x")
    local h5, h5x = reg(t, "h5"), reg(t, "h5x")
    t.check(h5 and h5x
      and h5.capacity == 30
      and h5.queue == 1 and h5.drones == 29
      and h5x.queue == 1 and h5x.drones == 2,
      "tier 1 gives a 30-drone capacity, and priming worked on both surfaces: H5 (31 drones, "
      .. "30 docked) and H5x each queued exactly one unpowered delivery and lost one docked "
      .. "drone to it, so from this tick both count as hubs for 5 minutes")
    return true
  end
  return false
end)

-- H5 keeps 29 docked + 1 in the chest; the drone re-docks -> 30, full (room 0).
steps.add("row 5: H5 shows 30 docked again (full)", 300, function(t)
  return docked(t, "h5") == 30
end)

local o5_funded = false
steps.add("row 5: O5's 6 drones dock", 300, function(t)
  if not o5_funded then
    put("o5", DRONE, 6)
    o5_funded = true
    return false
  end
  return docked(t, "o5") == 6
end)

steps.add("row 5: no hub with room on this surface - nothing moves", 60, function(t)
  rebalance(t)
  local o5, h5 = reg(t, "o5"), reg(t, "h5")
  t.check(o5 and h5
    and o5.drones == 6 and o5.queue == 0
    and h5.drones == 30 and h5.inbound_drones == 0,
    "rebalance() sends nothing: O5 still has all 6 docked drones and 0 jobs queued, because "
    .. "the only hub on this surface (H5) sits at its full 30 - capacity minus docked minus "
    .. "inbound is 0 - and the hub-with-room H5x lives on a different surface")
  t.remove(fp.o5)                       -- per the plan: gone so later hubs cannot collect it
  return true
end)

-- ------------------------------------------------------------------ row 1
steps.add("row 1 stock: H1a and H1b get 3 drones + wood each", 60, function(t)
  put("h1a", DRONE, 3); put("h1a", WOOD, 10)
  put("h1b", DRONE, 3); put("h1b", WOOD, 10)
  return true
end)

-- Hub both in the SAME handler tick: until then no nauvis hub has room (H5 is full),
-- so no automatic pass can strip a half-set-up hub mid-prime.
steps.add("row 1: hubs docked, then primed together", 300, function(t)
  if docked(t, "h1a") == 3 and docked(t, "h1b") == 3 then
    make_hub(t, "h1a", "q1a")
    make_hub(t, "h1b", "q1b")
    put("o1", DRONE, 7)
    return true
  end
  return false
end)

steps.add("row 1: O1's 7 drones are docked (or a pass already sent 5 to H1a)", 600, function(t)
  local d = docked(t, "o1")
  if d == 2 then
    t.log("an automatic rebalance pass already dropped O1 to its reserve during docking; "
      .. "the converged numbers are the same")
  end
  return d == 7 or d == 2
end)

steps.add("row 1: a non-hub keeps 2 and sends the rest to the nearest hub", 60, function(t)
  rebalance(t)
  local o1 = reg(t, "o1")
  t.check(o1 and o1.drones == 2
    and received(t, "h1a") == 5 and received(t, "h1b") == 0,
    "O1 keeps 2 docked drones and sends the other 5, empty, to H1a - 10 tiles away, the "
    .. "nearest hub: H1a received 5 (runway-queued or landed, both counted), while H1b, also "
    .. "a hub with room 8 tiles farther out, received 0")
  return true
end)

steps.add("row 1: all five rebalance drones dock", 1500, function(t, waited)
  local arrived = landed(t, "o1", { h1a = 5 })
  if not arrived and waited < 1500 then return false end
  t.check(arrived, "the 5 empty rebalance drones launched unpowered and docked at H1a")
  return true
end)

steps.add("row 1: remove pads after flights land", 1500, function(t)
  if in_air(t) ~= 0 then return false end
  return drop_keys(t, { "o1", "h1a", "q1a", "h1b", "q1b" })
end)

-- ------------------------------------------------------------------ row 2
steps.add("row 2 stock: H2a gets 26 drones + wood, H2b gets 3 + wood", 60, function(t)
  put("h2a", DRONE, 26); put("h2a", WOOD, 10)
  put("h2b", DRONE, 3); put("h2b", WOOD, 10)
  return true
end)

steps.add("row 2: hubs docked, then primed together", 300, function(t)
  if docked(t, "h2a") == 26 and docked(t, "h2b") == 3 then
    make_hub(t, "h2a", "q2a")
    make_hub(t, "h2b", "q2b")
    put("o2", DRONE, 12)
    return true
  end
  return false
end)

steps.add("row 2: O2's 12 drones are docked (or a pass already split them 5 + 5)", 600, function(t)
  local d = docked(t, "o2")
  return d == 12 or d == 2
end)

local first_split, row2_received
steps.add("row 2: fill the nearest hub, then the next, and refill O2", 60, function(t)
  rebalance(t)
  first_split = docked(t, "o2") == 2
    and received(t, "h2a") == 5 and received(t, "h2b") == 5
  put("o2", DRONE, 8)
  return true
end)

steps.add("row 2: inbound drones reserve room at the nearest hub", 60, function(t, waited)
  -- By the next docking pass the first five drones still occupy inbound slots.
  -- A coincident automatic pass may already have assigned the refill.
  local drones = docked(t, "o2")
  local refilled = drones == 10 or (drones == 2 and received(t, "h2b") >= 13)
  if not refilled and waited < 60 then return false end
  rebalance(t)
  row2_received = { h2a = received(t, "h2a"), h2b = received(t, "h2b") }
  t.check(first_split and refilled and docked(t, "o2") == 2
    and row2_received.h2a == 5 and row2_received.h2b == 13,
    "O2 keeps 2 drones, sends its first 10 spares as 5 to H2a and 5 to H2b, "
    .. "then sends all 8 refill drones to H2b because H2a's inbound drones reserve its 5 slots")
  return true
end)

-- Eighteen launches can take over 1000 ticks before the final flight even starts.
steps.add("row 2: remove pads after flights land", 2500, function(t)
  if not landed(t, "o2", row2_received) or in_air(t) ~= 0 then return false end
  return drop_keys(t, { "o2", "h2a", "q2a", "h2b", "q2b" })
end)

-- ------------------------------------------------------------------ row 3
steps.add("row 3 stock: H3 gets 3 drones + wood (N3 stays empty)", 60, function(t)
  put("h3", DRONE, 3); put("h3", WOOD, 10)
  return true
end)

steps.add("row 3: H3 docked, primed, and O3's 6 drones funded", 300, function(t)
  if docked(t, "h3") == 3 then
    make_hub(t, "h3", "q3")
    put("o3", DRONE, 6)
    return true
  end
  return false
end)

steps.add("row 3: O3's 6 drones are docked (or a pass already sent 4 to H3)", 600, function(t)
  local d = docked(t, "o3")
  return d == 6 or d == 2
end)

local row3_received
steps.add("row 3: a pad that never supplied is not a hub", 60, function(t)
  rebalance(t)
  local o3, n3 = reg(t, "o3"), reg(t, "n3")
  row3_received = { h3 = received(t, "h3") }
  t.check(o3 and n3
    and o3.drones == 2 and row3_received.h3 == 4
    and n3.drones == 0 and n3.inbound_drones == 0,
    "O3's 4 spares flew past N3 - 8 tiles away, the nearest pad of all - because N3 never "
    .. "supplied a delivery and is not a hub, and landed at H3 (16 tiles): H3 received 4, "
    .. "N3 shows 0 docked and 0 inbound drones")
  return true
end)

steps.add("row 3: remove pads after flights land", 1500, function(t)
  if not landed(t, "o3", row3_received) or in_air(t) ~= 0 then return false end
  return drop_keys(t, { "o3", "n3", "h3", "q3" })
end)

-- ------------------------------------------------------------------ row 4
steps.add("row 4 stock: H4 gets 10 drones + wood, H4b gets 3 + wood", 60, function(t)
  put("h4", DRONE, 10); put("h4", WOOD, 10)
  put("h4b", DRONE, 3); put("h4b", WOOD, 10)
  return true
end)

steps.add("row 4: hubs docked, then primed together", 300, function(t)
  if docked(t, "h4") == 10 and docked(t, "h4b") == 3 then
    make_hub(t, "h4", "q4")
    make_hub(t, "h4b", "q4b")
    return true
  end
  return false
end)

steps.add("row 4: hubs keep all their drones", 60, function(t)
  rebalance(t)
  local h4 = reg(t, "h4")
  t.check(h4 and h4.drones == 9 and h4.queue == 1
    and received(t, "h4") == 0 and received(t, "h4b") == 0,
    "a rebalance pass never touches hubs: H4 keeps its 9 docked drones with only its one "
    .. "unpowered priming delivery queued (it received nothing itself), and hub H4b "
    .. "received 0 - spares move from non-hubs to hubs, never out of or between hubs")
  return true
end)

steps.add("row 4 pads leave the map", 400, function(t)
  if in_air(t) ~= 0 then return false end
  return drop_keys(t, { "h4", "q4", "h4b", "q4b" })
end)

-- ------------------------------------------------------------------ row 7 (no rebalance() call, ever)
local th7, t1, t5, hold_done = nil, nil, nil, false
local hold = true

steps.add("row 7 stock: O7 gets 5 drones, H7 gets 3 + wood", 60, function(t)
  put("o7", DRONE, 5)
  put("h7", DRONE, 3); put("h7", WOOD, 10)
  return true
end)

-- The only nauvis pad with room is a not-yet-hub (H7); full H5 cannot collect, so
-- nothing moves before TH. Priming H7 starts the 300-tick clock this scenario measures.
steps.add("row 7: both pads docked, then prime H7 (tick TH)", 400, function(t)
  if docked(t, "o7") == 5 and docked(t, "h7") == 3 then
    make_hub(t, "h7", "q7")
    th7 = game.tick
    return true
  end
  return false
end)

steps.add("row 7: the automatic pass drops O7 to 2 within 310 ticks of the hub", 400, function(t)
  if not th7 then
    t.check(false, "row 7: H7 was never primed as a hub, so the 300-tick auto pass cannot be measured")
    return true
  end
  local d = docked(t, "o7")
  if d == 2 then
    t1 = game.tick
    t.check(t1 - th7 <= 310,
      "with rebalance() never called: O7 fell from 5 to 2 docked drones " .. (t1 - th7)
      .. " ticks after H7 became a hub, so the rebalance pass runs by itself (every 300 "
      .. "ticks, polled every 5)")
    put("o7", DRONE, 3)                 -- refill, same tick as T1
    return true
  end
  if game.tick - th7 > 360 then
    t.check(false, "the automatic rebalance pass never dropped O7: " .. (game.tick - th7)
      .. " ticks after H7 became a hub it still shows " .. d .. " docked drones, so the "
      .. "pass does not run by itself every 300 ticks")
    return true
  end
  return false
end)

steps.add("row 7: refill holds 5 docked through T1+290, drops again by T1+320", 450, function(t)
  if not t1 then
    t.check(false, "skipped: O7 never dropped after H7 was primed, so the 300-tick cadence "
      .. "cannot be measured here")
    return true
  end
  local dt = game.tick - t1
  local d = docked(t, "o7")
  if d == 5 and not t5 then t5 = game.tick end
  if t5 and d ~= 5 and dt <= 290 then hold = false end
  if not hold_done and dt > 290 then
    t.check(t5 and (t5 - t1) <= 60 and hold,
      "the pass is a 300-tick schedule, not a fast loop: the 3 drones refilled into O7's "
      .. "chest at T1 were docked to 5 by T1+60 (observed T1+" .. (t5 and (t5 - t1) or "never")
      .. "), and every poll from then through T1+290 still saw 5 docked")
    hold_done = true
  end
  if hold_done and d == 2 then
    t.check(dt <= 320,
      "the next scheduled pass sent O7's spares home again by T1+320: back to 2 docked at "
      .. "T1+" .. dt .. ", with rebalance() never called by this scenario")
    return true
  end
  if hold_done and dt > 325 then
    t.check(false, "the second automatic pass never came: " .. dt .. " ticks after T1, O7 "
      .. "still shows " .. d .. " docked drones instead of dropping back to 2 by T1+320")
    return true
  end
  return false
end)

-- ------------------------------------------------------------------ row 6 (runs LAST)
local th6

steps.add("row 6 cleanup: remove every earlier scenario's pad, both surfaces", 60, function(t)
  for _, e in pairs(fp) do
    if e and e.valid then t.remove(e) end
  end
  return true
end)

steps.add("row 6: the air is empty so no old hub can expire into this scenario", 900, function(t)
  return in_air(t) == 0
end)

steps.add("row 6 stock: build the pads, H6 gets 10 drones + wood, H6b gets 2 + wood", 60, function(t)
  for k, pos in pairs(POS_S6) do mkpad(t, k, pos, t.surface) end
  put("h6", DRONE, 10); put("h6", WOOD, 10)
  put("h6b", DRONE, 2); put("h6b", WOOD, 10)
  return true
end)

-- No hub exists yet on this surface, so 10/2 docked drones are stable while waiting.
steps.add("row 6: H6 and H6b docked, prime H6 (tick T)", 400, function(t)
  if docked(t, "h6") == 10 and docked(t, "h6b") == 2 and reg(t, "h6") then
    make_hub(t, "h6", "q6")
    th6 = game.tick
    return true
  end
  return false
end)

-- H6b has 2 docked = exactly the reserve, so no automatic pass can move it before its
-- turn, and the plan's T+1000 prime stands (it stays a hub until ~T+19000).
steps.add("row 6: prime H6b at T + 1000", 1300, function(t)
  if not th6 then
    t.check(false, "row 6: H6 was never primed as a hub, so hub expiry cannot be measured")
    return true
  end
  if game.tick - th6 >= 1000 then
    make_hub(t, "h6b", "q6b")
    return true
  end
  return false
end)

steps.add("row 6: wait until T + 16995", 17300, function(t)
  if not th6 then return true end
  return game.tick - th6 >= 16995
end)

steps.add("row 6: at T + 17000 H6 is still a hub and keeps its drones", 100, function(t)
  if not th6 then
    t.check(false, "row 6 (T + 17000): H6 was never primed, so it cannot still be a hub")
    return true
  end
  rebalance(t)
  local h6 = reg(t, "h6")
  t.check(h6 and h6.drones == 9 and h6.queue == 1
    and (game.tick - th6 < 18000) and received(t, "h6b") == 0,
    "at T + 17000 - before the 5-minute window closes (18000 ticks after its last supply "
    .. "at T) - rebalance() still treats H6 as a hub: 9 docked drones kept, only its one "
    .. "priming delivery queued")
  return true
end)

steps.add("row 6: wait until T + 18055", 1500, function(t)
  if not th6 then return true end
  return game.tick - th6 >= 18055
end)

steps.add("row 6: at T + 18060 H6's hub status has expired", 100, function(t)
  if not th6 then
    t.check(false, "row 6 (T + 18060): H6 was never primed, so hub expiry cannot be measured")
    return true
  end
  rebalance(t)
  local h6 = reg(t, "h6")
  t.check(h6 and h6.drones == 2 and received(t, "h6b") == 7,
    "60 ticks past the 5-minute mark H6 is no longer a hub: rebalance() cut it to exactly "
    .. "2 docked drones and H6b - primed at T + 1000, still inside its own window - received "
    .. "all 7, so hub status really ends 18000 ticks after the last supply")
  return true
end)

return test
