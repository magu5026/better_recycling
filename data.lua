data:extend({
    {
        type = "recipe-category",
        name = "recycling-2"
    },
    {
        type = "recipe-category",
        name = "recycling-3"
    }
})

data.raw.furnace['recycler'].next_upgrade = "recycler-2"

local recycler2_tint = { r = 1.0, g = 0.6, b = 0.6, a = 1.0 }
local recycler3_tint = { r = 0.6, g = 0.6, b = 1.0, a = 1.0 }
local directions = { "north", "east", "south", "west" }

local recycler2_entity = table.deepcopy(data.raw.furnace['recycler'])
recycler2_entity.name = "recycler-2"
recycler2_entity.minable.result = "recycler-2"
recycler2_entity.crafting_categories = { "recycling-2" }
recycler2_entity.energy_usage = "360kW"
--recycler2_entity.crafting_speed = 0.75
recycler2_entity.next_upgrade = "recycler-3"
for _, direction in pairs(directions) do
    for _, layer in pairs(recycler2_entity.graphics_set.animation[direction].layers) do
        layer.tint = recycler2_tint
    end
    for _, layer in pairs(recycler2_entity.graphics_set_flipped.animation[direction].layers) do
        layer.tint = recycler2_tint
    end
end
recycler2_entity.icons = {
    {
        icon = recycler2_entity.icon,
        tint = recycler2_tint,
    }
}
recycler2_entity.icon = nil

local recycler2_item = table.deepcopy(data.raw.item['recycler'])
recycler2_item.name = "recycler-2"
recycler2_item.order = recycler2_item.order .. "[recycler-2]"
recycler2_item.place_result = "recycler-2"
recycler2_item.icons = {
    {
        icon = recycler2_item.icon,
        tint = recycler2_tint,
    }
}
recycler2_item.icon = nil

local recycler2_recipe = table.deepcopy(data.raw.recipe['recycler'])
recycler2_recipe.name = "recycler-2"
table.insert(recycler2_recipe.ingredients, { type = "item", name = "recycler", amount = 2 })
recycler2_recipe.results = { { type = "item", name = "recycler-2", amount = 1 } }
recycler2_recipe.enabled = false

data:extend({ recycler2_entity })
data:extend({ recycler2_item })
data:extend({ recycler2_recipe })



local recycler3_entity = table.deepcopy(data.raw.furnace['recycler'])
recycler3_entity.name = "recycler-3"
recycler3_entity.minable.result = "recycler-3"
recycler3_entity.crafting_categories = { "recycling-3" }
recycler3_entity.energy_usage = "900kW"
--recycler3_entity.crafting_speed = 1.25
recycler3_entity.next_upgrade = nil
for _, direction in pairs(directions) do
    for _, layer in pairs(recycler3_entity.graphics_set.animation[direction].layers) do
        layer.tint = recycler3_tint
    end
    for _, layer in pairs(recycler3_entity.graphics_set_flipped.animation[direction].layers) do
        layer.tint = recycler3_tint
    end
end
recycler3_entity.icons = {
    {
        icon = recycler3_entity.icon,
        tint = recycler3_tint,
    }
}
recycler3_entity.icon = nil

local recycler3_item = table.deepcopy(data.raw.item['recycler'])
recycler3_item.name = "recycler-3"
recycler3_item.order = recycler3_item.order .. "[recycler-3]"
recycler3_item.place_result = "recycler-3"
recycler3_item.icons = {
    {
        icon = recycler3_item.icon,
        tint = recycler3_tint,
    }
}
recycler3_item.icon = nil

local recycler3_recipe = table.deepcopy(data.raw.recipe['recycler'])
recycler3_recipe.name = "recycler-3"
table.insert(recycler3_recipe.ingredients, { type = "item", name = "recycler-2", amount = 2 })
recycler3_recipe.results = { { type = "item", name = "recycler-3", amount = 1 } }
recycler3_recipe.enabled = false

data:extend({ recycler3_entity })
data:extend({ recycler3_item })
data:extend({ recycler3_recipe })


local recycler2_tech =
{
    type = "technology",
    name = "recycling-2",
    localised_name = { "technology-name.recycling-2" },
    localised_description = { "technology-description.recycling-2" },
    icon = "__recycler__/graphics/technology/recycling.png",
    icon_size = 256,
    effects =
    {
        {
            type = "unlock-recipe",
            recipe = "recycler-2"
        },
    },
    prerequisites = { "recycling" },
    unit =
    {
        count = 25000,
        ingredients =
        {
            { "automation-science-pack", 2 },
            { "logistic-science-pack",   2 },
            { "chemical-science-pack",   2 },
            { "production-science-pack", 2 },
            { "utility-science-pack",    2 },
            { "space-science-pack",      2 }
        },
        time = 30
    },
    upgrade = true
}

local recycler3_tech =
{
    type = "technology",
    name = "recycling-3",
    localised_name = { "technology-name.recycling-3" },
    localised_description = { "technology-description.recycling-3" },
    icon = "__recycler__/graphics/technology/recycling.png",
    icon_size = 256,
    effects =
    {
        {
            type = "unlock-recipe",
            recipe = "recycler-3"
        },
    },
    prerequisites = { "recycling-2" },
    unit =
    {
        count = 100000,
        ingredients =
        {
            { "automation-science-pack", 5 },
            { "logistic-science-pack",   5 },
            { "chemical-science-pack",   5 },
            { "production-science-pack", 5 },
            { "utility-science-pack",    5 },
            { "space-science-pack",      5 }
        },
        time = 60
    },
    upgrade = true
}

if mods['space-age'] then
    table.insert(recycler2_tech.prerequisites, "cryogenic-science-pack")
    table.insert(recycler2_tech.unit.ingredients, { "electromagnetic-science-pack", 1 })
    table.insert(recycler2_tech.unit.ingredients, { "agricultural-science-pack", 1 })
    table.insert(recycler2_tech.unit.ingredients, { "cryogenic-science-pack", 1 })

    table.insert(recycler3_tech.unit.ingredients, { "electromagnetic-science-pack", 2 })
    table.insert(recycler3_tech.unit.ingredients, { "agricultural-science-pack", 2 })
    table.insert(recycler3_tech.unit.ingredients, { "cryogenic-science-pack", 2 })
end
data:extend({ recycler2_tech, recycler3_tech })

table.insert(data.raw["utility-constants"].default.factoriopedia_recycling_recipe_categories, "recycling-2")
table.insert(data.raw["utility-constants"].default.factoriopedia_recycling_recipe_categories, "recycling-3")
