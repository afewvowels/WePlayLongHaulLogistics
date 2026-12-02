-- WePlay: Long Haul Logistics Drones (v2) — M5a+M5b+M5c (issues #13 + #14 + #15, part of #6).
-- The dispatcher sends drones from pads that have items to pads that request them.
-- M5a covers one dispatch pass, run by the remote `dispatch()` (M5c lets it run by
-- itself every 60 ticks): per surface, every pad request with a positive shortfall
-- (request − held in the pad − that item already inbound − the pad's own robot
-- network's holdings outside the pad; drone requests are ignored) is covered by the
-- nearest other pad on the surface that has a docked drone and stock, is not on the
-- requester's robot network, and — if it requests the item itself — has a network
-- that can top its stock back up (so two outposts don't ping-pong). One job per
-- drone, each carrying min(items per drone, shortfall left, stock), queued exactly
-- like send() does through flights.queue_delivery; the supplier is marked a hub
-- (M6).
-- M5b adds WHO GOES FIRST when there aren't enough drones for every shortfall
-- (issue #14): pads are served in priority groups (0-255, default 50, higher
-- first — a whole group before any lower pad); within one priority the pads take
-- turns, at most one drone per pad per round, and the rounds keep going until a
-- round ships nothing (no drone idles while some pad can still use one); within a
-- pad, its requests take turns the same way. The pad and the request that go
-- first rotate from pass to pass through the persisted pass counter
-- `storage.dispatch_round` (R52, v1's `dispatch_round`/`serve_level`); the
-- per-pad request cursor inside a pass is pass-local. Also the remote
-- `set_priority`.
-- M5c adds the SUPPLIER load modes that decide how much each drone carries —
-- "fill": full drones; "spread" (default): the shortfall split over the
-- supplier's docked drones with a floor of 10% of a full load — and the
-- automatic pass (control.lua runs dispatch() every DISPATCH_INTERVAL ticks;
-- the remote dispatch() still runs one pass right now, and both bump the same
-- storage.dispatch_round, so rotation carries across automatic passes for free).
-- Also the remote set_fill.
-- SPEC rule 7: this module never registers events. All state lives in storage; the
-- `pass` table below is a per-call cache of game reads (inventories, networks),
-- thrown away when the pass ends.

local C = require("scripts.constants")
local pads = require("scripts.pads")
local docking = require("scripts.docking")
local flights = require("scripts.flights")

local dispatcher = {}
local DRONE = C.DRONE

local item_key = C.item_key -- R51

local function distance_sq(a, b)
  local dx, dy = a.x - b.x, a.y - b.y
  return dx * dx + dy * dy
end

-- How many of one item a single drone carries: payload / weight, at least 1;
-- an item with no weight goes by stack size (SPEC "Numbers"). Payload comes
-- from the SUPPLIER's force tier (the drone and the crew are its own).
local function items_per_drone(name, force)
  local payload = docking.payload_for(force)
  local proto = prototypes.item[name]
  local weight = proto and proto.weight
  if not weight or weight <= 0 then return (proto and proto.stack_size) or 1 end
  return math.max(1, math.floor(payload / weight))
end

-- What a pad asks the drones for: its requester point's compiled logistic
-- requests, drone filters skipped (bots deliver no drones — M3 strips the
-- request, but the dispatcher must also ignore one set the same tick, S4).
-- A CompiledLogisticFilter carries the engine's own totals: `count` is the
-- requested amount (min × section multiplier); a nil `quality` means ANY quality
-- in the API, and is treated as "normal" here, like v1 (U26: base-only mod;
-- revisit if the quality mod becomes a supported configuration).
--
-- M8: a pad in "Set requests" mode compiles its requests from the signals on its
-- circuit network — and M8 puts the pad's own drone statistics on that network.
-- Only item signals can ever be shipped, and every later step (items_per_drone,
-- the inventory/network get_item_count reads, which take an ItemWithQualityID)
-- rejects anything else, so non-item signals are dropped here. SPEC M8: "drone
-- signals must never become requests". `type` is optional in the API and reads
-- nil for items, hence the prototype check as well.
local function is_shippable(filter)
  if filter.type and filter.type ~= "item" then return false end
  return prototypes.item[filter.name] ~= nil
end

local function requested_items(entity)
  local point = entity.get_requester_point()
  local result = {}
  if not point then return result end
  for _, filter in pairs(point.filters or {}) do
    if filter.name and filter.name ~= DRONE and (filter.count or 0) > 0 and is_shippable(filter) then
      result[#result + 1] = {
        name = filter.name,
        quality = filter.quality or "normal",
        count = filter.count,
      }
    end
  end
  return result
end

-- Everything the game is asked about during one pass (inventories, logistic
-- networks, per-pad stock) is cached here, so a busy pass doesn't re-read the
-- same chest once per drone. v1's dispatch cache, ported 1:1.
local function new_pass()
  return { inv = {}, net = {}, local_counts = {}, stock = {}, lookup = {} }
end

local function pass_inventory(pass, data)
  local inv = pass.inv[data.id]
  if not inv then
    inv = data.entity.get_inventory(defines.inventory.chest)
    pass.inv[data.id] = inv
  end
  return inv
end

local function pass_network(pass, data)
  local net = pass.net[data.id]
  if net == nil then
    net = data.entity.logistic_network or false
    pass.net[data.id] = net
  end
  return net
end

-- How many of an item the pad's own robot network holds OUTSIDE the pad
-- (its own chest counts once, not twice — S6). Cached per pad and item.
local function local_count(pass, data, item, key)
  local counts = pass.local_counts[data.id]
  if not counts then
    counts = {}
    pass.local_counts[data.id] = counts
  end
  local count = counts[key]
  if count == nil then
    local net = pass_network(pass, data)
    count = 0
    if net then
      count = math.max(0, net.get_item_count(item) - pass_inventory(pass, data).get_item_count(item))
    end
    counts[key] = count
  end
  return count
end

local function request_lookup(pass, data)
  local lookup = pass.lookup[data.id]
  if not lookup then
    lookup = {}
    for _, r in pairs(requested_items(data.entity)) do lookup[item_key(r.name, r.quality)] = true end
    pass.lookup[data.id] = lookup
  end
  return lookup
end

-- What a pad can send of an item this pass. A pad supplies an item if it holds
-- it and either doesn't request it or its own network can top it back up, which
-- stops two outposts ping-ponging stock (S8: s8a requests and tops up from
-- nothing, so it is skipped; S9: s9a's network holds 200 outside the pad, so it
-- may supply). Counted down in `pass.stock` as drones are loaded.
local function stock_of(pass, data, item, key)
  local stock = pass.stock[data.id]
  if not stock then
    stock = {}
    pass.stock[data.id] = stock
  end
  local have = stock[key]
  if have == nil then
    have = pass_inventory(pass, data).get_item_count(item)
    if have > 0 and request_lookup(pass, data)[key] and local_count(pass, data, item, key) <= 0 then have = 0 end
    stock[key] = have
  end
  return have
end

-- What a pad still needs flown in for one request (0 if nothing): the request
-- minus what sits in the pad and what is already inbound (airborne OR queued —
-- v1 counts at queue time, R24, S5), and minus what its own robots can bring
-- from its own network (S6, S7).
local function remote_shortfall(pass, data, wanted, item, key)
  local have = pass_inventory(pass, data).get_item_count(item)
  local shortfall = wanted - have - (data.inbound[key] or 0)
  if shortfall <= 0 then return 0 end
  return math.max(0, shortfall - local_count(pass, data, item, key))
end

-- Nearest other pad, on another network (a pad with no network always
-- qualifies), with a docked drone and stock to spare. Same-surface comes from
-- `candidates` being one surface's pads (drones only fly within a surface, S1's
-- off-surface twin is never considered).
local function find_supplier(pass, need, candidates)
  local requester = need.data
  local requester_net = pass_network(pass, requester)
  local here = requester.entity.position
  local best, best_dist, best_have
  for _, other in pairs(candidates) do
    if other ~= requester and other.drones > 0 then
      local net = pass_network(pass, other)
      if not net or not requester_net or net ~= requester_net then
        local have = stock_of(pass, other, need.item, need.key)
        if have > 0 then
          local dist = distance_sq(other.entity.position, here)
          if not best or dist < best_dist then best, best_dist, best_have = other, dist, have end
        end
      end
    end
  end
  return best, best_have
end

-- R46: after a load, the cargo has left the supplier's LOGISTIC NETWORK, so every
-- other pad on that network now has `removed` less stock outside its own pad than
-- its cached local_count says. Without this, two outpost pads on one network that
-- each request and hold the item can both ship it out (the second one still looks
-- top-up-eligible), which SPEC M5a forbids. Fixed arithmetically — no re-read of
-- get_item_count, so the engine's network-total timing doesn't matter. The
-- supplier's own count needs nothing: its chest and the network both dropped by
-- `removed`, so "outside the pad" is unchanged. Requester shortfalls are NOT
-- recomputed mid-pass (Claude's R39 ruling: the next pass recomputes from live
-- counts, like v1).
local function invalidate_network(pass, supplier, need, removed, candidates)
  local net = pass_network(pass, supplier)
  if not net then return end -- a supplier with no network tops up nothing
  for _, other in pairs(candidates) do
    if other ~= supplier and pass.net[other.id] == net then
      local counts = pass.local_counts[other.id]
      local left = counts and counts[need.key]
      if left then
        left = math.max(0, left - removed)
        counts[need.key] = left
        if left <= 0 and request_lookup(pass, other)[need.key] then
          -- requests the item and its network can no longer top it up: no supplier
          pass.stock[other.id] = pass.stock[other.id] or {}
          pass.stock[other.id][need.key] = 0
        end
      end
    end
  end
end

-- M5c (SPEC issue #15), R62/R63 (v1's send_one_drone block, ported as it
-- stands — Claude's ruling): the load PLAN for a request is worked out ONCE, on
-- its FIRST shipment, from whichever supplier loads that drone. A fill supplier
-- sets the plan to a full drone; a spread supplier splits the shortfall over its
-- docked drones with a floor of 10% of a full load (at least 1 item):
--   load = min(items per drone, max(10% of items per drone, ceil(shortfall / docked)))
-- Later suppliers in the same pass REUSE that plan (both handoff directions), so
-- a mid-pass change of supplier never re-splits the request. The plan lives on
-- the pass-local need, so it is recomputed with each pass's shortfall.
-- Every drone actually sent is then min(plan, the CURRENT supplier's per_drone,
-- shortfall left, stock): the per_drone cap (R62) keeps a lower-tier supplier
-- from flying over its own payload when a higher-tier supplier set the plan.
local function drone_load(need, supplier, per_drone)
  if not need.load then
    if supplier.fill then
      need.load = per_drone
    else
      local docked = math.max(1, supplier.drones) -- find_supplier guarantees > 0
      local tenth = math.max(1, math.floor(per_drone * 0.1))
      need.load = math.min(per_drone, math.max(tenth, math.ceil(need.shortfall / docked)))
    end
  end
  return need.load
end

-- Load one drone for a need, exactly like send() queues a job: cargo out of
-- the supplier, one docked drone, the job on the supplier's runway, drone and
-- cargo counted inbound at the requester. Returns true if a drone was sent.
-- The plan comes from drone_load above (first shipment sets it, later
-- suppliers reuse it); the count keeps v1's full cap chain
-- min(plan, current supplier's per_drone, shortfall left, stock) — the
-- per_drone term is what R62 asked back. A load is still >= 1 (shortfall > 0
-- and stock > 0 are checked by the caller and find_supplier).
local function send_one_drone(pass, need, candidates)
  local supplier, have = find_supplier(pass, need, candidates)
  if not supplier then return false end

  local per_drone = items_per_drone(need.item.name, supplier.entity.force)
  local count = math.min(drone_load(need, supplier, per_drone), per_drone, need.shortfall, have)
  local removed = flights.queue_delivery(supplier, need.data, need.item.name, need.item.quality, count)
  if removed <= 0 then
    pass.stock[supplier.id][need.key] = 0
    return false
  end
  pass.stock[supplier.id][need.key] = have - removed
  invalidate_network(pass, supplier, need, removed, candidates)
  supplier.last_supply_tick = game.tick -- sending makes a pad a hub (M6)
  need.shortfall = need.shortfall - removed
  return true
end

-- M5b, R52 (v1 `serve_level`): serve one priority group until a round ships
-- nothing. Rotation across passes comes from the persisted pass counter, NOT from
-- stored cursors: this group's first pad is `round % count` (0-based) into the
-- id-sorted member list, and each pad's first request is `round % #needs` into its
-- key-sorted needs. A plain advancing cursor repeats the same starter exactly when
-- everyone ships (the common case), which is what R52 caught. Within the pass the
-- per-pad request cursor is a local table: after a pad's request is tried, the next
-- round starts one past it. Each pad may load at most one drone per round (SPEC:
-- "one drone per pad per round"), picking its needs from the cursor until one
-- actually ships. R57: a need whose `find_supplier` fails is marked `stuck` and
-- skipped for the rest of the pass — within one pass stock and docked drones only
-- go down, so it cannot succeed in a later round either (v1's `need.stuck`).
local function serve_group(pass, round, members, candidates)
  local count = #members
  local pad_offset = round % count
  local cursor = {} -- pad id -> request index to try first (pass-local)
  local progress = true
  while progress do
    progress = false
    for n = 1, count do
      local entry = members[(n + pad_offset - 1) % count + 1]
      local needs = entry.needs
      local m = #needs
      local start = cursor[entry.data.id] or (round % m)
      for k = 0, m - 1 do
        local index = (start + k) % m + 1
        local need = needs[index]
        if need.shortfall > 0 and not need.stuck then
          cursor[entry.data.id] = index -- next round starts one past this request
          if send_one_drone(pass, need, candidates) then
            progress = true
            break -- this pad's turn for this round is over
          end
          need.stuck = true -- nobody can supply it this pass; try the next request
        end
      end
    end
  end
end

-- One dispatch pass (remote `dispatch()`; M5c runs it every DISPATCH_INTERVAL).
function dispatcher.dispatch()
  -- R52 (v1 `dispatch_all`): one bump per pass, including passes that ship
  -- nothing, so the pad/request that go first rotate from pass to pass.
  storage.dispatch_round = (storage.dispatch_round or 0) + 1
  local round = storage.dispatch_round
  local pass = new_pass()

  -- Pads per surface (drones only fly within a surface), sorted by id so the
  -- round order and find_supplier's tie-break are deterministic.
  local by_surface = {}
  for _, data in pairs(storage.pads) do
    if data.entity and data.entity.valid then
      local index = data.entity.surface.index
      by_surface[index] = by_surface[index] or {}
      table.insert(by_surface[index], data)
    end
  end

  for _, pads_on_surface in pairs(by_surface) do
    table.sort(pads_on_surface, function(a, b) return a.id < b.id end)

    -- Every unmet need on this surface, grouped per pad: one entry per (item,
    -- quality), requests for the same item in several sections adding up to a
    -- single need so a pad never ships it twice (U25). Pads with needs only.
    local members_by_priority, priorities = {}, {}
    for _, data in ipairs(pads_on_surface) do
      local merged, order = {}, {}
      for _, request in ipairs(requested_items(data.entity)) do
        local key = item_key(request.name, request.quality)
        local entry = merged[key]
        if not entry then
          entry = { item = { name = request.name, quality = request.quality }, key = key, wanted = 0 }
          merged[key] = entry
          order[#order + 1] = entry
        end
        entry.wanted = entry.wanted + request.count
      end
      -- R61: cache "does this pad request key X" from the merged needs we just
      -- built, so stock_of/invalidate_network's request_lookup finds a hit and
      -- never re-reads the compiled filters this pass. Same keys requested_items
      -- would produce (drone filters already skipped, count > 0).
      local lookup = {}
      for _, entry in ipairs(order) do lookup[entry.key] = true end
      pass.lookup[data.id] = lookup
      local needs = {}
      for _, entry in ipairs(order) do
        local shortfall = remote_shortfall(pass, data, entry.wanted, entry.item, entry.key)
        if shortfall > 0 then
          needs[#needs + 1] = {
            data = data, item = entry.item, key = entry.key, shortfall = shortfall,
          }
        end
      end
      -- R52 (v1 sorts its need list by key within a pad): a fixed order makes the
      -- rotating request start independent of the compiled-filter order.
      table.sort(needs, function(a, b) return a.key < b.key end)
      if #needs > 0 then
        local p = data.priority or C.DEFAULT_PRIORITY
        local group = members_by_priority[p]
        if not group then
          group = {}
          members_by_priority[p] = group
          priorities[#priorities + 1] = p
        end
        group[#group + 1] = { data = data, needs = needs }
      end
    end

    -- M5b: higher priority first — a whole group is served before any lower pad
    -- gets a drone (S2/S7); inside a group the round-robin of serve_group (S4/S4b/
    -- S6), rotating across passes through the pass counter (S5/S6b, R52). Pads that
    -- can no longer reach a supplier simply ship nothing and the rounds stop.
    table.sort(priorities, function(a, b) return a > b end)
    for _, p in ipairs(priorities) do
      local members = members_by_priority[p]
      -- R61: no sort here — members are appended while walking pads_on_surface,
      -- which is already id-sorted, so the group list is sorted by construction.
      serve_group(pass, round, members, pads_on_surface)
    end
  end
end

-- M5b remote (SPEC: like the GUI does): change a pad's dispatch priority, clamped
-- to the SPEC range 0-255 and kept a whole number. Returns false for an unknown or
-- destroyed pad (R55, like flights.send: `pads.data_for_unit` can still resolve an
-- orphaned record for a tick until on_object_destroyed clears it) or a nonsense
-- value, true otherwise.
function dispatcher.set_priority(unit_number, p)
  local data = pads.data_for_unit(unit_number)
  if not (data and data.entity and data.entity.valid) then return false end
  if type(p) ~= "number" or p ~= p then return false end -- nil/NaN/strings refused
  p = math.floor(p)
  data.priority = math.max(C.MIN_PRIORITY, math.min(C.MAX_PRIORITY, p))
  return true
end

-- M5c remote (SPEC: like the GUI does): switch a pad's load mode. true = fill
-- (send full drones), false = spread (the default, split over docked drones
-- with a 10%-of-a-full-load floor). The mode lives on the pad record, so it
-- survives rotation (same id) and is what dispatch reads through drone_load.
-- Same live-entity guard as set_priority (R55); the value is coerced through
-- Lua truthiness — any non-boolean reads as a mode switch, unlike set_priority
-- there is no nonsense value to refuse (see STATUS U33).
function dispatcher.set_fill(unit_number, on)
  local data = pads.data_for_unit(unit_number)
  if not (data and data.entity and data.entity.valid) then return false end
  data.fill = on and true or false
  return true
end

return dispatcher
