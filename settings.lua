-- Map settings (SPEC: Fixed names / Map settings). Runtime-global, five of them.

data:extend({
  {
    type = "bool-setting",
    name = "wp-long-haul-fancy-flights",
    setting_type = "runtime-global",
    default_value = true,
    order = "a",
  },
  {
    type = "bool-setting",
    name = "wp-long-haul-banking",
    setting_type = "runtime-global",
    default_value = true,
    order = "a2",
  },
  {
    type = "bool-setting",
    name = "wp-long-haul-traffic-pattern",
    setting_type = "runtime-global",
    default_value = true,
    order = "a3",
  },
  {
    type = "bool-setting",
    name = "wp-long-haul-show-map-drones",
    setting_type = "runtime-global",
    default_value = false,
    order = "b",
  },
  {
    type = "int-setting",
    name = "wp-long-haul-max-pads",
    setting_type = "runtime-global",
    default_value = 10,
    minimum_value = 0, -- 0 = no limit
    order = "c",
  },
})
