require("__base__.prototypes.entity.pipecovers")
local hit_effects = require("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")

---@return data.Animation
function slag_pit_main_animation(direction)
  ---@type data.Animation
  return {
    layers = {
      util.sprite_load(
        "__slag-pit__/graphics/entities/" .. direction .. "/slag-pit",
        {
          animation_speed = 2.0,
          repeat_count = 120,
          scale = 0.5,
        }
      ),
      util.sprite_load(
        "__slag-pit__/graphics/entities/" .. direction .. "/slag-pit-working",
        {
          animation_speed = 2.0,
          frame_count = 120,
          scale = 0.5,
        }
      ),
      util.sprite_load(
        "__slag-pit__/graphics/entities/" .. direction .. "/slag-pit-shadow",
        {
          draw_as_shadow = true,
          animation_speed = 2.0,
          repeat_count = 120,
          scale = 0.5,
        }
      )
    }
  }
end

---@return data.Animation
function slag_pit_working_animation(direction)
  return util.sprite_load(
    "__slag-pit__/graphics/entities/" .. direction .. "/slag-pit-glow",
    {
      draw_as_glow = true,
      blend_mode = "additive",
      animation_speed = 2.0,
      frame_count = 120,
      scale = 0.5,
    }
  )
end

function slag_pit_graphics_set()
  return {
    animation = {
      north = slag_pit_main_animation("north"),
      east  = slag_pit_main_animation("east"),
      south = slag_pit_main_animation("south"),
      west  = slag_pit_main_animation("west"),
    },
    working_visualisations = {
      {
        effect = "flicker",
        fadeout = true,
        north_animation = slag_pit_working_animation("north"),
        east_animation  = slag_pit_working_animation("east"),
        south_animation = slag_pit_working_animation("south"),
        west_animation  = slag_pit_working_animation("west"),
      }
    }
  }
end

data:extend({
  {
    name = "slag-pit",
    type = "assembling-machine",
    icon = "__slag-pit__/graphics/items/slag-pit.png",
    flags = { "placeable-neutral", "placeable-player", "player-creation" },
    minable = { mining_time = 0.2, result = "slag-pit" },
    surface_conditions = {
      {
        property = "pressure",
        min = 4000,
      }
    },
    max_health = 400,
    corpse = "medium-remnants",
    collision_box = { { -1.7, -0.7 }, { 1.7, 0.7 } },
    selection_box = { { -2.0, -1.0 }, { 2.0, 1.0 } },
    graphics_set = slag_pit_graphics_set(),
    open_sound = sounds.steam_open,
    close_sound = sounds.steam_close,
    crafting_categories = { "slag-pit" },
    hit_effects = hit_effects.entity(),
    dying_explosion = "medium-explosion",
    crafting_speed = 0.5,
    fixed_recipe = "lava-to-slag",
    show_recipe_icon = false,
    vector_to_place_result = { 2.1, -0.5 },
    source_inventory_size = 1,
    input_inventory_size = 1,
    result_inventory_size = 3,
    energy_usage = "100kW",
    fluid_boxes = {
      {
        production_type = "input",
        volume = 1000,
        pipe_covers = pipecoverspictures(),
        always_draw_covers = false,
        pipe_connections = {
          {
            flow_direction = "input",
            direction = defines.direction.west,
            position = { -1.5, -0.5 }
          },
        },
      }
    },
    fluid_boxes_off_when_no_fluid_recipe = false,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
    },
    resistances = { { type = "fire", percent = 100 } },
  },
})
