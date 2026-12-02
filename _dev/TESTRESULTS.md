# TESTRESULTS.md
Written by ftest.py after every run, newest first. Don't edit by hand.

## 2026-12-02 18:49:51 | RESULT: M5a PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
PASS: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
PASS: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
PASS: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
PASS: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
PASS: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 40)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
PASS: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
PASS: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 60)
PASS: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 50)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
PASS: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
PASS: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
PASS: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
PASS: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
PASS: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
PASS: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
PASS: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
PASS: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=168 fail=0 pending=0

RESULT: M5a PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:47:18 | RESULT: M5a PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
PASS: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
PASS: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
PASS: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
PASS: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
PASS: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 40)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
PASS: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
PASS: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 60)
PASS: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 50)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
PASS: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
PASS: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
PASS: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
PASS: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
PASS: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
PASS: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
PASS: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
PASS: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=168 fail=0 pending=0

RESULT: M5a PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:45:13 | RESULT: M5a PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
PASS: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
PASS: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
PASS: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
PASS: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
PASS: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 40)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
PASS: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
PASS: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 60)
PASS: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 50)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
PASS: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
PASS: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
PASS: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
PASS: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
PASS: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
PASS: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
PASS: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
PASS: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=168 fail=0 pending=0

RESULT: M5a PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:44:59 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/m5aprobe --only M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/m5aprobe (files: M5a)
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5a ----
PASS: [M5a] nearer pA ships all 50 it holds: 1 job queued, its docked drone taken, chest empty
FAIL: [M5a] R46: farther pB keeps its 50 plates and its drone: after pA's load the shared network holds nothing outside pB, so it can no longer supply
FAIL: [M5a] r counts exactly one inbound drone (50 of its 100 covered, nothing double-shipped)
FAIL: [M5a] fresh pass: pB is ineligible by the live top-up rule (all its network stock sits inside itself), nothing else ships
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=2 fail=3

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 18:44:53 | RESULT: PASSED
`ftest.py mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/m5aprobe --only M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/m5aprobe (files: M5a)
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5a ----
PASS: [M5a] nearer pA ships all 50 it holds: 1 job queued, its docked drone taken, chest empty
PASS: [M5a] R46: farther pB keeps its 50 plates and its drone: after pA's load the shared network holds nothing outside pB, so it can no longer supply
PASS: [M5a] r counts exactly one inbound drone (50 of its 100 covered, nothing double-shipped)
PASS: [M5a] fresh pass: pB is ineligible by the live top-up rule (all its network stock sits inside itself), nothing else ships
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=5 fail=0

RESULT: PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 18:43:36 | RESULT: M5a PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
PASS: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
PASS: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
PASS: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
PASS: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
PASS: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 40)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
PASS: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
PASS: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 60)
PASS: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 50)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
PASS: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
PASS: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
PASS: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
PASS: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
PASS: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
PASS: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
PASS: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
PASS: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=168 fail=0 pending=0

RESULT: M5a PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:37:34 | RESULT: M5a PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
PASS: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
PASS: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
PASS: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
PASS: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
PASS: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 40)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
PASS: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
PASS: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 60)
PASS: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 50)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
PASS: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
PASS: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
PASS: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
PASS: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
PASS: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
PASS: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
PASS: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
PASS: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=168 fail=0 pending=0

RESULT: M5a PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:36:18 | RESULT: M5a PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
PASS: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
PASS: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
PASS: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
PASS: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
PASS: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 40)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
PASS: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
PASS: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 60)
PASS: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 50)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
PASS: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
PASS: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
PASS: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
PASS: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
PASS: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
PASS: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
PASS: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
PASS: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=168 fail=0 pending=0

RESULT: M5a PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:28:05 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] timed out: the dispatch-created job lands at r1
FAIL: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=151 fail=18 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:27:53 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] timed out: the dispatch-created job lands at r1
FAIL: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=151 fail=18 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:27:50 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 6612

--- results ---
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] timed out: the dispatch-created job lands at r1
FAIL: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=4 fail=18

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:27:19 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 6612

--- results ---
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone), pipe=5000g(50/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] timed out: the dispatch-created job lands at r1
FAIL: [M5a] the job dispatch queued delivers exactly the 100 iron plates to r1
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] one pass serves both sections of r12: 50 pipe from section 1 and all 30 available solid fuel toward the 100 requested in section 2, with two drones inbound
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=4 fail=18

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:24:56 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] the request sits in section 2 (section 1 is empty) and dispatch reads it: the only supplier holds 30 of the 100 requested and ships exactly those 30 - one job queued, one drone inbound, the last 70 stay short
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=151 fail=16 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:21:12 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 13048

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] the request sits in section 2 (section 1 is empty) and dispatch reads it: the only supplier holds 30 of the 100 requested and ships exactly those 30 - one job queued, one drone inbound, the last 70 stay short
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=151 fail=16 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 18:02:22 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 1000000

--- results ---
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone)
LOG: [M5a] uranium-238 weighs 50000 g, payload 250000 g -> one drone carries 5
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone is counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] drone requests are ignored even though the drone request is verifiably in r4's section when the pass runs: the 50 stone ship from the nearest pad, while s4b - full drone slots AND 5 spare drone items in its chest - queues nothing new, keeps its 5 spare drones, and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad (25 tiles) requests the item itself and sits in a robot network that holds none of it outside the pad (rp8's area contains nothing but s8a), so it does not supply; the farther non-requesting pad ships all 100 - skipping a supplier for merely HAVING a network fails this too
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
LOG: [M5a] iron-stick 500 g at payload 250000 g -> 500 per drone
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] a second dispatch pass on the same request ships nothing: the cargo the first pass took out of its suppliers counts as inbound at r11, so s11c keeps its stock, drone and empty runway and r11 still counts exactly two inbound drones
FAIL: [M5a] the request sits in section 2 (section 1 is empty) and dispatch reads it: the only supplier holds 30 of the 100 requested and ships exactly those 30 - one job queued, one drone inbound, the last 70 stay short
FAIL: [M5a] capped at items per drone: r13 asks for 6 uranium-238, the supplier holds 15, and exactly one drone load of 5 is taken out (stock 15 -> 10), one job queued, one drone inbound
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=4 fail=16

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 17:53:07 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 1000000

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone)
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone and cargo are counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] the 50 stone ship from the nearest pad and the drone request is ignored: the pad holding spare drones queues nothing new and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad that itself requests the item (no network to top it up) does not supply; the farther non-requesting pad ships all 100
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
PASS: [M5a] iron-stick is light enough that one drone carries the whole 100-item shortfall (500 g, payload 250000 g)
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] the only supplier holds 30 of the 100 requested and ships exactly those 30: one job queued, one drone inbound, the last 70 stay short
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=152 fail=14 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 17:52:20 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 1000000

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone)
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone and cargo are counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] the 50 stone ship from the nearest pad and the drone request is ignored: the pad holding spare drones queues nothing new and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad that itself requests the item (no network to top it up) does not supply; the farther non-requesting pad ships all 100
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
PASS: [M5a] iron-stick is light enough that one drone carries the whole 100-item shortfall (500 g, payload 250000 g)
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] the only supplier holds 30 of the 100 requested and ships exactly those 30: one job queued, one drone inbound, the last 70 stay short
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=152 fail=14 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 17:51:45 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 1000000

--- results ---
LOG: ---- M5a ----
PASS: [M5a] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5a] payload 250000 g; iron-plate=1000g(250/drone), copper-plate=1000g(250/drone), coal=2000g(125/drone), stone=2000g(125/drone), plastic-bar=500g(500/drone), sulfur=1000g(250/drone), steel-plate=2500g(100/drone), electronic-circuit=500g(500/drone), copper-cable=250g(1000/drone), iron-gear-wheel=1000g(250/drone), iron-stick=500g(500/drone), solid-fuel=1000g(250/drone)
FAIL: [M5a] the job queues on the nearer supplier sa's runway and takes its only docked drone; the farther sb is untouched
FAIL: [M5a] the cargo is taken out of sa (200 - 100 shipped) and the drone and cargo are counted inbound at r1
FAIL: [M5a] the pad 5 tiles from r1 on another surface never supplies: dispatch runs per surface, so sa ships
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0 or less) sends nothing anywhere
FAIL: [M5a] the 50 stone ship from the nearest pad and the drone request is ignored: the pad holding spare drones queues nothing new and only one drone becomes inbound
PASS: [M5a] before the pass, 60 plastic are genuinely in the air to r5 with nothing landed yet
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] of 100 requested, the 20 in the pad itself and the 30 in its robot network are each subtracted once: exactly 50 are shipped (expected 50, got 100)
FAIL: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network; the off-network pad ships the rest (40 requested - 20 the network holds = 20)
FAIL: [M5a] the closer pad that itself requests the item (no network to top it up) does not supply; the farther non-requesting pad ships all 100
FAIL: [M5a] the nearer pad requests the item itself but its robot network holds 200 outside the pad, so it may supply: s9a ships all 60 (100 -> 40) and the farther s9b is untouched
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
PASS: [M5a] iron-stick is light enough that one drone carries the whole 100-item shortfall (500 g, payload 250000 g)
FAIL: [M5a] nearest first with a stock limit: a 30-item pad sends all it has, and the next-nearest covers the remaining 70 (100 -> 30)
FAIL: [M5a] sending stops once the shortfall is covered: the far pad keeps its drone and stock, and r11 counts exactly two inbound drones
FAIL: [M5a] the only supplier holds 30 of the 100 requested and ships exactly those 30: one job queued, one drone inbound, the last 70 stay short
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=5 fail=14

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 17:24:08 | RESULT: M5a FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5a`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 1000000

--- results (scoring up to M5a) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
LOG: ---- M5a ----
PASS: [M5a] placed wp-long-haul-pad-north at {x = -80, y = -80}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -20, y = -80}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 20, y = -80}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -80, y = -30}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -60, y = -30}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -80, y = 10}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -60, y = 10}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -80, y = 50}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -60, y = 50}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -80, y = 75}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -40, y = 80}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 30, y = 70}
PASS: [M5a] placed wp-long-haul-pad-north at {x = -20, y = 65}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 10, y = 80}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 55, y = 88}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 75, y = 58}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 87, y = 58}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 55, y = 35}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 60, y = 20}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 75, y = 20}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 90, y = 20}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 30, y = -60}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 30, y = -45}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 40, y = -60}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 50, y = -60}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 80, y = -80}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 80, y = -60}
PASS: [M5a] placed wp-long-haul-pad-north at {x = 55, y = -40}
FAIL: [M5a] one job is queued on the nearest eligible supplier's runway, not the farther one
FAIL: [M5a] the job takes one docked drone out of the supplier's slots (expected 0, got 1)
FAIL: [M5a] the cargo is taken out of the supplier's inventory (200 - 100) (expected 100, got 200)
FAIL: [M5a] the drone and its cargo are counted inbound at the requester (expected 1, got 0)
FAIL: [M5a] timed out: the drone lands with exactly the shortfall
FAIL: [M5a] with 40 already held in the pad, only the 60 short are shipped (100 - 40) (expected 40, got 100)
PASS: [M5a] a request the pad can cover itself (shortfall 0) sends nothing anywhere
FAIL: [M5a] the 50 stone ship from the nearest pad and the drone request is ignored: the pad holding spare drones queues nothing new and only one drone becomes inbound
PASS: [M5a] send() queues the 60-plate delivery (expected true, got true)
FAIL: [M5a] with 60 already inbound, dispatch ships only the remaining 40 (100 - 60) (expected 60, got 100)
FAIL: [M5a] the 30 sulfur in the pad's own robot network is not flown in: 100 - 30 = 70 shipped (expected 30, got 100)
PASS: [M5a] the closest pad is skipped as a supplier because it is on the requester's own robot network
FAIL: [M5a] the off-network supplier covers the rest: 50 - 20 in the network = 30 shipped (expected 70, got 100)
FAIL: [M5a] the closer pad that itself requests the item (no network to top it up) does not supply; the farther non-requesting pad ships all 100
FAIL: [M5a] the nearer pad with a drone but no stock, and the pad with stock but no drone, are both skipped; the far pad with both ships exactly 100
FAIL: [M5a] the 5-rocket shortfall gets one job from every supplier with a drone left; the third drone does not exist, so sending stops at two jobs
FAIL: [M5a] each drone carries min(items per drone, shortfall left, stock): 2 of its 3-rocket stock (a drone lifts 2 rockets), not all of it
PASS: [M5a] the whole step sequence finished (stopped at '-')
pass=179 fail=14 pending=0

RESULT: M5a FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 17:04:03 | RESULT: M4 PASSED
`ftest.py /home/keith/ai-projects/mods/WePlayLongHaulLogistics --test /home/keith/ai-projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/ai-projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4)
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 1000000

--- results (scoring up to M4) ---
LOG: ---- M0 ----
PASS: [M0] the mod is loaded
PASS: [M0] Flight Library is loaded as a dependency
PASS: [M0] map setting wp-long-haul-fancy-flights default (expected true, got true)
PASS: [M0] map setting wp-long-haul-banking default (expected true, got true)
PASS: [M0] map setting wp-long-haul-traffic-pattern default (expected true, got true)
PASS: [M0] map setting wp-long-haul-show-map-drones default (expected false, got false)
PASS: [M0] map setting wp-long-haul-max-pads default (expected 10, got 10)
LOG: ---- M1 ----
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
LOG: ---- M2 ----
LOG: [M2] built a east placer at {x = -40, y = 0}
LOG: [M2] built a north placer at {x = 40, y = 0}
PASS: [M2] placed wp-long-haul-pad-north at {x = 0, y = 30}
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
PASS: [M2] removed pad 'east' is forgotten
PASS: [M2] removed pad 'east' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'direct' is forgotten
PASS: [M2] removed pad 'direct' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] removed pad 'north' is forgotten
PASS: [M2] removed pad 'north' leaves no hidden helpers behind (expected 0, got 0)
PASS: [M2] pad_count is 0 after removing every pad (expected 0, got 0)
LOG: ---- M3 ----
PASS: [M3] placed wp-long-haul-pad-north at {x = -40, y = 0}
PASS: [M3] placed wp-long-haul-pad-north at {x = 0, y = 30}
PASS: [M3] placed wp-long-haul-pad-north at {x = 40, y = 0}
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
LOG: ---- M4 ----
PASS: [M4] placed wp-long-haul-pad-north at {x = -50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 50}
PASS: [M4] placed wp-long-haul-pad-north at {x = 50, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: [M4] placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
PASS: [M4] ...and stays queued on the runway (expected 1, got 1)
PASS: [M4] the drone launches once the pad has power
PASS: [M4] the runway queue is empty after the launch (expected 0, got 0)
PASS: [M4] a launch draws 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
LOG: [M4] the A->B flight took 470 ticks
PASS: [M4] the drone lands at B and unloads its 50 iron plates (expected 50, got 50)
PASS: [M4] the drone docks at B (expected 1, got 1)
PASS: [M4] B no longer counts it as inbound (expected 0, got 0)
PASS: [M4] A's power use drops back to 500 kW after the launch (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: [M4] send() queues a second delivery (expected true, got true)
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: [M4] placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: [M4] placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole step sequence finished (stopped at '-')
pass=147 fail=0 pending=0

RESULT: M4 PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 16:57:32 | RESULT: PASSED
`ftest.py mods/WePlayLongHaulLogistics --test factorio-test/tests/probe5_m5_test.lua`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: factorio-test/tests/probe5_m5_test.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 36600

--- results ---
PASS: placed wp-long-haul-pad-north at {x = -40, y = 20}
PASS: placed wp-long-haul-pad-north at {x = -24, y = 26}
PASS: placed wp-long-haul-pad-north at {x = 66, y = 30}
PASS: placed wp-long-haul-pad-north at {x = 16, y = 30}
PASS: placed wp-long-haul-pad-north at {x = -66, y = -40}
PASS: placed wp-long-haul-pad-north at {x = -6, y = -40}
LOG: P5 first arrival (17.9 tiles): 699
LOG: P5 arrival (50 tiles): 861
LOG: P5 arrival (60 tiles): 861 total ticks from send: 882
pass=6 fail=0

RESULT: PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 16:31:21 | RESULT: M5 FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua --milestone M5`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics_test.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M5) ---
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
PASS: placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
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
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: placed wp-long-haul-pad-north at {x = -85, y = -65}
PASS: placed wp-long-haul-pad-north at {x = -65, y = -88}
PASS: placed wp-long-haul-pad-north at {x = -25, y = -88}
PASS: placed wp-long-haul-pad-north at {x = -25, y = -20}
PASS: placed wp-long-haul-pad-north at {x = 25, y = -40}
PASS: placed wp-long-haul-pad-north at {x = -45, y = 25}
PASS: placed wp-long-haul-pad-north at {x = -81, y = 26}
PASS: placed wp-long-haul-pad-north at {x = -70, y = 25}
PASS: placed wp-long-haul-pad-north at {x = 5, y = -70}
PASS: placed wp-long-haul-pad-north at {x = -48, y = -60}
PASS: placed wp-long-haul-pad-north at {x = -30, y = -70}
PASS: placed wp-long-haul-pad-north at {x = 50, y = -45}
PASS: placed wp-long-haul-pad-north at {x = -55, y = -10}
PASS: placed wp-long-haul-pad-north at {x = -25, y = -10}
PASS: placed wp-long-haul-pad-north at {x = 55, y = -10}
PASS: placed wp-long-haul-pad-north at {x = 25, y = -10}
PASS: placed wp-long-haul-pad-north at {x = 60, y = -15}
PASS: placed wp-long-haul-pad-north at {x = 60, y = 8}
PASS: placed wp-long-haul-pad-north at {x = 60, y = -70}
PASS: placed wp-long-haul-pad-north at {x = -20, y = -58}
PASS: placed wp-long-haul-pad-north at {x = -60, y = -60}
PASS: placed wp-long-haul-pad-north at {x = 35, y = -15}
PASS: placed wp-long-haul-pad-north at {x = 70, y = -30}
PASS: placed storage-chest at {x = -90, y = -92}
PASS: placed storage-chest at {x = -16, y = -42}
PASS: placed storage-chest at {x = -95, y = -45}
PASS: placed storage-chest at {x = -15, y = -50}
PASS: placed roboport at {x = -85, y = -85}
PASS: placed roboport at {x = -25, y = -40}
PASS: [M5] remote pad() reports a pad
PASS: [M5] a new pad's priority is the default 50 (expected 50, got 50)
PASS: [M5] a new pad spreads loads by default (fill false) (expected false, got false)
LOG: probeN pads=25 7@44 d1 q0 i0 | 8@47 d0 q0 i0 | 11@73 d0 q0 i0 | 12@76 d2 q0 i0 | 13@79 d2 q0 i0 | 14@82 d0 q0 i0 | 15@85 d2 q0 i0 | 16@88 d0 q0 i0 | 17@91 d0 q0 i0 | 18@94 d2 q0 i0 | 19@97 d0 q0 i0 | 20@100 d0 q0 i0 | 21@103 d2 q0 i0 | 22@106 d0 q0 i0 | 23@109 d0 q0 i0 | 24@112 d2 q0 i0 | 25@115 d0 q0 i0 | 26@118 d2 q0 i0 | 27@121 d0 q0 i0 | 28@124 d2 q0 i0 | 29@127 d2 q0 i0 | 30@130 d2 q0 i0 | 31@133 d0 q0 i0 | 32@136 d2 q0 i0 | 33@139 d0 q0 i0
PASS: [M5] a request the requester's own robot network covers counts no shortfall (expected 0, got 0)
PASS: [M5] the nearest holding pad does not supply a covered request (expected 0, got 0)
PASS: [M5] a pad without any unmet request gets nothing dispatched (expected 0, got 0)
PASS: [M5] a request the pad already holds causes no dispatch (expected 0, got 0)
LOG: probeS dump: id7@u44 d1 q0 i0
FAIL: [M5] the shortfall left after subtracting held stock is dispatched (expected 1, got 0)
PASS: [M5] a pad with a shortfall queues nothing itself (expected 0, got 0)
FAIL: [M5] the nearest supplier with drones and stock is used (expected 1, got 0)
PASS: [M5] the farther supplier is ignored even with more stock (expected 0, got 0)
FAIL: [M5] the shortfall beyond the requester's own network is flown in (expected 1, got 0)
PASS: [M5] a supplier on the requester's own robot network is not used (expected 0, got 0)
FAIL: [M5] a supplier on no network is used while a same-network pad is skipped (expected 1, got 0)
PASS: [M5] a pad that requests an item does not supply it (expected 0, got 0)
PASS: [M5] the requesting supplier keeps its stock instead of queueing (expected 0, got 0)
FAIL: [M5] set_priority changes the pad's reported priority (expected 100, got 50)
LOG: probeP rhi filters: {{c = 3000, n = "steel-plate", q = "normal"}} | rlo: {{c = 3000, n = "steel-plate"}}
LOG: probeP after dispatch rhi={capacity = 30, direction = 0, drones = 0, fill = false, id = 16, inbound_drones = 0, payload = 250000, priority = 50, queue = 0} rlo={capacity = 30, direction = 0, drones = 0, fill = false, id = 17, inbound_drones = 0, payload = 250000, priority = 50, queue = 0} sp={capacity = 30, direction = 0, drones = 2, fill = false, id = 18, inbound_drones = 0, payload = 250000, priority = 50, queue = 0}
FAIL: [M5] the higher-priority pad gets the drone (expected 1, got 0)
PASS: [M5] the default-priority pad waits, though its pad is nearer to the supplier (expected 0, got 0)
FAIL: [M5] only one job is queued while one drone was free (expected 1, got 0)
FAIL: [M5] a supplier with two free drones queues two jobs, one drone at a time (expected 2, got 0)
FAIL: [M5] same-priority pads take turns: each requester gets one drone, neither takes both
FAIL: [M5] each queued job takes one docked drone from the supplier (expected 0, got 2)
FAIL: [M5] a spread pad splits a 3000 shortfall over its 2 drones: two jobs (expected 2, got 0)
FAIL: [M5] both spread jobs count inbound at the requester (expected 2, got 0)
FAIL: [M5] set_fill marks the pad as a fill pad (expected true, got false)
FAIL: [M5] a fill pad loads the whole shortfall onto one drone (expected 1, got 0)
FAIL: [M5] the fill delivery counts one inbound drone (expected 1, got 0)
PASS: [M5] no job before the first pass that runs by itself (expected 0, got 0)
FAIL: [M5] dispatch runs by itself every 60 ticks: timed out after 70 ticks
FAIL: [M5] the first spread drone carries at least 10% of a full load: timed out after 1500 ticks
FAIL: [M5] inbound cargo counts against the shortfall: timed out after 1500 ticks
FAIL: [M5] the fill drone delivers one full drone load: timed out after 1500 ticks
PASS: [M5] the near supplier launched its queued job (expected 0, got 0)
PASS: [M5] the far supplier never queued anything (expected 0, got 0)
PASS: [M5] the far supplier's 7000 plates are untouched
FAIL: [M5] the requesting pad supplies when its own robot network can top it back up (expected 1, got 0)
FAIL: [M5] the needy pad now counts the delivery inbound (expected 1, got 0)
PASS: [M5] no drone is dispatched to a request for drones (expected 0, got 0)
PASS: [M5] a pad holding loose drones in its inventory queues nothing for them (expected 0, got 0)
FAIL: [M5] set_fill's change is still on the pad when the flight lands (expected true, got false)
PASS: placed wp-long-haul-pad-north at {x = -55, y = -30}
FAIL: [M5] set_fill's change is still on the pad when the flight lands (expected true, got false)
LOG: [M5] hub marking deferred: remote rebalance() is an M6 function, not built yet
PASS: [M4] the whole flight sequence finished (no step ran out of ticks)
PASS: [M5] the whole dispatcher sequence finished (no step ran out of ticks)
pass=194 fail=23 pending=0

RESULT: M5 FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:48:55 | RESULT: M4 PASSED
`ftest.py /home/keith/ai-projects/mods/WePlayLongHaulLogistics --test /home/keith/ai-projects/benchmarks/WePlayLongHaulLogistics/next-test/WePlayLongHaulLogistics_test.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/ai-projects/benchmarks/WePlayLongHaulLogistics/next-test/WePlayLongHaulLogistics_test.lua
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 36600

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
PASS: placed wp-long-haul-pad-north at {x = 20, y = 80}
PASS: placed wp-long-haul-pad-north at {x = 90, y = -80}
PASS: [M4] send() queues a delivery from A to B (expected true, got true)
PASS: [M4] the delivery takes one docked drone (expected 4, got 4)
PASS: [M4] the delivery waits on A's runway (expected 1, got 1)
PASS: [M4] B counts the drone as inbound (expected 1, got 1)
PASS: [M4] the cargo is taken out of A's inventory (expected 250, got 250)
PASS: [M4] a loaded drone doesn't launch with just under 1 MJ stored (expected 0, got 0)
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
PASS: [M4] the rerouted cargo lands at D, the nearest pad with room (A and C are full) (expected 30, got 30)
PASS: [M4] the rerouted drone docks at D (expected 1, got 1)
PASS: [M4] nothing goes to E, which has room but is further (expected 0, got 0)
PASS: [M4] A still holds the 220 plates it didn't send (expected 220, got 220)
PASS: [M4] no cargo is spilled on the ground (expected 0, got 0)
PASS: [M4] send() queues a delivery to C (expected true, got true)
PASS: [M4] no drone takes off for a pad that's gone (expected 0, got 0)
PASS: [M4] the drone re-docks at A (expected 30, got 30)
PASS: [M4] the cargo goes back into A's inventory (expected 220, got 220)
PASS: placed wp-long-haul-pad-north at {x = -20, y = 20}
PASS: placed wp-long-haul-pad-north at {x = -80, y = 20}
PASS: [M4] send() queues a delivery from F to D (expected true, got true)
PASS: [M4] send() queues a delivery from G to D (expected true, got true)
PASS: [M4] D counts both queued deliveries as inbound (expected 2, got 2)
PASS: [M4] mining a pad returns its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] mining a pad returns its inventory plus the queued cargo (100 plates) (expected 100, got 100)
PASS: [M4] removing F releases its reservation at D exactly once (expected 1, got 1)
PASS: [M4] a destroyed pad spills its docked drones plus the one queued on its runway (expected 3, got 3)
PASS: [M4] a destroyed pad spills the queued cargo (at least 40 plates, got 40)
PASS: [M4] destroying G releases its reservation at D exactly once (expected 0, got 0)
PASS: [M4] the whole flight sequence finished (no step ran out of ticks)
pass=144 fail=0 pending=0

RESULT: M4 PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 15:35:57 | RESULT: M4 PASSED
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

## 2026-12-02 15:33:06 | RESULT: M4 PASSED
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

## 2026-12-02 15:29:58 | RESULT: M4 PASSED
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

## 2026-12-02 15:29:41 | RESULT: M4 PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/m4fix_probe.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/m4fix_probe.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M4) ---
PASS: placed wp-long-haul-pad-north at {x = -3, y = -3}
PASS: placed wp-long-haul-pad-north at {x = 60, y = 0}
PASS: placed wp-long-haul-pad-north at {x = -60, y = 0}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 60}
PASS: placed wp-long-haul-pad-north at {x = 0, y = -60}
PASS: send queues while unpowered (expected true, got true)
PASS: one docked drone taken (expected 19, got 19)
PASS: job waits on the runway (expected 1, got 1)
PASS: cargo taken out (expected 250, got 250)
PASS: p2 holds the reservation (expected 1, got 1)
PASS: the refill came out of the chest (expected 4, got 4)
PASS: queue drained although the pad never had power (expected 0, got 0)
PASS: cargo refunded to A's inventory (expected 300, got 300)
PASS: still exactly at capacity after the refund (expected 20, got 20)
PASS: R29: the refund parked the drone in the chest (expected 5, got 5)
PASS: the removed pad is gone (expected nil, got nil)
PASS: no flight started for the dead destination (expected 0, got 0)
PASS: no 1 MW spike was drawn by the cancellation (expected 8333.3333333333 +/- 1, got 8333.3333333333)
PASS: the next send queues (expected true, got true)
PASS: launched on the tick after the send (no 60-tick penalty from the cancel)
PASS: a real launch does draw 1 MW (expected 16666.666666667 +/- 1, got 16666.666666667)
PASS: send to another surface is refused (expected false, got false)
PASS: send from another surface is refused (expected false, got false)
PASS: nothing was taken from the origin (expected 295, got 295)
PASS: no drone was taken (expected 20, got 20)
PASS: no job was queued (expected 0, got 0)
PASS: no inbound was counted (expected 0, got 0)
PASS: the far pad's inventory is untouched (expected 10, got 10)
PASS: unknown item rejected (expected false, got false)
PASS: count 0 rejected (expected false, got false)
PASS: negative count rejected (expected false, got false)
PASS: fractional count rejected (expected false, got false)
PASS: NaN rejected (expected false, got false)
PASS: count over uint32 rejected (expected false, got false)
PASS: string count rejected (expected false, got false)
PASS: non-string item rejected (expected false, got false)
PASS: inventory untouched by the failed sends (expected 295, got 295)
PASS: drones untouched by the failed sends (expected 20, got 20)
PASS: p3 queues a loaded job (unpowered) (expected true, got true)
PASS: p4 holds the reservation (expected 1, got 1)
PASS: the reservation was released (expected 0, got 0)
PASS: p3 is gone (expected nil, got nil)
PASS: nothing took off from the dead origin (expected 0, got 0)
PASS: p4 has the room again for the reroute below (expected 0, got 0)
PASS: p1 queues a delivery to p5 (expected true, got true)
PASS: reroute went to the freed p4, not the phantom-full state
PASS: the drone docked at p4 (expected 1, got 1)
PASS: the cargo arrived at p4 (expected 10, got 10)
PASS: inbound released on arrival (expected 0, got 0)
PASS: probe sequence completed
pass=50 fail=0 pending=0

RESULT: M4 PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:28:56 | RESULT: M4 FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/m4fix_probe2.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/m4fix_probe2.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M4) ---
PASS: placed wp-long-haul-pad-north at {x = 0, y = -50}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 50}
PASS: placed wp-long-haul-pad-north at {x = -70, y = -50}
PASS: placed wp-long-haul-pad-north at {x = -40, y = -50}
PASS: send far (expected true, got true)
LOG: far: flights=1 at +100
LOG: far: flights=1 at +200
LOG: far: flights=1 at +300
LOG: far: flights=1 at +400
LOG: far: flights=1 at +500
LOG: far: flights=1 at +600
LOG: far: flights=1 at +700
LOG: far: flights=1 at +800
LOG: far: flights=1 at +900
FAIL: timed out: far flight lands
PASS: send close (30 tiles) (expected true, got true)
LOG: close: flights=1 at +100
LOG: close: flights=1 at +200
LOG: close: flights=1 at +300
LOG: close: flights=1 at +400
pass=6 fail=1 pending=0

RESULT: M4 FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 15:28:20 | RESULT: M4 PASSED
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

## 2026-12-02 15:27:58 | RESULT: M4 FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/keith/.hermes/profiles/junior/cache/scratch/m4fix_probe2.lua --milestone M4`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/keith/.hermes/profiles/junior/cache/scratch/m4fix_probe2.lua
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 36600

--- results (scoring up to M4) ---
PASS: placed wp-long-haul-pad-north at {x = 0, y = -50}
PASS: placed wp-long-haul-pad-north at {x = 0, y = 50}
PASS: placed wp-long-haul-pad-north at {x = -70, y = -50}
PASS: placed wp-long-haul-pad-north at {x = -40, y = -50}
PASS: send far (expected true, got true)
LOG: far: flights=1 at +100
LOG: far: flights=1 at +200
LOG: far: flights=1 at +300
LOG: far: flights=1 at +400
LOG: far: flights=1 at +500
LOG: far: flights=1 at +600
LOG: far: flights=1 at +700
LOG: far: flights=1 at +800
LOG: far: flights=1 at +900
FAIL: timed out: far flight lands
PASS: send close (30 tiles) (expected true, got true)
LOG: close: flights=1 at +100
LOG: close: flights=1 at +200
LOG: close: flights=1 at +300
LOG: close: flights=1 at +400
pass=6 fail=1 pending=0

RESULT: M4 FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```
