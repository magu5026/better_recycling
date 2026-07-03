local recycling = require("recycling")

-- Generating the recycle (reverse) recipes
for name, recipe in pairs(data.raw.recipe) do
	recycling.generate_recycling_recipe(recipe, nil, 100 / 37.50, 2)
	recycling.generate_recycling_recipe(recipe, nil, 100 / 50.00, 3)
end

local generate_self_recycling_recipe = function(item)
	if item.auto_recycle == false then return end

	if not data.raw.recipe[item.name .. "-recycling"] or not data.raw.recipe[item.name .. "-recycling-2"] or not data.raw.recipe[item.name .. "-recycling-3"] then
		if not string.find(item.name, "-barrel") then
			recycling.generate_self_recycling_recipe(item, 0.3750, 2)
			recycling.generate_self_recycling_recipe(item, 0.5000, 3)
		end
	end
end

for type_name in pairs(defines.prototypes.item) do
	if data.raw[type_name] then
		for k, item in pairs(data.raw[type_name]) do
			generate_self_recycling_recipe(item)
		end
	end
end
