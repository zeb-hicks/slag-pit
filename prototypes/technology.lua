data:extend({
  {
    type = "technology",
    name = "slag-processing",
    icons = {
      {
        icon = "__space-age__/graphics/technology/vulcanus.png",
        icon_size = 256,
      },
      {
        icon = "__space-age__/graphics/icons/fluid/lava.png",
        icon_size = 64,
        scale = 1.0,
        shift = { 24, 24 },
      },
    },
    effects = {
      { type = "unlock-recipe", recipe = "slag-pit" },
    },
    enabled = true,
    ---@type data.TechnologyTrigger
    research_trigger = {
      type = "craft-fluid",
      fluid = "lava",
    },
    prerequisites = {
      "planet-discovery-vulcanus",
      "steel-processing",
    }
  }
})
