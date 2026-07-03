data:extend({
    --{
    --    type = "technology",
    --    name = "recycling-2",
    --    icon = "__quality__/graphics/technology/recycling.png",
    --    icon_size = 256,
    --    effects = { { type = "nothing" } },
    --    prerequisites = { "recycling" },
    --    unit =
    --    {
    --        count_formula = "10^L*1000",
    --        ingredients =
    --        {
    --            { "automation-science-pack",   1 },
    --            { "logistic-science-pack",     1 },
    --            { "chemical-science-pack",     1 },
    --            { "production-science-pack",   1 },
    --            { "utility-science-pack",      1 },
    --            { "space-science-pack",        1 },
    --            { "agricultural-science-pack", 1 }
    --        },
    --        time = 60
    --    },
    --    max_level = 5,
    --    upgrade = true
    --},
    {
        type = "recipe-category",
        name = "recycling-2"
    },
    {
        type = "recipe-category",
        name = "recycling-3"
    }
})
