# TESTRESULTS.md
Written by ftest.py after every run, newest first. Don't edit by hand.

## 2026-12-02 21:15:59 | RESULT: M5c PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 0/1)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p15 has 2 inbound drones (want 2) while p25 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
PASS: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
PASS: [M5c] each drone carries the load worked out ONCE when the request's first drone was loaded (ceil(250 / 4) = 63), the last one only the shortfall left: R1's chest grew in 4 arrivals of sorted {61,63,63,63}, expected {61,63,63,63} (a per-drone re-split gives {63,63,62,62})
PASS: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got true)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
PASS: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
PASS: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
PASS: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
PASS: [M5c] deadline 1: the mod's own pass queued the first job within 70 ticks of the request (observed after 50 ticks, no dispatch() call)
PASS: [M5c] the gap between passes is not a fast loop: through T+55 every poll saw F unchanged at 1 queued job, 1 drone docked, 125 solid-fuel left and R5 with 1 inbound drone (the request was raised to 187 on tick T, so a pass running every few ticks would already have queued the second job)
PASS: [M5c] deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after 60): F now has 2 queued jobs, 0 docked drones and 63 solid-fuel left, R5 counts 2 inbound drones - the pass is automatic, honours fill, and runs every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=210 fail=0 pending=0

RESULT: M5c PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 21:14:22 | RESULT: M5c PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 0/1)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p15 has 2 inbound drones (want 2) while p25 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
PASS: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
PASS: [M5c] each drone carries the load worked out ONCE when the request's first drone was loaded (ceil(250 / 4) = 63), the last one only the shortfall left: R1's chest grew in 4 arrivals of sorted {61,63,63,63}, expected {61,63,63,63} (a per-drone re-split gives {63,63,62,62})
PASS: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got true)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
PASS: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
PASS: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
PASS: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
PASS: [M5c] deadline 1: the mod's own pass queued the first job within 70 ticks of the request (observed after 50 ticks, no dispatch() call)
PASS: [M5c] the gap between passes is not a fast loop: through T+55 every poll saw F unchanged at 1 queued job, 1 drone docked, 125 solid-fuel left and R5 with 1 inbound drone (the request was raised to 187 on tick T, so a pass running every few ticks would already have queued the second job)
PASS: [M5c] deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after 60): F now has 2 queued jobs, 0 docked drones and 63 solid-fuel left, R5 counts 2 inbound drones - the pass is automatic, honours fill, and runs every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=210 fail=0 pending=0

RESULT: M5c PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 21:13:46 | RESULT: M5c PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 0/1)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p15 has 2 inbound drones (want 2) while p25 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
PASS: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
PASS: [M5c] each drone carries the load worked out ONCE when the request's first drone was loaded (ceil(250 / 4) = 63), the last one only the shortfall left: R1's chest grew in 4 arrivals of sorted {61,63,63,63}, expected {61,63,63,63} (a per-drone re-split gives {63,63,62,62})
PASS: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got true)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
PASS: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
PASS: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
PASS: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
PASS: [M5c] deadline 1: the mod's own pass queued the first job within 70 ticks of the request (observed after 50 ticks, no dispatch() call)
PASS: [M5c] the gap between passes is not a fast loop: through T+55 every poll saw F unchanged at 1 queued job, 1 drone docked, 125 solid-fuel left and R5 with 1 inbound drone (the request was raised to 187 on tick T, so a pass running every few ticks would already have queued the second job)
PASS: [M5c] deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after 60): F now has 2 queued jobs, 0 docked drones and 63 solid-fuel left, R5 counts 2 inbound drones - the pass is automatic, honours fill, and runs every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=210 fail=0 pending=0

RESULT: M5c PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 21:12:17 | RESULT: M5c PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 0/1)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p15 has 2 inbound drones (want 2) while p25 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
PASS: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
PASS: [M5c] each drone carries the load worked out ONCE when the request's first drone was loaded (ceil(250 / 4) = 63), the last one only the shortfall left: R1's chest grew in 4 arrivals of sorted {61,63,63,63}, expected {61,63,63,63} (a per-drone re-split gives {63,63,62,62})
PASS: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got true)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
PASS: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
PASS: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
PASS: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
PASS: [M5c] deadline 1: the mod's own pass queued the first job within 70 ticks of the request (observed after 50 ticks, no dispatch() call)
PASS: [M5c] the gap between passes is not a fast loop: through T+55 every poll saw F unchanged at 1 queued job, 1 drone docked, 125 solid-fuel left and R5 with 1 inbound drone (the request was raised to 187 on tick T, so a pass running every few ticks would already have queued the second job)
PASS: [M5c] deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after 60): F now has 2 queued jobs, 0 docked drones and 63 solid-fuel left, R5 counts 2 inbound drones - the pass is automatic, honours fill, and runs every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=210 fail=0 pending=0

RESULT: M5c PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 21:09:28 | RESULT: M5c PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 0/1)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p15 has 2 inbound drones (want 2) while p25 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
PASS: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
PASS: [M5c] each drone carries the load worked out ONCE when the request's first drone was loaded (ceil(250 / 4) = 63), the last one only the shortfall left: R1's chest grew in 4 arrivals of sorted {61,63,63,63}, expected {61,63,63,63} (a per-drone re-split gives {63,63,62,62})
PASS: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got true)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
PASS: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
PASS: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
PASS: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
PASS: [M5c] deadline 1: the mod's own pass queued the first job within 70 ticks of the request (observed after 50 ticks, no dispatch() call)
PASS: [M5c] the gap between passes is not a fast loop: through T+55 every poll saw F unchanged at 1 queued job, 1 drone docked, 125 solid-fuel left and R5 with 1 inbound drone (the request was raised to 187 on tick T, so a pass running every few ticks would already have queued the second job)
PASS: [M5c] deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after 60): F now has 2 queued jobs, 0 docked drones and 63 solid-fuel left, R5 counts 2 inbound drones - the pass is automatic, honours fill, and runs every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=210 fail=0 pending=0

RESULT: M5c PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 21:07:24 | RESULT: M5c PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 0/1)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p15 has 2 inbound drones (want 2) while p25 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
PASS: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
PASS: [M5c] each drone carries the load worked out ONCE when the request's first drone was loaded (ceil(250 / 4) = 63), the last one only the shortfall left: R1's chest grew in 4 arrivals of sorted {61,63,63,63}, expected {61,63,63,63} (a per-drone re-split gives {63,63,62,62})
PASS: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got true)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
PASS: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
PASS: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
PASS: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
PASS: [M5c] deadline 1: the mod's own pass queued the first job within 70 ticks of the request (observed after 50 ticks, no dispatch() call)
PASS: [M5c] the gap between passes is not a fast loop: through T+55 every poll saw F unchanged at 1 queued job, 1 drone docked, 125 solid-fuel left and R5 with 1 inbound drone (the request was raised to 187 on tick T, so a pass running every few ticks would already have queued the second job)
PASS: [M5c] deadline 2: the NEXT scheduled pass queued the second job by T+60 (observed after 60): F now has 2 queued jobs, 0 docked drones and 63 solid-fuel left, R5 counts 2 inbound drones - the pass is automatic, honours fill, and runs every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=210 fail=0 pending=0

RESULT: M5c PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:54:54 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] timed out: the four spread loads arrive at R1 as the once-computed split
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
FAIL: [M5c] deadline 1: the automatic pass never queued the job - 75 ticks after the request, F still has 0 queued jobs (the pass is not running by itself every 60 ticks)
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=201 fail=7 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:54:44 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] timed out: the four spread loads arrive at R1 as the once-computed split
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
FAIL: [M5c] deadline 1: the automatic pass never queued the job - 75 ticks after the request, F still has 0 queued jobs (the pass is not running by itself every 60 ticks)
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=201 fail=7 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:54:29 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 4612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] timed out: the four spread loads arrive at R1 as the once-computed split
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones. The supplier sets the load even when R4e is in fill mode
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] RG receives two loads of 50 and 100 steel-plate without spills (observed sorted loads {50,100})
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
FAIL: [M5c] deadline 1: the automatic pass never queued the job - 75 ticks after the request, F still has 0 queued jobs (the pass is not running by itself every 60 ticks)
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=13 fail=7

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:52:08 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] timed out: the four spread loads arrive at R1 as the once-computed split
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] both capped jobs really carried their share: RG's chest holds exactly 150 steel-plate (P=100 + floor(P/2)=50), got 150, with none of it spilled on the ground
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
FAIL: [M5c] deadline 1: the automatic pass never queued the job - 75 ticks after the request, F still has 0 queued jobs (the pass is not running by itself every 60 ticks)
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=201 fail=7 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:51:29 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 20072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] timed out: the four spread loads arrive at R1 as the once-computed split
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] both capped jobs really carried their share: RG's chest holds exactly 150 steel-plate (P=100 + floor(P/2)=50), got 150, with none of it spilled on the ground
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
FAIL: [M5c] deadline 1: the automatic pass never queued the job - 75 ticks after the request, F still has 0 queued jobs (the pass is not running by itself every 60 ticks)
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=201 fail=7 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:50:49 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 4612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250, steel-plate=100
LOG: [M5c] row 1 delivery guard: once-computed split sorted {61,63,63,63} vs re-split {62,62,63,63} (differ: true)
PASS: [M5c] coal's one-drone load P=125 is odd, so row 1's 2P shortfall over 4 drones separates the SPEC once-per-request split {61,63,63,63} from a per-drone re-split {62,62,63,63} - the delivery check below can actually fail
PASS: [M5c] each supplier queued exactly one priming job and became a hub: all 7 suppliers show queue == 1, 0 did not
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] timed out: the four spread loads arrive at R1 as the once-computed split
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] the spread load ceil(4P / 2 drones) = 200 is capped to one full drone (100), so G's 2 drones leave with 100 and the remaining 50 (the stock term): G has 2 queued jobs, 0 docked drones and 0 steel-plate of its 150, and RG counts 2 inbound drones
PASS: [M5c] both capped jobs really carried their share: RG's chest holds exactly 150 steel-plate (P=100 + floor(P/2)=50), got 150, with none of it spilled on the ground
PASS: [M5c] setting a request queues no job at once: on the very tick the request appears, pad(F) still has 0 queued jobs (the dispatch pass is scheduled, not immediate) (expected 0, got 0)
FAIL: [M5c] deadline 1: the automatic pass never queued the job - 75 ticks after the request, F still has 0 queued jobs (the pass is not running by itself every 60 ticks)
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=13 fail=7

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:40:00 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 18472

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
FAIL: [M5c] timed out: the dispatch pass runs by itself on a 60-tick schedule
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=197 fail=6 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:39:22 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 18472

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
FAIL: [M5c] timed out: the dispatch pass runs by itself on a 60-tick schedule
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=197 fail=6 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:39:12 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 3012

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
FAIL: [M5c] timed out: the dispatch pass runs by itself on a 60-tick schedule
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=9 fail=6

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:37:31 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
LOG: [M5c] PROBE a{q=1,d=4,inv=0,rinv=250} b{q=1,d=4,inv=0,rinv=1000} c{q=1,d=10,inv=0,rinv=250} d{q=1,d=3,inv=0,rinv=125} e{q=1,d=3,inv=0,rinv=125} f{q=1,d=2,inv=0,rinv=250}
LOG: [M5c] PROBE a{q=0,d=4,inv=0,rinv=250} b{q=0,d=4,inv=0,rinv=1000} c{q=0,d=10,inv=0,rinv=250} d{q=0,d=3,inv=0,rinv=125} e{q=0,d=3,inv=0,rinv=125} f{q=0,d=2,inv=0,rinv=250}
LOG: [M5c] PROBE a{q=0,d=4,inv=0,rinv=250} b{q=0,d=4,inv=0,rinv=1000} c{q=0,d=10,inv=0,rinv=250} d{q=0,d=3,inv=0,rinv=125} e{q=0,d=3,inv=0,rinv=125} f{q=0,d=2,inv=0,rinv=250}
LOG: [M5c] PROBE a{q=0,d=4,inv=0,rinv=250} b{q=0,d=4,inv=0,rinv=1000} c{q=0,d=10,inv=0,rinv=250} d{q=0,d=3,inv=0,rinv=125} e{q=0,d=3,inv=0,rinv=125} f{q=0,d=2,inv=0,rinv=250}
LOG: [M5c] PROBE a{q=0,d=4,inv=0,rinv=250} b{q=0,d=4,inv=0,rinv=1000} c{q=0,d=10,inv=0,rinv=250} d{q=0,d=3,inv=0,rinv=125} e{q=0,d=3,inv=0,rinv=125} f{q=0,d=2,inv=0,rinv=250}
LOG: [M5c] PROBE a{q=0,d=4,inv=0,rinv=250} b{q=0,d=4,inv=0,rinv=1000} c{q=0,d=10,inv=0,rinv=250} d{q=0,d=3,inv=0,rinv=125} e{q=0,d=3,inv=0,rinv=125} f{q=0,d=2,inv=0,rinv=250}
LOG: [M5c] PROBE a{q=0,d=4,inv=0,rinv=250} b{q=0,d=4,inv=0,rinv=1000} c{q=0,d=10,inv=0,rinv=250} d{q=0,d=3,inv=0,rinv=125} e{q=0,d=3,inv=0,rinv=125} f{q=0,d=2,inv=0,rinv=250}
FAIL: [M5c] timed out: the priming deliveries land, leaving the runways empty
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
FAIL: [M5c] timed out: the dispatch pass runs by itself on a 60-tick schedule
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=9 fail=7

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:36:13 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
FAIL: [M5c] timed out: the priming deliveries land, leaving the runways empty
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair, switched back from fill: set_fill(E, true) then set_fill(E, false) leaves pad() reporting fill == false, and the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
FAIL: [M5c] timed out: the dispatch pass runs by itself on a 60-tick schedule
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=9 fail=7

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:29:04 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 18072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair: the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] on the very tick the request appears the runway is still empty: the pass runs on its own 60-tick schedule, not when a request is set (expected 0, got 0)
FAIL: [M5c] timed out: the dispatch pass runs by itself every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=198 fail=6 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:28:46 | RESULT: FAILED
`ftest.py mods/WePlayLongHaulLogistics --test factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair: the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] on the very tick the request appears the runway is still empty: the pass runs on its own 60-tick schedule, not when a request is set (expected 0, got 0)
FAIL: [M5c] timed out: the dispatch pass runs by itself every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=10 fail=6

RESULT: FAILED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 20:27:59 | RESULT: M5c FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 18072

--- results (scoring up to M5c) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair: the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] on the very tick the request appears the runway is still empty: the pass runs on its own 60-tick schedule, not when a request is set (expected 0, got 0)
FAIL: [M5c] timed out: the dispatch pass runs by itself every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=198 fail=6 pending=0

RESULT: M5c FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:27:45 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair: the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] on the very tick the request appears the runway is still empty: the pass runs on its own 60-tick schedule, not when a request is set (expected 0, got 0)
FAIL: [M5c] timed out: the dispatch pass runs by itself every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=10 fail=6

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:26:39 | RESULT: FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --only M5c`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M5c)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 2612

--- results ---
LOG: ---- M5c ----
PASS: [M5c] every scenario pad is registered: remote pad() answers for all of them
PASS: [M5c] every scenario item carries at least 40 per drone (SPEC M5c plan)
LOG: [M5c] payload 250000 g; one drone: coal=125, plastic-bar=500, sulfur=250, stone=125, wood=125, solid-fuel=250
PASS: [M5c] each supplier queued one priming job and became a hub (or an automatic pass had already sent it): 6 suppliers with a job or more, got 6
PASS: [M5c] after priming every supplier holds exactly the plan's docked drones and stock (suppliers are hubs, so the M6 rebalancer in the reference build leaves them alone)
PASS: [M5c] a new pad's load mode is spread: pad() reports fill == false (expected false, got false)
FAIL: [M5c] spread ships the 250 shortfall with ALL 4 docked drones: A has 4 queued jobs, 0 drones and 0 coal left, and R1 counts 4 inbound drones (the loads are split, not one full drone at a time)
FAIL: [M5c] set_fill(unit, true) ran without error and pad() reports fill == true (expected true, got false)
PASS: [M5c] fill sends whole drones: 1000 of plastic-bar (2 x 500) left B on exactly 2 queued jobs with its other 2 drones still docked and 0 stock, and R2 counts 2 inbound drones
FAIL: [M5c] a 75 shortfall at a 10-drone spread supplier ships on exactly 3 drones, not one per small slice: C has 3 queued jobs and 7 drones docked (each load = the 10% floor, 25 = floor(250/10))
FAIL: [M5c] and the cargo is only what was asked: C holds 175 sulfur of its 250, and R3 counts 3 inbound drones (3 x 25)
PASS: [M5c] the fill pair: a 62 shortfall (< one 125-item drone load) goes on exactly 1 drone: D has 1 queued job, 2 drones docked, R4d 1 inbound drone
FAIL: [M5c] the spread pair: the same-size 62 shortfall splits over all 3 docked drones at 21 each: E has 3 queued jobs, none docked, R4e 3 inbound drones
PASS: [M5c] both suppliers shipped only the shortfall: D holds 63 stone and E holds 63 wood (P - floor(P/2) each)
PASS: [M5c] on the very tick the request appears the runway is still empty: the pass runs on its own 60-tick schedule, not when a request is set (expected 0, got 0)
FAIL: [M5c] timed out: the dispatch pass runs by itself every 60 ticks
PASS: [M5c] the whole step sequence finished (stopped at '-')
pass=10 fail=6

RESULT: FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:12:52 | RESULT: M5b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:10:42 | RESULT: M5b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:06:36 | RESULT: M5b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 20:01:14 | RESULT: M5b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 19:58:29 | RESULT: M5b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-02 19:58:17 | RESULT: M5b PASSED
`ftest.py mods/WePlayLongHaulLogistics --test factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 19:57:03 | RESULT: M5b PASSED
`ftest.py mods/WePlayLongHaulLogistics --test factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/keith/ai-projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/keith/ai-projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
PASS: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 200)
PASS: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
PASS: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {1,1,2}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
PASS: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
PASS: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 2 inbound drones (want 2) while p15 stays at 1 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
PASS: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
PASS: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
PASS: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
PASS: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
PASS: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=188 fail=0 pending=0

RESULT: M5b PASSED   (full log: /home/keith/ai-projects/factorio/factorio-current.log)
```

## 2026-12-02 19:47:36 | RESULT: M5b FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M5b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 16060

--- results (scoring up to M5b) ---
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
PASS: [M5a] send() accepts S5's 60-plastic delivery (expected true, got true)
PASS: [M5a] before the pass, S5's own drone is in the air to r5 (one inbound, nothing landed yet)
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
PASS: [M5a] r15 asks for 30 + 2 x 20 = 70 stone bricks across two active sections (an inactive third section asks for 500 and doesn't count) and already holds 10: exactly 60 ship (200 -> 140) (expected 140, got 140)
LOG: [M5a] iron-ore weighs 2000 g -> one drone carries 125
PASS: [M5a] r16 asks for exactly two drone loads (250 iron ore) and the only supplier has two docked drones: one pass queues two jobs of 125, leaves 5 behind, and r16 counts two inbound drones
PASS: [M5a] the whole step sequence finished (stopped at '-')
LOG: ---- M5b ----
PASS: [M5b] every scenario pad is registered: remote pad() answers for all of them
LOG: [M5b] payload 250000 g; one drone: copper-plate=250, coal=125, stone=125, plastic-bar=500, sulfur=250, iron-gear-wheel=250, solid-fuel=250, steel-plate=100
PASS: [M5b] a pad's priority defaults to 50 (SPEC: default pad priority 50) (expected 50, got 50)
FAIL: [M5b] set_priority(unit, 200) makes pad() report priority 200 (expected 200, got 50)
FAIL: [M5b] all of the high pad's shortfall first, none of the low pad's: both scarce drones (stock 750 -> 250) are queued for the priority-200 pad's whole 2 x 250 request, while the priority-40 pad has no inbound drone and none of the 250 it requested
FAIL: [M5b] within one priority pads take turns one drone per round, and the rounds keep going: sorted inbound drones of the three 120-pads are exactly {1,1,2} (got {0,1,3}) - no pad took a second drone while another had none, and no drone stayed idle while a pad still had a shortfall
PASS: [M5b] the turns stop only when no pad can get another drone: both coal suppliers sent all of it - 0 docked drones, 2 queued jobs and 0 coal each
FAIL: [M5b] two equal-priority pads each get one of the supplier's two drones
PASS: [M5b] pass A hands its single affordable load to exactly one of the two equal-priority pads and none to the other (inbound drones 1/0)
FAIL: [M5b] with both pads level to 1 inbound drone and a 2 x 125 shortfall, pass B's restocked drone (and stone load) goes to the pad pass A skipped: p25 has 1 inbound drones (want 2) while p15 stays at 2 (want 1); the supplier spent its second drone and both stone loads - the starting pad rotates from pass to pass, so no pad can monopolise the turns
FAIL: [M5b] a pad's requests each get one load from the nearer supplier in round one, then either request gets the farther supplier's only load in round two
PASS: [M5b] pass A ships exactly one full load from the nearer supplier X (its one docked drone, one load of each item in stock): solid-fuel went out, X holds none of it, all of the other item, and r6b counts one inbound drone
FAIL: [M5b] with both requests level at a 3-load shortfall, pass B's only drone (on the farther supplier Y) carries the OTHER item: iron-gear-wheel went 250 -> 0 while the pass-A item solid-fuel stayed whole at 250, and r6b counts exactly two inbound drones - the request that goes first rotates from pass to pass
FAIL: [M5b] set_priority accepts both endpoints and pad() reports 255 and 0
FAIL: [M5b] priority 255 takes the only drone ahead of priorities 50 and 0
FAIL: [M5b] priority 50 gets the next drone ahead of priority 0
PASS: [M5b] priority 0 gets the last drone once higher-priority requests are covered
PASS: [M5b] the whole step sequence finished (stopped at '-')
pass=178 fail=10 pending=0

RESULT: M5b FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```
