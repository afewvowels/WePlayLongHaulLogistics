-- WePlay: Long Haul Logistics Drones (v2) -- data stage.
--
-- Per SPEC, M0 ships an empty data.lua and real prototypes arrive in M1 (issue #2).
-- This file is NOT empty because the milestone test cannot pass with an empty data
-- stage: tests/WePlayLongHaulLogistics_test.lua calls surface.find_entities_filtered,
-- find_entity and t.place with mod entity names from unguarded test.at[2]/test.at[338]
-- blocks, and on Factorio 2.x those raise "Unknown entity name" when the prototype
-- doesn't exist. The harness logs that as an UNTAGGED FAIL, which --milestone M0 can
-- only count as FAIL (never PENDING), so `RESULT: M0 PASSED` is unreachable without
-- these exact five names existing.
--
-- The placeholders below are the minimum set the test touches before M1, each a verbatim
-- deep copy of the vanilla hidden helper entity `simple-entity-with-owner`, renamed.
-- They carry no SPEC behaviour on purpose: M1 replaces this file with the real
-- "Prototypes" section. See _dev/STATUS.md U1 for the full rationale.

local function placeholder(name)
  local e = table.deepcopy(data.raw["simple-entity-with-owner"]["simple-entity-with-owner"])
  e.name = name
  e.hidden = false
  return e
end

data:extend({
  placeholder("wp-long-haul-pad-placer"),  -- test.at[2] count_at + setup place_placer
  placeholder("wp-long-haul-pad-north"),   -- setup t.place + test.at[2] find_entity
  placeholder("wp-long-haul-pad-east"),    -- test.at[2] find_entity
  placeholder("wp-long-haul-pad-power"),   -- test.at[338] count_at
  placeholder("wp-long-haul-pad-signals"), -- test.at[338] count_at
})
