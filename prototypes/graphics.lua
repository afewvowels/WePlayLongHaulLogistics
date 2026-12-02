-- prototypes/graphics.lua (STARTER FILE: given to the implementer, don't rewrite it)
-- Sprite plumbing for WePlay: Long Haul Logistics Drones.
--   local gfx = require("prototypes.graphics")
--   gfx.ICON, gfx.DRONE_ICON, gfx.TECH_GFX        icon / technology image paths
--   gfx.PAD_COLLISION, gfx.PAD_SELECTION          5x5 boxes
--   gfx.pad_picture_4way()                        picture for the rotatable placer (all 4 directions)
--   gfx.pad_picture(frame)                        picture for one direction: 0 north, 1 east, 2 south, 3 west
--   gfx.circuit_connector()                       circuit_connector for the pads (wire point, bottom-right corner)
-- Requiring this file also adds the drone animations ("wp-long-haul-drone-loaded"/"-unloaded",
-- their "-shadow"s and bank frames) and the mod-data "wp-long-haul" that tells control.lua the bank count.
local util = require("util")
if not circuit_connector_definitions then require("circuit-connector-sprites") end
local pad_sprite = require("prototypes.pad-sprite")
local drone_sprites = {
  loaded = require("prototypes.drone-loaded-sprite"),
  unloaded = require("prototypes.drone-unloaded-sprite"),
}

local gfx = {}
local GFX = "__WePlayLongHaulLogistics__/graphics/entity/"
local ICON = "__WePlayLongHaulLogistics__/graphics/icons/wp-long-haul-pad.png"
local DRONE_ICON = "__WePlayLongHaulLogistics__/graphics/icons/wp-long-haul-drone.png"
-- graphics/technology/wp-long-haul-logistics.png (256x256) is ready for the research later

-- Nudge the pad sprite (in tiles, +y is down) to line it up with the selection
-- box without re-rendering. Applied on top of the shift from pad-sprite.lua.
local PAD_SHIFT_NUDGE = { 0, 0 }

local function nudged(shift)
  return { shift[1] + PAD_SHIFT_NUDGE[1], shift[2] + PAD_SHIFT_NUDGE[2] }
end

local PAD_COLLISION = { { -2.4, -2.4 }, { 2.4, 2.4 } }
local PAD_SELECTION = { { -2.5, -2.5 }, { 2.5, 2.5 } }
local DIRECTIONS = { "north", "east", "south", "west" } -- frame order in the sheets

-- All four directions, for the rotatable placer.
local function pad_picture_4way()
  return {
    sheets = {
      {
        filename = GFX .. "wp-long-haul-pad.png",
        width = pad_sprite.diffuse.width,
        height = pad_sprite.diffuse.height,
        frames = 4,
        shift = nudged(pad_sprite.diffuse.shift),
        scale = 0.5,
      },
      {
        filename = GFX .. "wp-long-haul-pad-shadow.png",
        width = pad_sprite.shadow.width,
        height = pad_sprite.shadow.height,
        frames = 4,
        shift = nudged(pad_sprite.shadow.shift),
        scale = 0.5,
        draw_as_shadow = true,
      },
    },
  }
end

-- One direction, cut from the same sheets, for each container.
local function pad_picture(frame)
  return {
    layers = {
      {
        filename = GFX .. "wp-long-haul-pad.png",
        width = pad_sprite.diffuse.width,
        height = pad_sprite.diffuse.height,
        x = frame * pad_sprite.diffuse.width,
        shift = nudged(pad_sprite.diffuse.shift),
        scale = 0.5,
      },
      {
        filename = GFX .. "wp-long-haul-pad-shadow.png",
        width = pad_sprite.shadow.width,
        height = pad_sprite.shadow.height,
        x = frame * pad_sprite.shadow.width,
        shift = nudged(pad_sprite.shadow.shift),
        scale = 0.5,
        draw_as_shadow = true,
      },
    },
  }
end


gfx.GFX, gfx.ICON, gfx.DRONE_ICON = GFX, ICON, DRONE_ICON
gfx.TECH_GFX = "__WePlayLongHaulLogistics__/graphics/technology/"
gfx.PAD_COLLISION, gfx.PAD_SELECTION, gfx.DIRECTIONS = PAD_COLLISION, PAD_SELECTION, DIRECTIONS
gfx.pad_picture_4way, gfx.pad_picture = pad_picture_4way, pad_picture

function gfx.circuit_connector()
  return circuit_connector_definitions.create_vector(universal_connector_template, {
    { variation = 26, main_offset = util.by_pixel(62, 58), shadow_offset = util.by_pixel(68, 64), show_shadow = true },
  })
end

-- Flying drones: 64 headings each, clockwise from north. The flight library
-- picks the frame for the drone's heading (animation_speed 0 + animation_offset).
local function drone_animations(name, file, sheet)
  return {
    {
      type = "animation",
      name = name,
      filename = GFX .. file .. ".png",
      width = sheet.diffuse.width,
      height = sheet.diffuse.height,
      frame_count = sheet.diffuse.direction_count,
      line_length = sheet.diffuse.line_length,
      shift = sheet.diffuse.shift,
      scale = 0.5,
    },
    {
      type = "animation",
      name = name .. "-shadow",
      filename = GFX .. file .. "-shadow.png",
      width = sheet.shadow.width,
      height = sheet.shadow.height,
      frame_count = sheet.shadow.direction_count,
      line_length = sheet.shadow.line_length,
      shift = sheet.shadow.shift,
      scale = 0.5,
      draw_as_shadow = true,
    },
  }
end

local bank_counts = {}
for variant, sheet in pairs(drone_sprites) do
  -- Level flight (used when there are no rendered bank frames).
  data:extend(drone_animations("wp-long-haul-drone-" .. variant, "wp-long-haul-drone-" .. variant, sheet))

  -- Rendered bank frames, if they're in the mod, packed with
  -- tools/pack_drone_sprites.py into graphics/entity/drone-<variant>/:
  --   --name wp-long-haul-drone-<variant> --split-banks 5 --hull ... --shadow ...
  -- Its drone-animations.lua adds "wp-long-haul-drone-<variant>-hull-<n>" and
  -- "-shadow-<n>" (bank 0 = hard left ... last = hard right), the names the
  -- flight library's split_banks mode looks for.
  pcall(require, "graphics.entity.drone-" .. variant .. ".drone-animations")
  local n = 0
  while data.raw.animation["wp-long-haul-drone-" .. variant .. "-hull-" .. n]
    and data.raw.animation["wp-long-haul-drone-" .. variant .. "-shadow-" .. n] do
    n = n + 1
  end
  bank_counts[variant] = n
end

-- Tell control.lua how many bank frames there are (it can't look up animations).
-- Both variants need the same count, or banking falls back to the squeeze trick.
local banks = (bank_counts.loaded == bank_counts.unloaded and bank_counts.loaded > 1) and bank_counts.loaded or 1
data:extend({ { type = "mod-data", name = "wp-long-haul", data = { banks = banks } } })

return gfx
