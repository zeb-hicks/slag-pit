data:extend({
  {
    type = "technology",
    name = "slag-processing",
    icons = {
      {
        icon = "__slag-pit__/graphics/technology/slag-processing.png",
        icon_size = 256,
        scale = 1.0,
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
