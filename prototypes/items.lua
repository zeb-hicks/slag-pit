local item_sounds = require("__base__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")

function make_slag(type)
  local levels = 5
  local variants = 4
  for l = 1, levels do
    local pictures = {}
    for v = 1, variants do
      table.insert(pictures, {
        layers = {
          { size = 64, filename = "__slag-pit__/graphics/items/slag" .. v .. ".png", scale = 0.5 },
          { size = 64, filename = "__slag-pit__/graphics/items/slag" .. v .. "-" .. l .. "-glow.png", scale = 0.5, draw_as_glow = true },
        }
      })
    end
    local spoil_result = type
    if l < levels then
      spoil_result = "slag-" .. type .. "-cooled-" .. l
    end
    local name = "slag-" .. type
    if l > 1 then
      name = name .. "-cooled-" .. (l - 1)
    end
    data:extend({
      {
        type = "item",
        name = name,
        icons = {
          { icon = "__slag-pit__/graphics/items/slag1-" .. l .. "-composite.png" },
          { icon = "__base__/graphics/icons/" .. type .. ".png", scale = 0.25, shift = {8, 8} },
        },
        pictures = pictures,
        subgroup = "raw-resource",
        order = "s[slag-ore]-" .. type:sub(1, 1) .. "[" .. type .. "]",
        inventory_move_sound = item_sounds.resource_inventory_move,
        pick_sound = item_sounds.resource_inventory_pickup,
        drop_sound = item_sounds.resource_inventory_move,
        stack_size = 50,
        weight = 2 * kg,
        spoil_ticks = 4 * second,
        spoil_result = spoil_result,
      }
    })
  end
end

make_slag("iron-ore")
make_slag("copper-ore")
make_slag("stone")

data:extend({
  {
    type = "item",
    name = "slag-pit",
    icon = "__slag-pit__/graphics/items/slag-pit.png",
    subgroup = "production-machine",
    order = "b[slag-pit]",
    place_result = "slag-pit",
    stack_size = 10,
  }
})