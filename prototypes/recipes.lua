data:extend({
    {
        type = "recipe-category",
        name = "slag-pit",
    },
    {
        type = "recipe",
        name = "lava-to-slag",
        hidden = true,
        category = "slag-pit",
        icon = "__slag-pit__/graphics/recipes/lava-to-slag.png",
        energy_required = 1,
        ingredients =
        {
            { type = "fluid", name = "lava", amount = 100 },
            { type = "item", name = "calcite", amount = 1 },
        },
        results =
        {
            { type = "item", name = "slag-iron-ore", amount = 1, probability = 0.85 },
            { type = "item", name = "slag-copper-ore", amount = 1, probability = 0.65 },
            { type = "item", name = "slag-stone", amount = 1, probability = 1.0 },
        },
    },
    {
        type = "recipe",
        name = "slag-pit",
        icon = "__slag-pit__/graphics/items/slag-pit.png",
        enabled = false,
        energy_required = 4,
        ingredients =
        {
            { name = "iron-plate", type = "item", amount = 12 },
            { name = "steel-plate", type = "item", amount = 4 },
            { name = "stone-brick", type = "item", amount = 10 },
            { name = "pipe", type = "item", amount = 4 },
        },
        results = {
            { name = "slag-pit", type = "item", amount = 1 },
        },
    }
})