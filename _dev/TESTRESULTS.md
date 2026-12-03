# TESTRESULTS.md
Written by ftest.py after every run, newest first. Don't edit by hand.

## 2026-12-03 01:17:01 | RESULT: M9b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M9b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c, M6, M7a, M7b, M8, M9a, M9b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 52344

--- results (scoring up to M9b) ---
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
LOG: ---- M6 ----
PASS: [M6] remote pad() answers for every pad on both surfaces
PASS: [M6] tier 1 gives a 30-drone capacity, and priming worked on both surfaces: H5 (31 drones, 30 docked) and H5x each queued exactly one unpowered delivery and lost one docked drone to it, so from this tick both count as hubs for 5 minutes
PASS: [M6] rebalance() sends nothing: O5 still has all 6 docked drones and 0 jobs queued, because the only hub on this surface (H5) sits at its full 30 - capacity minus docked minus inbound is 0 - and the hub-with-room H5x lives on a different surface
PASS: [M6] O1 keeps 2 docked drones and sends the other 5, empty, to H1a - 10 tiles away, the nearest hub: H1a received 5 (runway-queued or landed, both counted), while H1b, also a hub with room 8 tiles farther out, received 0
PASS: [M6] the 5 empty rebalance drones launched unpowered and docked at H1a
PASS: [M6] O2 keeps 2 drones, sends its first 10 spares as 5 to H2a and 5 to H2b, then sends all 8 refill drones to H2b because H2a's inbound drones reserve its 5 slots
PASS: [M6] O3's 4 spares flew past N3 - 8 tiles away, the nearest pad of all - because N3 never supplied a delivery and is not a hub, and landed at H3 (16 tiles): H3 received 4, N3 shows 0 docked and 0 inbound drones
PASS: [M6] a rebalance pass never touches hubs: H4 keeps its 9 docked drones with only its one unpowered priming delivery queued (it received nothing itself), and hub H4b received 0 - spares move from non-hubs to hubs, never out of or between hubs
PASS: [M6] with rebalance() never called: O7 fell from 5 to 2 docked drones 90 ticks after H7 became a hub, so the rebalance pass runs by itself (every 300 ticks, polled every 5)
PASS: [M6] the pass is a 300-tick schedule, not a fast loop: the 3 drones refilled into O7's chest at T1 were docked to 5 by T1+60 (observed T1+30), and every poll from then through T1+290 still saw 5 docked
PASS: [M6] the next scheduled pass sent O7's spares home again by T1+320: back to 2 docked at T1+300, with rebalance() never called by this scenario
PASS: [M6] at T + 17000 - before the 5-minute window closes (18000 ticks after its last supply at T) - rebalance() still treats H6 as a hub: 9 docked drones kept, only its one priming delivery queued
PASS: [M6] 60 ticks past the 5-minute mark H6 is no longer a hub: rebalance() cut it to exactly 2 docked drones and H6b - primed at T + 1000, still inside its own window - received all 7, so hub status really ends 18000 ticks after the last supply
PASS: [M6] the whole step sequence finished (stopped at '-')
LOG: ---- M7a ----
PASS: [M7a] opening docks all 13 chest drones in the same tick
PASS: [M7a] opening a pad builds the relative frame anchored to the right of the buffer chest GUI
PASS: [M7a] the panel has five labels and four styled, tagged sprite-buttons in a flow, with only slots 1–2 visible
PASS: [M7a] opening docks the drones waiting in the chest first: drone_label caption is {"wp-long-haul.drones-count", 13, 20} (got {wp-long-haul.drones-count, 13, 20})
PASS: [M7a] 13 docked drones fill the slots in order, 10 per slot: slot 1 shows 10 with the item/wp-long-haul-drone sprite, slot 2 shows 3 (got 10 and 3)
PASS: [M7a] the one job queued on the runway and no inbound drones read as traffic_label {"wp-long-haul.traffic", 1, 0} (got {wp-long-haul.traffic, 1, 0})
PASS: [M7a] the send took one docked drone off P1: drone_label shows 12 of 20 (got {wp-long-haul.drones-count, 12, 20})
PASS: [M7a] a buffer charged to 0.5 MJ cannot support a loaded launch, so power_label is {"wp-long-haul.power-low"} (got {wp-long-haul.power-low})
PASS: [M7a] a pad that has never supplied is an outpost holding the reserve of 2: role_label is {"wp-long-haul.role-outpost", 2} (got {wp-long-haul.role-outpost, 2})
PASS: [M7a] within 70 ticks the open panel shows 17 of 20 drones and 7 in slot 2
PASS: [M7a] charging to 2 MJ shows power-ok within 70 ticks and clears traffic to 0 queued and 0 inbound within 100 ticks
PASS: [M7a] within 70 ticks tier 1 shows slots 1–3, with no sprite or number in slot 3, and hides slot 4
PASS: [M7a] within 70 ticks the open panel shows 17 of 30 drones
PASS: [M7a] closing destroys the previously live frame and removes it from the relative GUI
PASS: [M7a] P6 displays 0 queued and 1 inbound while P5's delivery is in flight
PASS: [M7a] P3 just queued a supply delivery to Q3, so role_label is {"wp-long-haul.role-hub"} (got {wp-long-haul.role-hub})
PASS: [M7a] P3 is outside every robot network, so network_label is {"wp-long-haul.network-out"} with tooltip network-out-tooltip (got {wp-long-haul.network-out}, tooltip wp-long-haul.network-out-tooltip)
PASS: [M7a] P4 sits inside the roboport at (-34, -40), so its panel's network_label is {"wp-long-haul.network-in"} with tooltip network-in-tooltip (got {wp-long-haul.network-in}, tooltip wp-long-haul.network-in-tooltip)
PASS: [M7a] opening an entity that is not a pad builds nothing: the chest's own GUI is open (player.opened is the chest) and no wp_long_haul_panel frame exists
PASS: [M7a] the whole step sequence finished (stopped at '-')
LOG: ---- M7b ----
PASS: [M7b] a new pad's panel shows the default priority: wp_priority.text is "50" (got "50")
PASS: [M7b] a new pad spreads, so the fill switch shows left (spread) (got switch state left)
PASS: [M7b] a new pad reads its statistics: wp_read_stats.state is true (got true)
PASS: [M7b] wp_stats has two columns and four alternating label and signal picker pairs (got 2 columns, child types [label, choose-elem-button, label, choose-elem-button, label, choose-elem-button, label, choose-elem-button])
PASS: [M7b] wp_stats holds exactly 4 enabled signal pickers tagged available, at_pad, inbound, network in that order, showing the four default virtual wp-long-haul drone signals (got 4 buttons (4 enabled): tags [available, at_pad, inbound, network] values [virtual/wp-long-haul-drones-available, virtual/wp-long-haul-drones-total, virtual/wp-long-haul-drones-inbound, virtual/wp-long-haul-network-drones])
PASS: [M7b] the panel shows the pad's current priority set with remote set_priority(200): wp_priority.text is "200" (got "200")
PASS: [M7b] remote set_fill(true) puts the fill switch on the right (fill) (got right)
PASS: [M7b] closing the panel removes wp_long_haul_panel before the pad is changed
PASS: [M7b] reopening the panel shows the change made while it was closed: wp_priority.text is "7" (got "7")
PASS: [M7b] reopening shows the fill switch back on the left after set_fill(false) while closed (got left)
PASS: [M7b] the priority field only accepts whole positive numbers: it is a textfield with numeric true, allow_decimal false, allow_negative false (got textfield numeric=true decimal=false negative=false)
LOG: ---- M8 ----
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 80}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M8] A's default output is exactly available 5, at-pad 5 and network 5, with E's two drones on another surface (got {wp-long-haul-drones-available=5, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] send queues the 50-iron delivery from A to B (expected true, got true)
PASS: [M8] the job takes the drone off A's dock count but it still counts at the pad: A available 4, drones-total 5 (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] the drone on the job is inbound at B: B drones-inbound 1, available 0 (got {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] network-drones counts every drone on the surface at every pad: 5 at A and B (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5} / {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] C outputs available 3 before set_stats switches it off (available 3, set_stats returned true)
PASS: [M8] with read_stats off, C has no nonzero filter in any section
PASS: [M8] remapping C with read_stats nil leaves every section silent
PASS: [M8] set_stats accepts A's replacement signal choices (expected true, got true)
PASS: [M8] A outputs only signal-A = available 4 + network 5, omitting its unmapped at-pad count of 5 (got {signal-A=9})
PASS: [M8] placed wooden-chest at {x = 60, y = 80}
PASS: [M8] set_stats returns false for a wooden chest (expected false, got false)
PASS: [M8] while the drone is airborne, B reports inbound 1 and network 5 and A still outputs only signal-A = 9 (flights 1, A {signal-A=9}, B {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] D with 2 docked drones outputs drones-available 2 before anything else touches its combinator (got {wp-long-haul-drones-available=2, wp-long-haul-drones-total=2, wp-long-haul-network-drones=7}) (expected 2, got 2)
PASS: [M8] the pad only writes when its values change: an outside signal-Z = 99 survives a 30-tick pass while D's statistics are unchanged (got {signal-Z=99}) (expected 99, got 99)
PASS: [M8] after D docks a 3rd drone the changed statistics replace the whole section: signal-Z gone, drones-available 3 (got {wp-long-haul-drones-available=3, wp-long-haul-drones-total=3, wp-long-haul-network-drones=8})
PASS: [M8] the whole step sequence finished (stopped at '-')
LOG: ---- M9a ----
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M9a] the revived tagged ghost leaves an east-facing pad standing on its spot (expected 1, got 1)
PASS: [M9a] the wp_fill tag gives the new pad fill mode (expected true, got true)
PASS: [M9a] the wp_priority tag gives the new pad priority 200 (expected 200, got 200)
PASS: [M9a] pad() reports the east direction of its ghost (expected 4, got 4)
PASS: [M9a] wp_request_filters puts iron-plate with min 100 in slot 1 of the first logistic section (got iron-plate min 100)
PASS: [M9a] the section keeps its tagged multiplier 2 and stays active (multiplier 2, active true)
PASS: [M9a] the pad has exactly two request sections, with copper-plate min 50 in slot 1 of the inactive second section
PASS: [M9a] a pad built from an untagged ghost gets the default spread mode (expected false, got false)
PASS: [M9a] a pad built from an untagged ghost gets the default priority 50 (expected 50, got 50)
PASS: [M9a] copy-paste carries fill mode from S to D (expected true, got true)
PASS: [M9a] copy-paste carries priority 7 from S to D (expected 7, got 7)
PASS: [M9a] A's wp_read_stats=false tag took effect: its combinator outputs nothing (got {})
PASS: [M9a] B builds its signals from the tags: only signal-A = 2 docked drones, none of the default signals (got {signal-A=2})
PASS: [M9a] the pasted read_stats = true and at_pad signal choice drive D: only signal-B = 1 (got {signal-B=1})
PASS: [M9a] the whole step sequence finished (stopped at '-')
LOG: ---- M9b ----
PASS: [M9b] placed wp-long-haul-pad-north at {x = -60, y = 0}
PASS: [M9b] placed wp-long-haul-pad-north at {x = 60, y = 0}
PASS: [M9b] the map-dot setting starts at its default false (expected false, got false)
PASS: [M9b] the loaded drone carries an alt-mode iron-plate sprite (flights=1)
PASS: [M9b] the cargo sprite has an additional alt-mode render object (flights=1), added alt-mode objects=2
PASS: [M9b] the original cargo sprite moves at least two tiles in flight (flights=1)
PASS: [M9b] the airborne drone adds exactly one chart sprite (flights=1) (expected 1, got 1)
PASS: [M9b] the new map dot is hidden at the default setting (flights=1), new visible dots=0
PASS: [M9b] the in-flight iron-plate sprite is gone after delivery (landed=true, sprites left=0)
PASS: [M9b] the alt-mode render count returns to its baseline after delivery (expected 0, got 0)
PASS: [M9b] the whole step sequence finished (stopped at '-')
pass=304 fail=0 pending=0

RESULT: M9b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-03 01:16:41 | RESULT: M9b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M9b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c, M6, M7a, M7b, M8, M9a, M9b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 52344

--- results (scoring up to M9b) ---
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
LOG: ---- M6 ----
PASS: [M6] remote pad() answers for every pad on both surfaces
PASS: [M6] tier 1 gives a 30-drone capacity, and priming worked on both surfaces: H5 (31 drones, 30 docked) and H5x each queued exactly one unpowered delivery and lost one docked drone to it, so from this tick both count as hubs for 5 minutes
PASS: [M6] rebalance() sends nothing: O5 still has all 6 docked drones and 0 jobs queued, because the only hub on this surface (H5) sits at its full 30 - capacity minus docked minus inbound is 0 - and the hub-with-room H5x lives on a different surface
PASS: [M6] O1 keeps 2 docked drones and sends the other 5, empty, to H1a - 10 tiles away, the nearest hub: H1a received 5 (runway-queued or landed, both counted), while H1b, also a hub with room 8 tiles farther out, received 0
PASS: [M6] the 5 empty rebalance drones launched unpowered and docked at H1a
PASS: [M6] O2 keeps 2 drones, sends its first 10 spares as 5 to H2a and 5 to H2b, then sends all 8 refill drones to H2b because H2a's inbound drones reserve its 5 slots
PASS: [M6] O3's 4 spares flew past N3 - 8 tiles away, the nearest pad of all - because N3 never supplied a delivery and is not a hub, and landed at H3 (16 tiles): H3 received 4, N3 shows 0 docked and 0 inbound drones
PASS: [M6] a rebalance pass never touches hubs: H4 keeps its 9 docked drones with only its one unpowered priming delivery queued (it received nothing itself), and hub H4b received 0 - spares move from non-hubs to hubs, never out of or between hubs
PASS: [M6] with rebalance() never called: O7 fell from 5 to 2 docked drones 90 ticks after H7 became a hub, so the rebalance pass runs by itself (every 300 ticks, polled every 5)
PASS: [M6] the pass is a 300-tick schedule, not a fast loop: the 3 drones refilled into O7's chest at T1 were docked to 5 by T1+60 (observed T1+30), and every poll from then through T1+290 still saw 5 docked
PASS: [M6] the next scheduled pass sent O7's spares home again by T1+320: back to 2 docked at T1+300, with rebalance() never called by this scenario
PASS: [M6] at T + 17000 - before the 5-minute window closes (18000 ticks after its last supply at T) - rebalance() still treats H6 as a hub: 9 docked drones kept, only its one priming delivery queued
PASS: [M6] 60 ticks past the 5-minute mark H6 is no longer a hub: rebalance() cut it to exactly 2 docked drones and H6b - primed at T + 1000, still inside its own window - received all 7, so hub status really ends 18000 ticks after the last supply
PASS: [M6] the whole step sequence finished (stopped at '-')
LOG: ---- M7a ----
PASS: [M7a] opening docks all 13 chest drones in the same tick
PASS: [M7a] opening a pad builds the relative frame anchored to the right of the buffer chest GUI
PASS: [M7a] the panel has five labels and four styled, tagged sprite-buttons in a flow, with only slots 1–2 visible
PASS: [M7a] opening docks the drones waiting in the chest first: drone_label caption is {"wp-long-haul.drones-count", 13, 20} (got {wp-long-haul.drones-count, 13, 20})
PASS: [M7a] 13 docked drones fill the slots in order, 10 per slot: slot 1 shows 10 with the item/wp-long-haul-drone sprite, slot 2 shows 3 (got 10 and 3)
PASS: [M7a] the one job queued on the runway and no inbound drones read as traffic_label {"wp-long-haul.traffic", 1, 0} (got {wp-long-haul.traffic, 1, 0})
PASS: [M7a] the send took one docked drone off P1: drone_label shows 12 of 20 (got {wp-long-haul.drones-count, 12, 20})
PASS: [M7a] a buffer charged to 0.5 MJ cannot support a loaded launch, so power_label is {"wp-long-haul.power-low"} (got {wp-long-haul.power-low})
PASS: [M7a] a pad that has never supplied is an outpost holding the reserve of 2: role_label is {"wp-long-haul.role-outpost", 2} (got {wp-long-haul.role-outpost, 2})
PASS: [M7a] within 70 ticks the open panel shows 17 of 20 drones and 7 in slot 2
PASS: [M7a] charging to 2 MJ shows power-ok within 70 ticks and clears traffic to 0 queued and 0 inbound within 100 ticks
PASS: [M7a] within 70 ticks tier 1 shows slots 1–3, with no sprite or number in slot 3, and hides slot 4
PASS: [M7a] within 70 ticks the open panel shows 17 of 30 drones
PASS: [M7a] closing destroys the previously live frame and removes it from the relative GUI
PASS: [M7a] P6 displays 0 queued and 1 inbound while P5's delivery is in flight
PASS: [M7a] P3 just queued a supply delivery to Q3, so role_label is {"wp-long-haul.role-hub"} (got {wp-long-haul.role-hub})
PASS: [M7a] P3 is outside every robot network, so network_label is {"wp-long-haul.network-out"} with tooltip network-out-tooltip (got {wp-long-haul.network-out}, tooltip wp-long-haul.network-out-tooltip)
PASS: [M7a] P4 sits inside the roboport at (-34, -40), so its panel's network_label is {"wp-long-haul.network-in"} with tooltip network-in-tooltip (got {wp-long-haul.network-in}, tooltip wp-long-haul.network-in-tooltip)
PASS: [M7a] opening an entity that is not a pad builds nothing: the chest's own GUI is open (player.opened is the chest) and no wp_long_haul_panel frame exists
PASS: [M7a] the whole step sequence finished (stopped at '-')
LOG: ---- M7b ----
PASS: [M7b] a new pad's panel shows the default priority: wp_priority.text is "50" (got "50")
PASS: [M7b] a new pad spreads, so the fill switch shows left (spread) (got switch state left)
PASS: [M7b] a new pad reads its statistics: wp_read_stats.state is true (got true)
PASS: [M7b] wp_stats has two columns and four alternating label and signal picker pairs (got 2 columns, child types [label, choose-elem-button, label, choose-elem-button, label, choose-elem-button, label, choose-elem-button])
PASS: [M7b] wp_stats holds exactly 4 enabled signal pickers tagged available, at_pad, inbound, network in that order, showing the four default virtual wp-long-haul drone signals (got 4 buttons (4 enabled): tags [available, at_pad, inbound, network] values [virtual/wp-long-haul-drones-available, virtual/wp-long-haul-drones-total, virtual/wp-long-haul-drones-inbound, virtual/wp-long-haul-network-drones])
PASS: [M7b] the panel shows the pad's current priority set with remote set_priority(200): wp_priority.text is "200" (got "200")
PASS: [M7b] remote set_fill(true) puts the fill switch on the right (fill) (got right)
PASS: [M7b] closing the panel removes wp_long_haul_panel before the pad is changed
PASS: [M7b] reopening the panel shows the change made while it was closed: wp_priority.text is "7" (got "7")
PASS: [M7b] reopening shows the fill switch back on the left after set_fill(false) while closed (got left)
PASS: [M7b] the priority field only accepts whole positive numbers: it is a textfield with numeric true, allow_decimal false, allow_negative false (got textfield numeric=true decimal=false negative=false)
LOG: ---- M8 ----
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 80}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M8] A's default output is exactly available 5, at-pad 5 and network 5, with E's two drones on another surface (got {wp-long-haul-drones-available=5, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] send queues the 50-iron delivery from A to B (expected true, got true)
PASS: [M8] the job takes the drone off A's dock count but it still counts at the pad: A available 4, drones-total 5 (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] the drone on the job is inbound at B: B drones-inbound 1, available 0 (got {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] network-drones counts every drone on the surface at every pad: 5 at A and B (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5} / {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] C outputs available 3 before set_stats switches it off (available 3, set_stats returned true)
PASS: [M8] with read_stats off, C has no nonzero filter in any section
PASS: [M8] remapping C with read_stats nil leaves every section silent
PASS: [M8] set_stats accepts A's replacement signal choices (expected true, got true)
PASS: [M8] A outputs only signal-A = available 4 + network 5, omitting its unmapped at-pad count of 5 (got {signal-A=9})
PASS: [M8] placed wooden-chest at {x = 60, y = 80}
PASS: [M8] set_stats returns false for a wooden chest (expected false, got false)
PASS: [M8] while the drone is airborne, B reports inbound 1 and network 5 and A still outputs only signal-A = 9 (flights 1, A {signal-A=9}, B {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] D with 2 docked drones outputs drones-available 2 before anything else touches its combinator (got {wp-long-haul-drones-available=2, wp-long-haul-drones-total=2, wp-long-haul-network-drones=7}) (expected 2, got 2)
PASS: [M8] the pad only writes when its values change: an outside signal-Z = 99 survives a 30-tick pass while D's statistics are unchanged (got {signal-Z=99}) (expected 99, got 99)
PASS: [M8] after D docks a 3rd drone the changed statistics replace the whole section: signal-Z gone, drones-available 3 (got {wp-long-haul-drones-available=3, wp-long-haul-drones-total=3, wp-long-haul-network-drones=8})
PASS: [M8] the whole step sequence finished (stopped at '-')
LOG: ---- M9a ----
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M9a] the revived tagged ghost leaves an east-facing pad standing on its spot (expected 1, got 1)
PASS: [M9a] the wp_fill tag gives the new pad fill mode (expected true, got true)
PASS: [M9a] the wp_priority tag gives the new pad priority 200 (expected 200, got 200)
PASS: [M9a] pad() reports the east direction of its ghost (expected 4, got 4)
PASS: [M9a] wp_request_filters puts iron-plate with min 100 in slot 1 of the first logistic section (got iron-plate min 100)
PASS: [M9a] the section keeps its tagged multiplier 2 and stays active (multiplier 2, active true)
PASS: [M9a] the pad has exactly two request sections, with copper-plate min 50 in slot 1 of the inactive second section
PASS: [M9a] a pad built from an untagged ghost gets the default spread mode (expected false, got false)
PASS: [M9a] a pad built from an untagged ghost gets the default priority 50 (expected 50, got 50)
PASS: [M9a] copy-paste carries fill mode from S to D (expected true, got true)
PASS: [M9a] copy-paste carries priority 7 from S to D (expected 7, got 7)
PASS: [M9a] A's wp_read_stats=false tag took effect: its combinator outputs nothing (got {})
PASS: [M9a] B builds its signals from the tags: only signal-A = 2 docked drones, none of the default signals (got {signal-A=2})
PASS: [M9a] the pasted read_stats = true and at_pad signal choice drive D: only signal-B = 1 (got {signal-B=1})
PASS: [M9a] the whole step sequence finished (stopped at '-')
LOG: ---- M9b ----
PASS: [M9b] placed wp-long-haul-pad-north at {x = -60, y = 0}
PASS: [M9b] placed wp-long-haul-pad-north at {x = 60, y = 0}
PASS: [M9b] the map-dot setting starts at its default false (expected false, got false)
PASS: [M9b] the loaded drone carries an alt-mode iron-plate sprite (flights=1)
PASS: [M9b] the cargo sprite has an additional alt-mode render object (flights=1), added alt-mode objects=2
PASS: [M9b] the original cargo sprite moves at least two tiles in flight (flights=1)
PASS: [M9b] the airborne drone adds exactly one chart sprite (flights=1) (expected 1, got 1)
PASS: [M9b] the new map dot is hidden at the default setting (flights=1), new visible dots=0
PASS: [M9b] the in-flight iron-plate sprite is gone after delivery (landed=true, sprites left=0)
PASS: [M9b] the alt-mode render count returns to its baseline after delivery (expected 0, got 0)
PASS: [M9b] the whole step sequence finished (stopped at '-')
pass=304 fail=0 pending=0

RESULT: M9b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-03 01:15:15 | RESULT: M9b PASSED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M9b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c, M6, M7a, M7b, M8, M9a, M9b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 52344

--- results (scoring up to M9b) ---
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
LOG: ---- M6 ----
PASS: [M6] remote pad() answers for every pad on both surfaces
PASS: [M6] tier 1 gives a 30-drone capacity, and priming worked on both surfaces: H5 (31 drones, 30 docked) and H5x each queued exactly one unpowered delivery and lost one docked drone to it, so from this tick both count as hubs for 5 minutes
PASS: [M6] rebalance() sends nothing: O5 still has all 6 docked drones and 0 jobs queued, because the only hub on this surface (H5) sits at its full 30 - capacity minus docked minus inbound is 0 - and the hub-with-room H5x lives on a different surface
PASS: [M6] O1 keeps 2 docked drones and sends the other 5, empty, to H1a - 10 tiles away, the nearest hub: H1a received 5 (runway-queued or landed, both counted), while H1b, also a hub with room 8 tiles farther out, received 0
PASS: [M6] the 5 empty rebalance drones launched unpowered and docked at H1a
PASS: [M6] O2 keeps 2 drones, sends its first 10 spares as 5 to H2a and 5 to H2b, then sends all 8 refill drones to H2b because H2a's inbound drones reserve its 5 slots
PASS: [M6] O3's 4 spares flew past N3 - 8 tiles away, the nearest pad of all - because N3 never supplied a delivery and is not a hub, and landed at H3 (16 tiles): H3 received 4, N3 shows 0 docked and 0 inbound drones
PASS: [M6] a rebalance pass never touches hubs: H4 keeps its 9 docked drones with only its one unpowered priming delivery queued (it received nothing itself), and hub H4b received 0 - spares move from non-hubs to hubs, never out of or between hubs
PASS: [M6] with rebalance() never called: O7 fell from 5 to 2 docked drones 90 ticks after H7 became a hub, so the rebalance pass runs by itself (every 300 ticks, polled every 5)
PASS: [M6] the pass is a 300-tick schedule, not a fast loop: the 3 drones refilled into O7's chest at T1 were docked to 5 by T1+60 (observed T1+30), and every poll from then through T1+290 still saw 5 docked
PASS: [M6] the next scheduled pass sent O7's spares home again by T1+320: back to 2 docked at T1+300, with rebalance() never called by this scenario
PASS: [M6] at T + 17000 - before the 5-minute window closes (18000 ticks after its last supply at T) - rebalance() still treats H6 as a hub: 9 docked drones kept, only its one priming delivery queued
PASS: [M6] 60 ticks past the 5-minute mark H6 is no longer a hub: rebalance() cut it to exactly 2 docked drones and H6b - primed at T + 1000, still inside its own window - received all 7, so hub status really ends 18000 ticks after the last supply
PASS: [M6] the whole step sequence finished (stopped at '-')
LOG: ---- M7a ----
PASS: [M7a] opening docks all 13 chest drones in the same tick
PASS: [M7a] opening a pad builds the relative frame anchored to the right of the buffer chest GUI
PASS: [M7a] the panel has five labels and four styled, tagged sprite-buttons in a flow, with only slots 1–2 visible
PASS: [M7a] opening docks the drones waiting in the chest first: drone_label caption is {"wp-long-haul.drones-count", 13, 20} (got {wp-long-haul.drones-count, 13, 20})
PASS: [M7a] 13 docked drones fill the slots in order, 10 per slot: slot 1 shows 10 with the item/wp-long-haul-drone sprite, slot 2 shows 3 (got 10 and 3)
PASS: [M7a] the one job queued on the runway and no inbound drones read as traffic_label {"wp-long-haul.traffic", 1, 0} (got {wp-long-haul.traffic, 1, 0})
PASS: [M7a] the send took one docked drone off P1: drone_label shows 12 of 20 (got {wp-long-haul.drones-count, 12, 20})
PASS: [M7a] a buffer charged to 0.5 MJ cannot support a loaded launch, so power_label is {"wp-long-haul.power-low"} (got {wp-long-haul.power-low})
PASS: [M7a] a pad that has never supplied is an outpost holding the reserve of 2: role_label is {"wp-long-haul.role-outpost", 2} (got {wp-long-haul.role-outpost, 2})
PASS: [M7a] within 70 ticks the open panel shows 17 of 20 drones and 7 in slot 2
PASS: [M7a] charging to 2 MJ shows power-ok within 70 ticks and clears traffic to 0 queued and 0 inbound within 100 ticks
PASS: [M7a] within 70 ticks tier 1 shows slots 1–3, with no sprite or number in slot 3, and hides slot 4
PASS: [M7a] within 70 ticks the open panel shows 17 of 30 drones
PASS: [M7a] closing destroys the previously live frame and removes it from the relative GUI
PASS: [M7a] P6 displays 0 queued and 1 inbound while P5's delivery is in flight
PASS: [M7a] P3 just queued a supply delivery to Q3, so role_label is {"wp-long-haul.role-hub"} (got {wp-long-haul.role-hub})
PASS: [M7a] P3 is outside every robot network, so network_label is {"wp-long-haul.network-out"} with tooltip network-out-tooltip (got {wp-long-haul.network-out}, tooltip wp-long-haul.network-out-tooltip)
PASS: [M7a] P4 sits inside the roboport at (-34, -40), so its panel's network_label is {"wp-long-haul.network-in"} with tooltip network-in-tooltip (got {wp-long-haul.network-in}, tooltip wp-long-haul.network-in-tooltip)
PASS: [M7a] opening an entity that is not a pad builds nothing: the chest's own GUI is open (player.opened is the chest) and no wp_long_haul_panel frame exists
PASS: [M7a] the whole step sequence finished (stopped at '-')
LOG: ---- M7b ----
PASS: [M7b] a new pad's panel shows the default priority: wp_priority.text is "50" (got "50")
PASS: [M7b] a new pad spreads, so the fill switch shows left (spread) (got switch state left)
PASS: [M7b] a new pad reads its statistics: wp_read_stats.state is true (got true)
PASS: [M7b] wp_stats has two columns and four alternating label and signal picker pairs (got 2 columns, child types [label, choose-elem-button, label, choose-elem-button, label, choose-elem-button, label, choose-elem-button])
PASS: [M7b] wp_stats holds exactly 4 enabled signal pickers tagged available, at_pad, inbound, network in that order, showing the four default virtual wp-long-haul drone signals (got 4 buttons (4 enabled): tags [available, at_pad, inbound, network] values [virtual/wp-long-haul-drones-available, virtual/wp-long-haul-drones-total, virtual/wp-long-haul-drones-inbound, virtual/wp-long-haul-network-drones])
PASS: [M7b] the panel shows the pad's current priority set with remote set_priority(200): wp_priority.text is "200" (got "200")
PASS: [M7b] remote set_fill(true) puts the fill switch on the right (fill) (got right)
PASS: [M7b] closing the panel removes wp_long_haul_panel before the pad is changed
PASS: [M7b] reopening the panel shows the change made while it was closed: wp_priority.text is "7" (got "7")
PASS: [M7b] reopening shows the fill switch back on the left after set_fill(false) while closed (got left)
PASS: [M7b] the priority field only accepts whole positive numbers: it is a textfield with numeric true, allow_decimal false, allow_negative false (got textfield numeric=true decimal=false negative=false)
LOG: ---- M8 ----
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 80}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M8] A's default output is exactly available 5, at-pad 5 and network 5, with E's two drones on another surface (got {wp-long-haul-drones-available=5, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] send queues the 50-iron delivery from A to B (expected true, got true)
PASS: [M8] the job takes the drone off A's dock count but it still counts at the pad: A available 4, drones-total 5 (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] the drone on the job is inbound at B: B drones-inbound 1, available 0 (got {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] network-drones counts every drone on the surface at every pad: 5 at A and B (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5} / {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] C outputs available 3 before set_stats switches it off (available 3, set_stats returned true)
PASS: [M8] with read_stats off, C has no nonzero filter in any section
PASS: [M8] remapping C with read_stats nil leaves every section silent
PASS: [M8] set_stats accepts A's replacement signal choices (expected true, got true)
PASS: [M8] A outputs only signal-A = available 4 + network 5, omitting its unmapped at-pad count of 5 (got {signal-A=9})
PASS: [M8] placed wooden-chest at {x = 60, y = 80}
PASS: [M8] set_stats returns false for a wooden chest (expected false, got false)
PASS: [M8] while the drone is airborne, B reports inbound 1 and network 5 and A still outputs only signal-A = 9 (flights 1, A {signal-A=9}, B {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] D with 2 docked drones outputs drones-available 2 before anything else touches its combinator (got {wp-long-haul-drones-available=2, wp-long-haul-drones-total=2, wp-long-haul-network-drones=7}) (expected 2, got 2)
PASS: [M8] the pad only writes when its values change: an outside signal-Z = 99 survives a 30-tick pass while D's statistics are unchanged (got {signal-Z=99}) (expected 99, got 99)
PASS: [M8] after D docks a 3rd drone the changed statistics replace the whole section: signal-Z gone, drones-available 3 (got {wp-long-haul-drones-available=3, wp-long-haul-drones-total=3, wp-long-haul-network-drones=8})
PASS: [M8] the whole step sequence finished (stopped at '-')
LOG: ---- M9a ----
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M9a] the revived tagged ghost leaves an east-facing pad standing on its spot (expected 1, got 1)
PASS: [M9a] the wp_fill tag gives the new pad fill mode (expected true, got true)
PASS: [M9a] the wp_priority tag gives the new pad priority 200 (expected 200, got 200)
PASS: [M9a] pad() reports the east direction of its ghost (expected 4, got 4)
PASS: [M9a] wp_request_filters puts iron-plate with min 100 in slot 1 of the first logistic section (got iron-plate min 100)
PASS: [M9a] the section keeps its tagged multiplier 2 and stays active (multiplier 2, active true)
PASS: [M9a] the pad has exactly two request sections, with copper-plate min 50 in slot 1 of the inactive second section
PASS: [M9a] a pad built from an untagged ghost gets the default spread mode (expected false, got false)
PASS: [M9a] a pad built from an untagged ghost gets the default priority 50 (expected 50, got 50)
PASS: [M9a] copy-paste carries fill mode from S to D (expected true, got true)
PASS: [M9a] copy-paste carries priority 7 from S to D (expected 7, got 7)
PASS: [M9a] A's wp_read_stats=false tag took effect: its combinator outputs nothing (got {})
PASS: [M9a] B builds its signals from the tags: only signal-A = 2 docked drones, none of the default signals (got {signal-A=2})
PASS: [M9a] the pasted read_stats = true and at_pad signal choice drive D: only signal-B = 1 (got {signal-B=1})
PASS: [M9a] the whole step sequence finished (stopped at '-')
LOG: ---- M9b ----
PASS: [M9b] placed wp-long-haul-pad-north at {x = -60, y = 0}
PASS: [M9b] placed wp-long-haul-pad-north at {x = 60, y = 0}
PASS: [M9b] the map-dot setting starts at its default false (expected false, got false)
PASS: [M9b] the loaded drone carries an alt-mode iron-plate sprite (flights=1)
PASS: [M9b] the cargo sprite has an additional alt-mode render object (flights=1), added alt-mode objects=2
PASS: [M9b] the original cargo sprite moves at least two tiles in flight (flights=1)
PASS: [M9b] the airborne drone adds exactly one chart sprite (flights=1) (expected 1, got 1)
PASS: [M9b] the new map dot is hidden at the default setting (flights=1), new visible dots=0
PASS: [M9b] the in-flight iron-plate sprite is gone after delivery (landed=true, sprites left=0)
PASS: [M9b] the alt-mode render count returns to its baseline after delivery (expected 0, got 0)
PASS: [M9b] the whole step sequence finished (stopped at '-')
pass=304 fail=0 pending=0

RESULT: M9b PASSED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-03 01:07:33 | RESULT: M9b FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M9b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c, M6, M7a, M7b, M8, M9a, M9b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 52344

--- results (scoring up to M9b) ---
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
LOG: ---- M6 ----
PASS: [M6] remote pad() answers for every pad on both surfaces
PASS: [M6] tier 1 gives a 30-drone capacity, and priming worked on both surfaces: H5 (31 drones, 30 docked) and H5x each queued exactly one unpowered delivery and lost one docked drone to it, so from this tick both count as hubs for 5 minutes
PASS: [M6] rebalance() sends nothing: O5 still has all 6 docked drones and 0 jobs queued, because the only hub on this surface (H5) sits at its full 30 - capacity minus docked minus inbound is 0 - and the hub-with-room H5x lives on a different surface
PASS: [M6] O1 keeps 2 docked drones and sends the other 5, empty, to H1a - 10 tiles away, the nearest hub: H1a received 5 (runway-queued or landed, both counted), while H1b, also a hub with room 8 tiles farther out, received 0
PASS: [M6] the 5 empty rebalance drones launched unpowered and docked at H1a
PASS: [M6] O2 keeps 2 drones, sends its first 10 spares as 5 to H2a and 5 to H2b, then sends all 8 refill drones to H2b because H2a's inbound drones reserve its 5 slots
PASS: [M6] O3's 4 spares flew past N3 - 8 tiles away, the nearest pad of all - because N3 never supplied a delivery and is not a hub, and landed at H3 (16 tiles): H3 received 4, N3 shows 0 docked and 0 inbound drones
PASS: [M6] a rebalance pass never touches hubs: H4 keeps its 9 docked drones with only its one unpowered priming delivery queued (it received nothing itself), and hub H4b received 0 - spares move from non-hubs to hubs, never out of or between hubs
PASS: [M6] with rebalance() never called: O7 fell from 5 to 2 docked drones 90 ticks after H7 became a hub, so the rebalance pass runs by itself (every 300 ticks, polled every 5)
PASS: [M6] the pass is a 300-tick schedule, not a fast loop: the 3 drones refilled into O7's chest at T1 were docked to 5 by T1+60 (observed T1+30), and every poll from then through T1+290 still saw 5 docked
PASS: [M6] the next scheduled pass sent O7's spares home again by T1+320: back to 2 docked at T1+300, with rebalance() never called by this scenario
PASS: [M6] at T + 17000 - before the 5-minute window closes (18000 ticks after its last supply at T) - rebalance() still treats H6 as a hub: 9 docked drones kept, only its one priming delivery queued
PASS: [M6] 60 ticks past the 5-minute mark H6 is no longer a hub: rebalance() cut it to exactly 2 docked drones and H6b - primed at T + 1000, still inside its own window - received all 7, so hub status really ends 18000 ticks after the last supply
PASS: [M6] the whole step sequence finished (stopped at '-')
LOG: ---- M7a ----
PASS: [M7a] opening docks all 13 chest drones in the same tick
PASS: [M7a] opening a pad builds the relative frame anchored to the right of the buffer chest GUI
PASS: [M7a] the panel has five labels and four styled, tagged sprite-buttons in a flow, with only slots 1–2 visible
PASS: [M7a] opening docks the drones waiting in the chest first: drone_label caption is {"wp-long-haul.drones-count", 13, 20} (got {wp-long-haul.drones-count, 13, 20})
PASS: [M7a] 13 docked drones fill the slots in order, 10 per slot: slot 1 shows 10 with the item/wp-long-haul-drone sprite, slot 2 shows 3 (got 10 and 3)
PASS: [M7a] the one job queued on the runway and no inbound drones read as traffic_label {"wp-long-haul.traffic", 1, 0} (got {wp-long-haul.traffic, 1, 0})
PASS: [M7a] the send took one docked drone off P1: drone_label shows 12 of 20 (got {wp-long-haul.drones-count, 12, 20})
PASS: [M7a] a buffer charged to 0.5 MJ cannot support a loaded launch, so power_label is {"wp-long-haul.power-low"} (got {wp-long-haul.power-low})
PASS: [M7a] a pad that has never supplied is an outpost holding the reserve of 2: role_label is {"wp-long-haul.role-outpost", 2} (got {wp-long-haul.role-outpost, 2})
PASS: [M7a] within 70 ticks the open panel shows 17 of 20 drones and 7 in slot 2
PASS: [M7a] charging to 2 MJ shows power-ok within 70 ticks and clears traffic to 0 queued and 0 inbound within 100 ticks
PASS: [M7a] within 70 ticks tier 1 shows slots 1–3, with no sprite or number in slot 3, and hides slot 4
PASS: [M7a] within 70 ticks the open panel shows 17 of 30 drones
PASS: [M7a] closing destroys the previously live frame and removes it from the relative GUI
PASS: [M7a] P6 displays 0 queued and 1 inbound while P5's delivery is in flight
PASS: [M7a] P3 just queued a supply delivery to Q3, so role_label is {"wp-long-haul.role-hub"} (got {wp-long-haul.role-hub})
PASS: [M7a] P3 is outside every robot network, so network_label is {"wp-long-haul.network-out"} with tooltip network-out-tooltip (got {wp-long-haul.network-out}, tooltip wp-long-haul.network-out-tooltip)
PASS: [M7a] P4 sits inside the roboport at (-34, -40), so its panel's network_label is {"wp-long-haul.network-in"} with tooltip network-in-tooltip (got {wp-long-haul.network-in}, tooltip wp-long-haul.network-in-tooltip)
PASS: [M7a] opening an entity that is not a pad builds nothing: the chest's own GUI is open (player.opened is the chest) and no wp_long_haul_panel frame exists
PASS: [M7a] the whole step sequence finished (stopped at '-')
LOG: ---- M7b ----
PASS: [M7b] a new pad's panel shows the default priority: wp_priority.text is "50" (got "50")
PASS: [M7b] a new pad spreads, so the fill switch shows left (spread) (got switch state left)
PASS: [M7b] a new pad reads its statistics: wp_read_stats.state is true (got true)
PASS: [M7b] wp_stats has two columns and four alternating label and signal picker pairs (got 2 columns, child types [label, choose-elem-button, label, choose-elem-button, label, choose-elem-button, label, choose-elem-button])
PASS: [M7b] wp_stats holds exactly 4 enabled signal pickers tagged available, at_pad, inbound, network in that order, showing the four default virtual wp-long-haul drone signals (got 4 buttons (4 enabled): tags [available, at_pad, inbound, network] values [virtual/wp-long-haul-drones-available, virtual/wp-long-haul-drones-total, virtual/wp-long-haul-drones-inbound, virtual/wp-long-haul-network-drones])
PASS: [M7b] the panel shows the pad's current priority set with remote set_priority(200): wp_priority.text is "200" (got "200")
PASS: [M7b] remote set_fill(true) puts the fill switch on the right (fill) (got right)
PASS: [M7b] closing the panel removes wp_long_haul_panel before the pad is changed
PASS: [M7b] reopening the panel shows the change made while it was closed: wp_priority.text is "7" (got "7")
PASS: [M7b] reopening shows the fill switch back on the left after set_fill(false) while closed (got left)
PASS: [M7b] the priority field only accepts whole positive numbers: it is a textfield with numeric true, allow_decimal false, allow_negative false (got textfield numeric=true decimal=false negative=false)
LOG: ---- M8 ----
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 80}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M8] A's default output is exactly available 5, at-pad 5 and network 5, with E's two drones on another surface (got {wp-long-haul-drones-available=5, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] send queues the 50-iron delivery from A to B (expected true, got true)
PASS: [M8] the job takes the drone off A's dock count but it still counts at the pad: A available 4, drones-total 5 (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] the drone on the job is inbound at B: B drones-inbound 1, available 0 (got {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] network-drones counts every drone on the surface at every pad: 5 at A and B (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5} / {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] C outputs available 3 before set_stats switches it off (available 3, set_stats returned true)
PASS: [M8] with read_stats off, C has no nonzero filter in any section
PASS: [M8] remapping C with read_stats nil leaves every section silent
PASS: [M8] set_stats accepts A's replacement signal choices (expected true, got true)
PASS: [M8] A outputs only signal-A = available 4 + network 5, omitting its unmapped at-pad count of 5 (got {signal-A=9})
PASS: [M8] placed wooden-chest at {x = 60, y = 80}
PASS: [M8] set_stats returns false for a wooden chest (expected false, got false)
PASS: [M8] while the drone is airborne, B reports inbound 1 and network 5 and A still outputs only signal-A = 9 (flights 1, A {signal-A=9}, B {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] D with 2 docked drones outputs drones-available 2 before anything else touches its combinator (got {wp-long-haul-drones-available=2, wp-long-haul-drones-total=2, wp-long-haul-network-drones=7}) (expected 2, got 2)
PASS: [M8] the pad only writes when its values change: an outside signal-Z = 99 survives a 30-tick pass while D's statistics are unchanged (got {signal-Z=99}) (expected 99, got 99)
PASS: [M8] after D docks a 3rd drone the changed statistics replace the whole section: signal-Z gone, drones-available 3 (got {wp-long-haul-drones-available=3, wp-long-haul-drones-total=3, wp-long-haul-network-drones=8})
PASS: [M8] the whole step sequence finished (stopped at '-')
LOG: ---- M9a ----
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M9a] the revived tagged ghost leaves an east-facing pad standing on its spot (expected 1, got 1)
PASS: [M9a] the wp_fill tag gives the new pad fill mode (expected true, got true)
PASS: [M9a] the wp_priority tag gives the new pad priority 200 (expected 200, got 200)
PASS: [M9a] pad() reports the east direction of its ghost (expected 4, got 4)
PASS: [M9a] wp_request_filters puts iron-plate with min 100 in slot 1 of the first logistic section (got iron-plate min 100)
PASS: [M9a] the section keeps its tagged multiplier 2 and stays active (multiplier 2, active true)
PASS: [M9a] the pad has exactly two request sections, with copper-plate min 50 in slot 1 of the inactive second section
PASS: [M9a] a pad built from an untagged ghost gets the default spread mode (expected false, got false)
PASS: [M9a] a pad built from an untagged ghost gets the default priority 50 (expected 50, got 50)
PASS: [M9a] copy-paste carries fill mode from S to D (expected true, got true)
PASS: [M9a] copy-paste carries priority 7 from S to D (expected 7, got 7)
PASS: [M9a] A's wp_read_stats=false tag took effect: its combinator outputs nothing (got {})
PASS: [M9a] B builds its signals from the tags: only signal-A = 2 docked drones, none of the default signals (got {signal-A=2})
PASS: [M9a] the pasted read_stats = true and at_pad signal choice drive D: only signal-B = 1 (got {signal-B=1})
PASS: [M9a] the whole step sequence finished (stopped at '-')
LOG: ---- M9b ----
PASS: [M9b] placed wp-long-haul-pad-north at {x = -60, y = 0}
PASS: [M9b] placed wp-long-haul-pad-north at {x = 60, y = 0}
PASS: [M9b] the map-dot setting starts at its default false (expected false, got false)
FAIL: [M9b] the loaded drone carries an alt-mode iron-plate sprite (flights=1)
FAIL: [M9b] the cargo sprite has an additional alt-mode render object (flights=1), added alt-mode objects=0
FAIL: [M9b] the original cargo sprite moves at least two tiles in flight (flights=1)
PASS: [M9b] the airborne drone adds exactly one chart sprite (flights=1) (expected 1, got 1)
PASS: [M9b] the new map dot is hidden at the default setting (flights=1), new visible dots=0
FAIL: [M9b] the in-flight iron-plate sprite is gone after delivery (landed=true, sprites left=0)
PASS: [M9b] the alt-mode render count returns to its baseline after delivery (expected 0, got 0)
PASS: [M9b] the whole step sequence finished (stopped at '-')
pass=300 fail=4 pending=0

RESULT: M9b FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```

## 2026-12-03 01:07:17 | RESULT: M9b FAILED
`ftest.py /home/user/projects/mods/WePlayLongHaulLogistics --test /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics --milestone M9b`

```text
=== ftest ===
Mod: WePlayLongHaulLogistics 2.0.0 (factorio_version 2.1)
Enabled: base, WePlayLongHaulLogistics, WePlayFlightLib
Test: /home/user/projects/factorio-test/tests/WePlayLongHaulLogistics (files: M0, M1, M2, M3, M4, M5a, M5b, M5c, M6, M7a, M7b, M8, M9a, M9b)
Running: /home/user/projects/factorio/bin/x64/factorio --test-scenario wp-test --mod-directory /home/user/projects/factorio-test/run/mods --test-ticks 52344

--- results (scoring up to M9b) ---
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
LOG: ---- M6 ----
PASS: [M6] remote pad() answers for every pad on both surfaces
PASS: [M6] tier 1 gives a 30-drone capacity, and priming worked on both surfaces: H5 (31 drones, 30 docked) and H5x each queued exactly one unpowered delivery and lost one docked drone to it, so from this tick both count as hubs for 5 minutes
PASS: [M6] rebalance() sends nothing: O5 still has all 6 docked drones and 0 jobs queued, because the only hub on this surface (H5) sits at its full 30 - capacity minus docked minus inbound is 0 - and the hub-with-room H5x lives on a different surface
PASS: [M6] O1 keeps 2 docked drones and sends the other 5, empty, to H1a - 10 tiles away, the nearest hub: H1a received 5 (runway-queued or landed, both counted), while H1b, also a hub with room 8 tiles farther out, received 0
PASS: [M6] the 5 empty rebalance drones launched unpowered and docked at H1a
PASS: [M6] O2 keeps 2 drones, sends its first 10 spares as 5 to H2a and 5 to H2b, then sends all 8 refill drones to H2b because H2a's inbound drones reserve its 5 slots
PASS: [M6] O3's 4 spares flew past N3 - 8 tiles away, the nearest pad of all - because N3 never supplied a delivery and is not a hub, and landed at H3 (16 tiles): H3 received 4, N3 shows 0 docked and 0 inbound drones
PASS: [M6] a rebalance pass never touches hubs: H4 keeps its 9 docked drones with only its one unpowered priming delivery queued (it received nothing itself), and hub H4b received 0 - spares move from non-hubs to hubs, never out of or between hubs
PASS: [M6] with rebalance() never called: O7 fell from 5 to 2 docked drones 90 ticks after H7 became a hub, so the rebalance pass runs by itself (every 300 ticks, polled every 5)
PASS: [M6] the pass is a 300-tick schedule, not a fast loop: the 3 drones refilled into O7's chest at T1 were docked to 5 by T1+60 (observed T1+30), and every poll from then through T1+290 still saw 5 docked
PASS: [M6] the next scheduled pass sent O7's spares home again by T1+320: back to 2 docked at T1+300, with rebalance() never called by this scenario
PASS: [M6] at T + 17000 - before the 5-minute window closes (18000 ticks after its last supply at T) - rebalance() still treats H6 as a hub: 9 docked drones kept, only its one priming delivery queued
PASS: [M6] 60 ticks past the 5-minute mark H6 is no longer a hub: rebalance() cut it to exactly 2 docked drones and H6b - primed at T + 1000, still inside its own window - received all 7, so hub status really ends 18000 ticks after the last supply
PASS: [M6] the whole step sequence finished (stopped at '-')
LOG: ---- M7a ----
PASS: [M7a] opening docks all 13 chest drones in the same tick
PASS: [M7a] opening a pad builds the relative frame anchored to the right of the buffer chest GUI
PASS: [M7a] the panel has five labels and four styled, tagged sprite-buttons in a flow, with only slots 1–2 visible
PASS: [M7a] opening docks the drones waiting in the chest first: drone_label caption is {"wp-long-haul.drones-count", 13, 20} (got {wp-long-haul.drones-count, 13, 20})
PASS: [M7a] 13 docked drones fill the slots in order, 10 per slot: slot 1 shows 10 with the item/wp-long-haul-drone sprite, slot 2 shows 3 (got 10 and 3)
PASS: [M7a] the one job queued on the runway and no inbound drones read as traffic_label {"wp-long-haul.traffic", 1, 0} (got {wp-long-haul.traffic, 1, 0})
PASS: [M7a] the send took one docked drone off P1: drone_label shows 12 of 20 (got {wp-long-haul.drones-count, 12, 20})
PASS: [M7a] a buffer charged to 0.5 MJ cannot support a loaded launch, so power_label is {"wp-long-haul.power-low"} (got {wp-long-haul.power-low})
PASS: [M7a] a pad that has never supplied is an outpost holding the reserve of 2: role_label is {"wp-long-haul.role-outpost", 2} (got {wp-long-haul.role-outpost, 2})
PASS: [M7a] within 70 ticks the open panel shows 17 of 20 drones and 7 in slot 2
PASS: [M7a] charging to 2 MJ shows power-ok within 70 ticks and clears traffic to 0 queued and 0 inbound within 100 ticks
PASS: [M7a] within 70 ticks tier 1 shows slots 1–3, with no sprite or number in slot 3, and hides slot 4
PASS: [M7a] within 70 ticks the open panel shows 17 of 30 drones
PASS: [M7a] closing destroys the previously live frame and removes it from the relative GUI
PASS: [M7a] P6 displays 0 queued and 1 inbound while P5's delivery is in flight
PASS: [M7a] P3 just queued a supply delivery to Q3, so role_label is {"wp-long-haul.role-hub"} (got {wp-long-haul.role-hub})
PASS: [M7a] P3 is outside every robot network, so network_label is {"wp-long-haul.network-out"} with tooltip network-out-tooltip (got {wp-long-haul.network-out}, tooltip wp-long-haul.network-out-tooltip)
PASS: [M7a] P4 sits inside the roboport at (-34, -40), so its panel's network_label is {"wp-long-haul.network-in"} with tooltip network-in-tooltip (got {wp-long-haul.network-in}, tooltip wp-long-haul.network-in-tooltip)
PASS: [M7a] opening an entity that is not a pad builds nothing: the chest's own GUI is open (player.opened is the chest) and no wp_long_haul_panel frame exists
PASS: [M7a] the whole step sequence finished (stopped at '-')
LOG: ---- M7b ----
PASS: [M7b] a new pad's panel shows the default priority: wp_priority.text is "50" (got "50")
PASS: [M7b] a new pad spreads, so the fill switch shows left (spread) (got switch state left)
PASS: [M7b] a new pad reads its statistics: wp_read_stats.state is true (got true)
PASS: [M7b] wp_stats has two columns and four alternating label and signal picker pairs (got 2 columns, child types [label, choose-elem-button, label, choose-elem-button, label, choose-elem-button, label, choose-elem-button])
PASS: [M7b] wp_stats holds exactly 4 enabled signal pickers tagged available, at_pad, inbound, network in that order, showing the four default virtual wp-long-haul drone signals (got 4 buttons (4 enabled): tags [available, at_pad, inbound, network] values [virtual/wp-long-haul-drones-available, virtual/wp-long-haul-drones-total, virtual/wp-long-haul-drones-inbound, virtual/wp-long-haul-network-drones])
PASS: [M7b] the panel shows the pad's current priority set with remote set_priority(200): wp_priority.text is "200" (got "200")
PASS: [M7b] remote set_fill(true) puts the fill switch on the right (fill) (got right)
PASS: [M7b] closing the panel removes wp_long_haul_panel before the pad is changed
PASS: [M7b] reopening the panel shows the change made while it was closed: wp_priority.text is "7" (got "7")
PASS: [M7b] reopening shows the fill switch back on the left after set_fill(false) while closed (got left)
PASS: [M7b] the priority field only accepts whole positive numbers: it is a textfield with numeric true, allow_decimal false, allow_negative false (got textfield numeric=true decimal=false negative=false)
LOG: ---- M8 ----
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M8] placed wp-long-haul-pad-north at {x = 40, y = 80}
PASS: [M8] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M8] A's default output is exactly available 5, at-pad 5 and network 5, with E's two drones on another surface (got {wp-long-haul-drones-available=5, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] send queues the 50-iron delivery from A to B (expected true, got true)
PASS: [M8] the job takes the drone off A's dock count but it still counts at the pad: A available 4, drones-total 5 (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5})
PASS: [M8] the drone on the job is inbound at B: B drones-inbound 1, available 0 (got {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] network-drones counts every drone on the surface at every pad: 5 at A and B (got {wp-long-haul-drones-available=4, wp-long-haul-drones-total=5, wp-long-haul-network-drones=5} / {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] C outputs available 3 before set_stats switches it off (available 3, set_stats returned true)
PASS: [M8] with read_stats off, C has no nonzero filter in any section
PASS: [M8] remapping C with read_stats nil leaves every section silent
PASS: [M8] set_stats accepts A's replacement signal choices (expected true, got true)
PASS: [M8] A outputs only signal-A = available 4 + network 5, omitting its unmapped at-pad count of 5 (got {signal-A=9})
PASS: [M8] placed wooden-chest at {x = 60, y = 80}
PASS: [M8] set_stats returns false for a wooden chest (expected false, got false)
PASS: [M8] while the drone is airborne, B reports inbound 1 and network 5 and A still outputs only signal-A = 9 (flights 1, A {signal-A=9}, B {wp-long-haul-drones-inbound=1, wp-long-haul-network-drones=5})
PASS: [M8] D with 2 docked drones outputs drones-available 2 before anything else touches its combinator (got {wp-long-haul-drones-available=2, wp-long-haul-drones-total=2, wp-long-haul-network-drones=7}) (expected 2, got 2)
PASS: [M8] the pad only writes when its values change: an outside signal-Z = 99 survives a 30-tick pass while D's statistics are unchanged (got {signal-Z=99}) (expected 99, got 99)
PASS: [M8] after D docks a 3rd drone the changed statistics replace the whole section: signal-Z gone, drones-available 3 (got {wp-long-haul-drones-available=3, wp-long-haul-drones-total=3, wp-long-haul-network-drones=8})
PASS: [M8] the whole step sequence finished (stopped at '-')
LOG: ---- M9a ----
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 40}
PASS: [M9a] placed wp-long-haul-pad-north at {x = 80, y = 80}
PASS: [M9a] the revived tagged ghost leaves an east-facing pad standing on its spot (expected 1, got 1)
PASS: [M9a] the wp_fill tag gives the new pad fill mode (expected true, got true)
PASS: [M9a] the wp_priority tag gives the new pad priority 200 (expected 200, got 200)
PASS: [M9a] pad() reports the east direction of its ghost (expected 4, got 4)
PASS: [M9a] wp_request_filters puts iron-plate with min 100 in slot 1 of the first logistic section (got iron-plate min 100)
PASS: [M9a] the section keeps its tagged multiplier 2 and stays active (multiplier 2, active true)
PASS: [M9a] the pad has exactly two request sections, with copper-plate min 50 in slot 1 of the inactive second section
PASS: [M9a] a pad built from an untagged ghost gets the default spread mode (expected false, got false)
PASS: [M9a] a pad built from an untagged ghost gets the default priority 50 (expected 50, got 50)
PASS: [M9a] copy-paste carries fill mode from S to D (expected true, got true)
PASS: [M9a] copy-paste carries priority 7 from S to D (expected 7, got 7)
PASS: [M9a] A's wp_read_stats=false tag took effect: its combinator outputs nothing (got {})
PASS: [M9a] B builds its signals from the tags: only signal-A = 2 docked drones, none of the default signals (got {signal-A=2})
PASS: [M9a] the pasted read_stats = true and at_pad signal choice drive D: only signal-B = 1 (got {signal-B=1})
PASS: [M9a] the whole step sequence finished (stopped at '-')
LOG: ---- M9b ----
PASS: [M9b] placed wp-long-haul-pad-north at {x = -60, y = 0}
PASS: [M9b] placed wp-long-haul-pad-north at {x = 60, y = 0}
PASS: [M9b] the map-dot setting starts at its default false (expected false, got false)
FAIL: [M9b] the loaded drone carries an alt-mode iron-plate sprite (flights=1)
FAIL: [M9b] the cargo sprite has an additional alt-mode render object (flights=1), added alt-mode objects=0
FAIL: [M9b] the original cargo sprite moves at least two tiles in flight (flights=1)
PASS: [M9b] the airborne drone adds exactly one chart sprite (flights=1) (expected 1, got 1)
PASS: [M9b] the new map dot is hidden at the default setting (flights=1), new visible dots=0
FAIL: [M9b] the in-flight iron-plate sprite is gone after delivery (landed=true, sprites left=0)
PASS: [M9b] the alt-mode render count returns to its baseline after delivery (expected 0, got 0)
PASS: [M9b] the whole step sequence finished (stopped at '-')
pass=300 fail=4 pending=0

RESULT: M9b FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```
