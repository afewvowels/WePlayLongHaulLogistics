# TESTRESULTS.md
Written by ftest.py after every run, newest first. Don't edit by hand.

## 2026-12-02 15:16:45 | RESULT: M4 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M4) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
PASS: placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch from an unpowered pad (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at another pad (A + C hold all 250 plates) (expected 250, got 250)
PASS: [M4] the rerouted drone docks at another pad (expected 4, got 4)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 4, got 4)
PASS: [M4] the cargo goes back into A's inventory (expected 250, got 250)
pass=128 fail=0 pending=0

RESULT: M4 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:11:54 | RESULT: M4 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M4) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
PASS: placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch from an unpowered pad (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at another pad (A + C hold all 250 plates) (expected 250, got 250)
PASS: [M4] the rerouted drone docks at another pad (expected 4, got 4)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 4, got 4)
PASS: [M4] the cargo goes back into A's inventory (expected 250, got 250)
pass=128 fail=0 pending=0

RESULT: M4 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:09:47 | RESULT: M4 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M4) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
PASS: placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch from an unpowered pad (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at another pad (A + C hold all 250 plates) (expected 250, got 250)
PASS: [M4] the rerouted drone docks at another pad (expected 4, got 4)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 4, got 4)
PASS: [M4] the cargo goes back into A's inventory (expected 250, got 250)
pass=128 fail=0 pending=0

RESULT: M4 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:07:50 | RESULT: M3 FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_r18_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_r18_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: placed wp-long-haul-pad-north at {x = -10, y = 60}
LOG: before strip: filters_count=3 pairs{1=empty, 2=iron-plate, 3=wp-long-haul-drone}
LOG: after strip: filters_count=2 pairs{1=empty, 2=iron-plate}
LOG: get_slot(1) = empty
LOG: get_slot(2) = iron-plate
PASS: PROBE slot 2 still holds iron-plate after the strip
PASS: PROBE slot 3 (the drone) is empty after the strip
FAIL: PROBE filters_count is 1 after the strip
pass=3 fail=1 pending=0

RESULT: M3 FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:07:28 | RESULT: M3 FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_r18_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_r18_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
FAIL: could not load test file: __level__/test.lua:17: attempt to index field 'at' (a nil value)
pass=0 fail=1 pending=0

RESULT: M3 FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:53:35 | RESULT: M3 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=103 fail=0 pending=0

RESULT: M3 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:52:01 | RESULT: M3 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=103 fail=0 pending=0

RESULT: M3 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:50:31 | RESULT: M3 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=103 fail=0 pending=0

RESULT: M3 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:48:38 | RESULT: M3 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=103 fail=0 pending=0

RESULT: M3 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:47:01 | RESULT: M3 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=103 fail=0 pending=0

RESULT: M3 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:45:43 | RESULT: M3 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M3`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M3) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PASS: [M3] capacity is 20 drones with no capacity research (expected 20, got 20)
PASS: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 100000)
PASS: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 20)
PASS: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 5)
PASS: [M3] 7 drones dock in the other pad (expected 7, got 7)
PASS: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 30)
PASS: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 250000)
PASS: [M3] the leftover drones dock once there's room (expected 25, got 25)
PASS: [M3] no drones left in the inventory (expected 0, got 0)
PASS: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PASS: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 7)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=103 fail=0 pending=0

RESULT: M3 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:41:08 | RESULT: M2 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:39:17 | RESULT: M2 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:37:55 | RESULT: M2 PASSED
`ftest.py mods/WePlayLongHaulLogistics --test factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:35:34 | RESULT: PASSED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua --ticks 60`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 660 --test-arg 60

--- results ---
LOG: set_requests read: true
LOG: logistic_section_type.manual = 0
LOG: logistic_section_type.circuit_controlled = 1
LOG: logistic_section_type.transitional_request_controlled = 2
LOG: logistic_section_type.request_missing_materials_controlled = 3
LOG: section group='' is_manual=false type=1 filters={}
LOG: section group='' is_manual=true type=0 filters={{min = 5, value = {comparator = "=", name = "iron-plate", quality = "normal", type = "item"}}}
LOG: sections=2 manual=1 non-manual=1
LOG: remove_section(2) -> true
LOG: kept section 1 (non-manual), remove_section would say false
LOG: final sections=1 set_requests=true
PASS: probe ran
pass=1 fail=0

RESULT: PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:35:08 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua --ticks 60`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 660 --test-arg 60

--- results ---
LOG: trash write with request + logistics researched: read false
LOG: point.mode=5 enabled=true
FAIL: error in setup: __level__/test.lua:21: Arguments count error for 'connect_to': Expected between 1 and 3 arguments but 4 were given
LOG: section group='' is_manual=true type=0 filters={{min = 5, value = {comparator = "=", name = "iron-plate", quality = "normal", type = "item"}}}
LOG: sections=1 manual=1 non-manual=0
LOG: game-controlled def=nil
LOG: after manual-only removal: sections=0
LOG: non-manual section survived: false
PASS: probe ran
pass=1 fail=1

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:34:32 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua --ticks 60`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 660 --test-arg 60

--- results ---
LOG: min + plain string value: nil
LOG: min + table value: ERROR Can't specify non zero request with non trivial item filter condition.
LOG: min + quality value: nil
LOG: value only: nil
LOG: group section is_manual=true group='logistics'
LOG: group set_slot returned nil filters[1]={min = 7, value = {comparator = "=", name = "steel-plate", quality = "normal", type = "item"}}
LOG: min with group section: nil
LOG: default section filters after tries: {{min = 0, value = {name = "copper-plate", type = "item"}}}
LOG: personal logistics researched: false
LOG: noop: nil
LOG: trash with a request set: write true -> true read false
LOG: combinator set_slot: nil
FAIL: error in at[3]: LuaConstantCombinatorControlBehavior doesn't contain key connect_node.
LOG: section group='' is_manual=true filters={{min = 0, value = {name = "copper-plate", type = "item"}}}
LOG: section group='logistics' is_manual=true filters={{min = 7, value = {comparator = "=", name = "steel-plate", quality = "normal", type = "item"}}}
LOG: sections=2 manual=2 non-manual=0
LOG: after manual-only removal: sections_count=0
LOG: trash read again: false
LOG: vanilla chest destroy(): items on ground = 0
PASS: probe ran
pass=1 fail=1

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:34:25 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua --ticks 60`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 660 --test-arg 60

--- results ---
LOG: min + plain string value: nil
LOG: min + table value: ERROR Can't specify non zero request with non trivial item filter condition.
LOG: min + quality value: nil
LOG: value only: nil
LOG: group section is_manual=true group='logistics'
LOG: group set_slot returned nil filters[1]={min = 7, value = {comparator = "=", name = "steel-plate", quality = "normal", type = "item"}}
LOG: min with group section: nil
LOG: default section filters after tries: {{min = 0, value = {name = "copper-plate", type = "item"}}}
LOG: personal logistics researched: false
LOG: noop: nil
LOG: trash with a request set: write true -> true read false
LOG: combinator set_slot: nil
FAIL: error in at[3]: LuaConstantCombinatorControlBehavior doesn't contain key connect_node.
LOG: section group='' is_manual=true filters={{min = 0, value = {name = "copper-plate", type = "item"}}}
LOG: section group='logistics' is_manual=true filters={{min = 7, value = {comparator = "=", name = "steel-plate", quality = "normal", type = "item"}}}
LOG: sections=2 manual=2 non-manual=0
LOG: after manual-only removal: sections_count=0
LOG: trash read again: false
LOG: vanilla chest destroy(): items on ground = 0
PASS: probe ran
pass=1 fail=1

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:33:17 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua --ticks 60 --log 40`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 660 --test-arg 60

--- results ---
LOG: fresh pad sections_count: 1
LOG: trash round-trip (0 sections): false
FAIL: error in setup: Can't specify non zero request with non trivial item filter condition.
LOG: section group='' is_manual=true type=0
LOG: section group='' is_manual=true type=0
LOG: with set_requests+wires: sections=2 manual=2 non-manual=0
LOG: after manual-only removal: sections_count=0 trash=false
LOG: behavior after: set_requests=false input_networks={green = true, red = true}
PASS: probe ran
pass=1 fail=1

--- last 40 log lines ---
   0.022 System info: [CPU: Intel(R) N95, 4 cores, RAM: 15253 MB]
   0.022 Environment: DISPLAY=<unset> WAYLAND_DISPLAY=<unset> DESKTOP_SESSION=<unset> XDG_SESSION_DESKTOP=<unset> XDG_CURRENT_DESKTOP=<unset> SDL_VIDEO_DRIVER=<unset> SDL_ENABLE_STEAM_SCREEN_KEYBOARD=<unset> SteamDeck=<unset> __GL_FSAA_MODE=<unset> __GL_LOG_MAX_ANISO=<unset> __GL_SYNC_TO_VBLANK=<unset> __GL_SORT_FBCONFIGS=<unset> __GL_YIELD=<unset>
   0.024 Running in headless mode
   0.024 Audio is disabled
   0.039 Info ModManager.cpp:455: FeatureFlag: expansion
   0.041 Loading mod settings WePlayLongHaulLogistics 2.0.0 (settings.lua)
   0.043 Loading mod core 0.0.0 (data.lua)
   0.056 Loading mod base 2.1.25 (data.lua)
   0.196 Loading mod recycler 2.1.25 (data.lua)
   0.208 Loading mod WePlayLongHaulLogistics 2.0.0 (data.lua)
   0.219 Loading mod base 2.1.25 (data-updates.lua)
   0.229 Loading mod recycler 2.1.25 (data-updates.lua)
   0.288 Checksum for core: 3872468720
   0.288 Checksum of base: 139038227
   0.288 Checksum of recycler: 3293728126
   0.288 Checksum of WePlayFlightLib: 0
   0.288 Checksum of WePlayLongHaulLogistics: 2909202560
   0.463 Prototype list checksum: 2016110000
   0.485 Info PlayerData.cpp:580: Local player-data.json available
   0.486 Factorio initialised
   0.492 Blueprint storage "blueprint-storage-2.dat" was not found, trying to load previous version storage "blueprint-storage.dat"
   2.298 Loading level.dat: 895799 bytes.
   2.298 Info Scenario.cpp:153: Map version 2.1.25-10
   2.314 Blueprint storage "blueprint-storage-2.dat" was not found, trying to load previous version storage "blueprint-storage.dat"
   2.315 Checksum for script __level__/control.lua: 4156360003
   2.317 Checksum for script __WePlayLongHaulLogistics__/control.lua: 3996853774
   2.486 Script @__level__/control.lua:17: [TEST] MODS {WePlayFlightLib = "0.1.9", WePlayLongHaulLogistics = "2.0.0", base = "2.1.25", recycler = "2.1.25"}
   2.486 Script @__level__/control.lua:17: [TEST] LOG: fresh pad sections_count: 1
   2.486 Script @__level__/control.lua:17: [TEST] LOG: trash round-trip (0 sections): false
   2.486 Script @__level__/control.lua:17: [TEST] FAIL: error in setup: Can't specify non zero request with non trivial item filter condition.
   2.498 Script @__level__/control.lua:17: [TEST] LOG: section group='' is_manual=true type=0
   2.498 Script @__level__/control.lua:17: [TEST] LOG: section group='' is_manual=true type=0
   2.498 Script @__level__/control.lua:17: [TEST] LOG: with set_requests+wires: sections=2 manual=2 non-manual=0
   2.498 Script @__level__/control.lua:17: [TEST] LOG: after manual-only removal: sections_count=0 trash=false
   2.498 Script @__level__/control.lua:17: [TEST] LOG: behavior after: set_requests=false input_networks={green = true, red = true}
   2.498 Script @__level__/control.lua:17: [TEST] PASS: probe ran
   2.503 Script @__level__/control.lua:17: [TEST] DONE pass=1 fail=1
   2.503 Info RunTest.cpp:105: Test failed at tick 61
   2.503 Info GlobalContext.cpp:763: Deleting active scenario.
   2.535 Goodbye

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:32:47 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua --ticks 40 --log 60`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/probe_m2.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 640 --test-arg 40

--- results ---
LOG: fresh pad requester point exists: true
LOG: fresh pad sections_count: 1
LOG: add_section ok: true is_manual=true type=0 (manual def=0)
LOG: group set ok, is_manual after group: true
LOG: behavior input_networks: table output_networks: table
LOG: after writing input_networks: {green = false, red = true}
FAIL: error in setup: Unknown virtual-signal name: iron-plate
LOG: with set_requests+wires: sections=2 manual=2 non-manual=0
LOG: remove_section(manual 2) -> true
LOG: remove_section(manual 1) -> true
LOG: after removal: sections_count=0 (circuit section should still be there)
LOG: trash_not_requested round-trip: false
FAIL: error in at[15]: __level__/test.lua:69: attempt to index upvalue 'chest' (a nil value)
pass=0 fail=2

--- last 60 log lines ---
   0.000 2026-12-02 14:32:45; Factorio 2.1.25 (build 88022, linux64, headless, space-age)
   0.013 Operating system: Linux (Ubuntu 26.04)
   0.013 Program arguments: "/home/keith/ai-projects/factorio/bin/x64/factorio" "--test-scenario" "wp-test" "--mod-directory" "/home/keith/ai-projects/factorio-test/run/mods" "--test-ticks" "640" "--test-arg" "40" 
   0.013 Config path: /home/keith/ai-projects/factorio/config/config.ini
   0.013 Read data path: /home/keith/ai-projects/factorio/data
   0.013 Write data path: /home/keith/ai-projects/factorio [48435/100220MB]
   0.013 Binaries path: /home/keith/ai-projects/factorio/bin
   0.022 System info: [CPU: Intel(R) N95, 4 cores, RAM: 15253 MB]
   0.022 Environment: DISPLAY=<unset> WAYLAND_DISPLAY=<unset> DESKTOP_SESSION=<unset> XDG_SESSION_DESKTOP=<unset> XDG_CURRENT_DESKTOP=<unset> SDL_VIDEO_DRIVER=<unset> SDL_ENABLE_STEAM_SCREEN_KEYBOARD=<unset> SteamDeck=<unset> __GL_FSAA_MODE=<unset> __GL_LOG_MAX_ANISO=<unset> __GL_SYNC_TO_VBLANK=<unset> __GL_SORT_FBCONFIGS=<unset> __GL_YIELD=<unset>
   0.024 Running in headless mode
   0.024 Audio is disabled
   0.039 Info ModManager.cpp:455: FeatureFlag: expansion
   0.041 Loading mod settings WePlayLongHaulLogistics 2.0.0 (settings.lua)
   0.043 Loading mod core 0.0.0 (data.lua)
   0.055 Loading mod base 2.1.25 (data.lua)
   0.201 Loading mod recycler 2.1.25 (data.lua)
   0.212 Loading mod WePlayLongHaulLogistics 2.0.0 (data.lua)
   0.225 Loading mod base 2.1.25 (data-updates.lua)
   0.237 Loading mod recycler 2.1.25 (data-updates.lua)
   0.290 Checksum for core: 3872468720
   0.290 Checksum of base: 139038227
   0.290 Checksum of recycler: 3293728126
   0.290 Checksum of WePlayFlightLib: 0
   0.290 Checksum of WePlayLongHaulLogistics: 2909202560
   0.463 Prototype list checksum: 2016110000
   0.486 Info PlayerData.cpp:580: Local player-data.json available
   0.487 Factorio initialised
   0.492 Blueprint storage "blueprint-storage-2.dat" was not found, trying to load previous version storage "blueprint-storage.dat"
   2.298 Loading level.dat: 935108 bytes.
   2.298 Info Scenario.cpp:153: Map version 2.1.25-10
   2.315 Blueprint storage "blueprint-storage-2.dat" was not found, trying to load previous version storage "blueprint-storage.dat"
   2.316 Checksum for script __level__/control.lua: 3746820985
   2.317 Checksum for script __WePlayLongHaulLogistics__/control.lua: 3996853774
   2.528 Script @__level__/control.lua:17: [TEST] MODS {WePlayFlightLib = "0.1.9", WePlayLongHaulLogistics = "2.0.0", base = "2.1.25", recycler = "2.1.25"}
   2.528 Script @__level__/control.lua:17: [TEST] LOG: fresh pad requester point exists: true
   2.528 Script @__level__/control.lua:17: [TEST] LOG: fresh pad sections_count: 1
   2.528 Script @__level__/control.lua:17: [TEST] LOG: add_section ok: true is_manual=true type=0 (manual def=0)
   2.528 Script @__level__/control.lua:17: [TEST] LOG: group set ok, is_manual after group: true
   2.528 Script @__level__/control.lua:17: [TEST] LOG: behavior input_networks: table output_networks: table
   2.528 Script @__level__/control.lua:17: [TEST] LOG: after writing input_networks: {green = false, red = true}
   2.528 Script @__level__/control.lua:17: [TEST] FAIL: error in setup: Unknown virtual-signal name: iron-plate
   2.535 Script @__level__/control.lua:17: [TEST] LOG: with set_requests+wires: sections=2 manual=2 non-manual=0
   2.535 Script @__level__/control.lua:17: [TEST] LOG: remove_section(manual 2) -> true
   2.535 Script @__level__/control.lua:17: [TEST] LOG: remove_section(manual 1) -> true
   2.535 Script @__level__/control.lua:17: [TEST] LOG: after removal: sections_count=0 (circuit section should still be there)
   2.535 Script @__level__/control.lua:17: [TEST] LOG: trash_not_requested round-trip: false
   2.535 Script @__level__/control.lua:17: [TEST] FAIL: error in at[15]: __level__/test.lua:69: attempt to index upvalue 'chest' (a nil value)
   2.545 Script @__level__/control.lua:17: [TEST] DONE pass=0 fail=2
   2.545 Info RunTest.cpp:105: Test failed at tick 41
   2.545 Info GlobalContext.cpp:763: Deleting active scenario.
   2.577 Goodbye

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 14:29:16 | RESULT: M2 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:26:21 | RESULT: M2 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:24:54 | RESULT: M2 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:24:14 | RESULT: M2 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M2`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M2) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M2] the placer is swapped out right away (expected 0, got 0)
PASS: [M2] an east-facing placer becomes wp-long-haul-pad-east
PASS: [M2] a north-facing placer becomes wp-long-haul-pad-north
PASS: [M2] remote pad() knows the swapped-in pad
PASS: [M2] pad() reports its direction (expected 4, got 4)
PASS: [M2] a pad built directly (not from the placer) is registered too
PASS: [M2] pad_count counts the three pads (expected 3, got 3)
PASS: [M2] one hidden power interface under the pad (expected 1, got 1)
PASS: [M2] one hidden signal combinator under the pad (expected 1, got 1)
PASS: [M2] the signal combinator can't be destroyed
PASS: [M2] red and green script wires join the pad to its signal combinator
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got 0)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got 0)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got 0)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got 25)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got 0)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got 0)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got 0)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got 0)
PENDING: [M3] no drones left in the inventory (expected 0, got 25)
PENDING: [M3] drone requests are removed from pads
PASS: [M3] mining a pad gives its 25 docked drones back (expected 25, got 25)
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
pass=92 fail=0 pending=11

RESULT: M2 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:15:10 | RESULT: M1 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M1`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M1) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PENDING: [M2] the placer is swapped out right away (expected 0, got 1)
PENDING: [M2] an east-facing placer becomes wp-long-haul-pad-east
PENDING: [M2] a north-facing placer becomes wp-long-haul-pad-north
PENDING: [M2] remote pad() knows the swapped-in pad
PENDING: [M2] pad() reports its direction (expected 4, got nil)
PENDING: [M2] a pad built directly (not from the placer) is registered too
PENDING: [M2] pad_count counts the three pads (expected 3, got nil)
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
PENDING: [M3] drone requests are removed from pads
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] pad_count is 0 after removing every pad (expected 0, got nil)
pass=77 fail=0 pending=21

RESULT: M1 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:13:02 | RESULT: M1 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M1`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M1) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PENDING: [M2] the placer is swapped out right away (expected 0, got 1)
PENDING: [M2] an east-facing placer becomes wp-long-haul-pad-east
PENDING: [M2] a north-facing placer becomes wp-long-haul-pad-north
PENDING: [M2] remote pad() knows the swapped-in pad
PENDING: [M2] pad() reports its direction (expected 4, got nil)
PENDING: [M2] a pad built directly (not from the placer) is registered too
PENDING: [M2] pad_count counts the three pads (expected 3, got nil)
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
PENDING: [M3] drone requests are removed from pads
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] pad_count is 0 after removing every pad (expected 0, got nil)
pass=77 fail=0 pending=21

RESULT: M1 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:11:58 | RESULT: M1 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M1`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M1) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PASS: [M1] placer health (expected 500, got 500)
PASS: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PASS: [M1] pad-north type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-north is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-north has 80 slots (expected 80, got 80)
PASS: [M1] pad-north health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PASS: [M1] pad-east type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-east is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-east has 80 slots (expected 80, got 80)
PASS: [M1] pad-east health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-south' exists
PASS: [M1] pad-south type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-south is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-south has 80 slots (expected 80, got 80)
PASS: [M1] pad-south health (expected 500, got 500)
PASS: [M1] entity 'wp-long-haul-pad-west' exists
PASS: [M1] pad-west type (expected "logistic-container", got "logistic-container")
PASS: [M1] pad-west is a buffer chest (expected "buffer", got "buffer")
PASS: [M1] pad-west has 80 slots (expected 80, got 80)
PASS: [M1] pad-west health (expected 500, got 500)
PASS: [M1] item 'wp-long-haul-pad' exists
PASS: [M1] pad item places the placer (expected "wp-long-haul-pad-placer", got "wp-long-haul-pad-placer")
PASS: [M1] pad item stack size (expected 10, got 10)
PASS: [M1] item 'wp-long-haul-drone' exists
PASS: [M1] drone stack size (expected 10, got 10)
PASS: [M1] recipe 'wp-long-haul-pad' exists
PASS: [M1] recipe wp-long-haul-pad ingredients (expected "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}", got "{accumulator = 1, [\"advanced-circuit\"] = 10, concrete = 20, [\"electric-engine-unit\"] = 10, [\"steel-plate\"] = 20}")
PASS: [M1] recipe wp-long-haul-pad takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-pad starts locked
PASS: [M1] recipe 'wp-long-haul-drone' exists
PASS: [M1] recipe wp-long-haul-drone ingredients (expected "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}", got "{[\"advanced-circuit\"] = 5, [\"electric-engine-unit\"] = 2, [\"flying-robot-frame\"] = 1, [\"steel-plate\"] = 5}")
PASS: [M1] recipe wp-long-haul-drone takes 10 s (expected 10, got 10)
PASS: [M1] recipe wp-long-haul-drone starts locked
PASS: [M1] custom_input 'wp-long-haul-rotate' exists
PASS: [M1] wp-long-haul-rotate is linked to rotate (expected "rotate", got "rotate")
PASS: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PASS: [M1] wp-long-haul-reverse-rotate is linked to reverse-rotate (expected "reverse-rotate", got "reverse-rotate")
PASS: [M1] sound wp-long-haul-drone-launch exists
PASS: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PASS: [M1] pad-power type (expected "electric-energy-interface", got "electric-energy-interface")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PASS: [M1] pad-signals type (expected "constant-combinator", got "constant-combinator")
PASS: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PASS: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PASS: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PASS: [M1] technology 'wp-long-haul-logistics' exists
PASS: [M1] tech wp-long-haul-logistics prerequisites (expected "concrete,electric-energy-accumulators,robotics", got "concrete,electric-energy-accumulators,robotics")
PASS: [M1] tech wp-long-haul-logistics cost (expected 150, got 150)
PASS: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-1 prerequisites (expected "wp-long-haul-logistics", got "wp-long-haul-logistics")
PASS: [M1] tech wp-long-haul-cargo-capacity-1 cost (expected 300, got 300)
PASS: [M1] tech wp-long-haul-cargo-capacity-1 is an upgrade tech
PASS: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PASS: [M1] tech wp-long-haul-cargo-capacity-2 prerequisites (expected "production-science-pack,wp-long-haul-cargo-capacity-1", got "production-science-pack,wp-long-haul-cargo-capacity-1")
PASS: [M1] tech wp-long-haul-cargo-capacity-2 cost (expected 500, got 500)
PASS: [M1] tech wp-long-haul-cargo-capacity-2 is an upgrade tech
PASS: [M1] Long haul logistics unlocks both recipes
PASS: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PENDING: [M2] the placer is swapped out right away (expected 0, got 1)
PENDING: [M2] an east-facing placer becomes wp-long-haul-pad-east
PENDING: [M2] a north-facing placer becomes wp-long-haul-pad-north
PENDING: [M2] remote pad() knows the swapped-in pad
PENDING: [M2] pad() reports its direction (expected 4, got nil)
PENDING: [M2] a pad built directly (not from the placer) is registered too
PENDING: [M2] pad_count counts the three pads (expected 3, got nil)
PASS: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
PENDING: [M3] drone requests are removed from pads
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] pad_count is 0 after removing every pad (expected 0, got nil)
pass=77 fail=0 pending=21

RESULT: M1 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:05:14 | RESULT: M0 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M0`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M0) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PENDING: [M1] placer health (expected 500, got 100)
PENDING: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PENDING: [M1] pad-north type (expected "logistic-container", got "simple-entity-with-owner")
PENDING: [M1] pad-north is a buffer chest (expected "buffer", got nil)
PENDING: [M1] pad-north has 80 slots (expected 80, got nil)
PENDING: [M1] pad-north health (expected 500, got 100)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PENDING: [M1] pad-east type (expected "logistic-container", got "simple-entity-with-owner")
PENDING: [M1] pad-east is a buffer chest (expected "buffer", got nil)
PENDING: [M1] pad-east has 80 slots (expected 80, got nil)
PENDING: [M1] pad-east health (expected 500, got 100)
PENDING: [M1] entity 'wp-long-haul-pad-south' exists
PENDING: [M1] entity 'wp-long-haul-pad-west' exists
PENDING: [M1] item 'wp-long-haul-pad' exists
PENDING: [M1] item 'wp-long-haul-drone' exists
PENDING: [M1] recipe 'wp-long-haul-pad' exists
PENDING: [M1] recipe 'wp-long-haul-drone' exists
PENDING: [M1] custom_input 'wp-long-haul-rotate' exists
PENDING: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PENDING: [M1] sound wp-long-haul-drone-launch exists
PENDING: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PENDING: [M1] pad-power type (expected "electric-energy-interface", got "simple-entity-with-owner")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PENDING: [M1] pad-signals type (expected "constant-combinator", got "simple-entity-with-owner")
PENDING: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PENDING: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PENDING: [M1] technology 'wp-long-haul-logistics' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PENDING: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PENDING: [M2] the placer is swapped out right away (expected 0, got 1)
PENDING: [M2] an east-facing placer becomes wp-long-haul-pad-east
PENDING: [M2] a north-facing placer becomes wp-long-haul-pad-north
PENDING: [M2] remote pad() knows the swapped-in pad
PENDING: [M2] pad() reports its direction (expected 4, got nil)
PENDING: [M2] a pad built directly (not from the placer) is registered too
PENDING: [M2] pad_count counts the three pads (expected 3, got nil)
PENDING: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
PASS: [M3] drone requests are removed from pads
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] pad_count is 0 after removing every pad (expected 0, got nil)
pass=19 fail=0 pending=51

RESULT: M0 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:03:57 | RESULT: M0 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M0`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M0) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PENDING: [M1] placer health (expected 500, got 100)
PENDING: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PENDING: [M1] pad-north type (expected "logistic-container", got "simple-entity-with-owner")
PENDING: [M1] pad-north is a buffer chest (expected "buffer", got nil)
PENDING: [M1] pad-north has 80 slots (expected 80, got nil)
PENDING: [M1] pad-north health (expected 500, got 100)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PENDING: [M1] pad-east type (expected "logistic-container", got "simple-entity-with-owner")
PENDING: [M1] pad-east is a buffer chest (expected "buffer", got nil)
PENDING: [M1] pad-east has 80 slots (expected 80, got nil)
PENDING: [M1] pad-east health (expected 500, got 100)
PENDING: [M1] entity 'wp-long-haul-pad-south' exists
PENDING: [M1] entity 'wp-long-haul-pad-west' exists
PENDING: [M1] item 'wp-long-haul-pad' exists
PENDING: [M1] item 'wp-long-haul-drone' exists
PENDING: [M1] recipe 'wp-long-haul-pad' exists
PENDING: [M1] recipe 'wp-long-haul-drone' exists
PENDING: [M1] custom_input 'wp-long-haul-rotate' exists
PENDING: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PENDING: [M1] sound wp-long-haul-drone-launch exists
PENDING: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PENDING: [M1] pad-power type (expected "electric-energy-interface", got "simple-entity-with-owner")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PENDING: [M1] pad-signals type (expected "constant-combinator", got "simple-entity-with-owner")
PENDING: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PENDING: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PENDING: [M1] technology 'wp-long-haul-logistics' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PENDING: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PENDING: [M2] the placer is swapped out right away (expected 0, got 1)
PENDING: [M2] an east-facing placer becomes wp-long-haul-pad-east
PENDING: [M2] a north-facing placer becomes wp-long-haul-pad-north
PENDING: [M2] remote pad() knows the swapped-in pad
PENDING: [M2] pad() reports its direction (expected 4, got nil)
PENDING: [M2] a pad built directly (not from the placer) is registered too
PENDING: [M2] pad_count counts the three pads (expected 3, got nil)
PENDING: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
PASS: [M3] drone requests are removed from pads
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] pad_count is 0 after removing every pad (expected 0, got nil)
pass=19 fail=0 pending=51

RESULT: M0 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 14:03:17 | RESULT: M0 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M0`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M0) ---
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
PASS: [M1] entity 'wp-long-haul-pad-placer' exists
PASS: [M1] placer type (expected "simple-entity-with-owner", got "simple-entity-with-owner")
PENDING: [M1] placer health (expected 500, got 100)
PENDING: [M1] placer mines into the pad item
PASS: [M1] entity 'wp-long-haul-pad-north' exists
PENDING: [M1] pad-north type (expected "logistic-container", got "simple-entity-with-owner")
PENDING: [M1] pad-north is a buffer chest (expected "buffer", got nil)
PENDING: [M1] pad-north has 80 slots (expected 80, got nil)
PENDING: [M1] pad-north health (expected 500, got 100)
PASS: [M1] entity 'wp-long-haul-pad-east' exists
PENDING: [M1] pad-east type (expected "logistic-container", got "simple-entity-with-owner")
PENDING: [M1] pad-east is a buffer chest (expected "buffer", got nil)
PENDING: [M1] pad-east has 80 slots (expected 80, got nil)
PENDING: [M1] pad-east health (expected 500, got 100)
PENDING: [M1] entity 'wp-long-haul-pad-south' exists
PENDING: [M1] entity 'wp-long-haul-pad-west' exists
PENDING: [M1] item 'wp-long-haul-pad' exists
PENDING: [M1] item 'wp-long-haul-drone' exists
PENDING: [M1] recipe 'wp-long-haul-pad' exists
PENDING: [M1] recipe 'wp-long-haul-drone' exists
PENDING: [M1] custom_input 'wp-long-haul-rotate' exists
PENDING: [M1] custom_input 'wp-long-haul-reverse-rotate' exists
PENDING: [M1] sound wp-long-haul-drone-launch exists
PENDING: [M1] sound wp-long-haul-drone-flying exists
PASS: [M1] entity 'wp-long-haul-pad-power' exists
PENDING: [M1] pad-power type (expected "electric-energy-interface", got "simple-entity-with-owner")
PASS: [M1] entity 'wp-long-haul-pad-signals' exists
PENDING: [M1] pad-signals type (expected "constant-combinator", got "simple-entity-with-owner")
PENDING: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PENDING: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PENDING: [M1] technology 'wp-long-haul-logistics' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PENDING: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: built a east placer at {x = -40, y = 0}
LOG: built a north placer at {x = 40, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 30}
PENDING: [M2] the placer is swapped out right away (expected 0, got 1)
PENDING: [M2] an east-facing placer becomes wp-long-haul-pad-east
PENDING: [M2] a north-facing placer becomes wp-long-haul-pad-north
PENDING: [M2] remote pad() knows the swapped-in pad
PENDING: [M2] pad() reports its direction (expected 4, got nil)
PENDING: [M2] a pad built directly (not from the placer) is registered too
PENDING: [M2] pad_count counts the three pads (expected 3, got nil)
PENDING: [M3] test setup: a drone request is set on a pad
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
PASS: [M3] drone requests are removed from pads
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PENDING: [M2] pad_count is 0 after removing every pad (expected 0, got nil)
pass=19 fail=0 pending=51

RESULT: M0 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```
