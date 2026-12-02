# TESTRESULTS.md
Written by ftest.py after every run, newest first. Don't edit by hand.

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

## 2026-12-02 13:57:16 | RESULT: M0 FAILED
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
PENDING: [M1] entity 'wp-long-haul-pad-placer' exists
PENDING: [M1] entity 'wp-long-haul-pad-north' exists
PENDING: [M1] entity 'wp-long-haul-pad-east' exists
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
PENDING: [M1] entity 'wp-long-haul-pad-power' exists
PENDING: [M1] entity 'wp-long-haul-pad-signals' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-available' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-total' exists
PENDING: [M1] virtual_signal 'wp-long-haul-drones-inbound' exists
PENDING: [M1] virtual_signal 'wp-long-haul-network-drones' exists
PENDING: [M1] technology 'wp-long-haul-logistics' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-1' exists
PENDING: [M1] technology 'wp-long-haul-cargo-capacity-2' exists
PENDING: [M1] graphics.lua is required (mod-data wp-long-haul exists)
LOG: no placer prototype yet: skipping the building checks
FAIL: error in at[2]: Unknown entity name: wp-long-haul-pad-placer
PENDING: [M3] capacity is 20 drones with no capacity research (expected 20, got nil)
PENDING: [M3] payload is 100 kg (in grams) with no capacity research (expected 100000, got nil)
PENDING: [M3] 20 of 25 drones put in the inventory dock (expected 20, got nil)
PENDING: [M3] the 5 drones over capacity stay in the inventory (expected 5, got -1)
PENDING: [M3] 7 drones dock in the other pad (expected 7, got nil)
PENDING: [M3] capacity rises to 30 after Cargo capacity 1 (expected 30, got nil)
PENDING: [M3] payload rises to 250 kg after Cargo capacity 1 (expected 250000, got nil)
PENDING: [M3] the leftover drones dock once there's room (expected 25, got nil)
PENDING: [M3] no drones left in the inventory (expected 0, got -1)
LOG: no player character: mining check skipped, removing the pad by script instead
PENDING: [M3] a destroyed pad spills its 7 docked drones (expected 7, got 0)
PENDING: [M2] removed pad 'east' is forgotten
FAIL: error in at[338]: Unknown entity name: wp-long-haul-pad-power
pass=7 fail=2 pending=34

RESULT: M0 FAILED   (full log: /home/user/projects/factorio/factorio-current.log)
```
