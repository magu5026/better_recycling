local tier_recipes = {}

local generate_recycling_recipe = function(recipe, probability, tier)
	local tier_recipe = table.deepcopy(recipe)
	tier_recipe.name = tier_recipe.name .. "-" .. tier
	tier_recipe.localised_name[1] = "recipe-name.recycling-" .. tier
	tier_recipe.additional_categories = { "recycling-" .. tier }

	for _, result in pairs(tier_recipe.results) do
		-- calc probability. default 25%
		local final_probability = probability / 25

		-- generate_self_recycling_recipe
		if result.amount and result.probability then
			result.probability = probability / 100
			-- generate_recycling_recipe
		else
			result.amount = result.amount * final_probability
			result.extra_count_fraction = result.amount % 1
		end
	end

	table.insert(tier_recipes, tier_recipe)
end

local try_catch = function(func, ...)
	local status, err = pcall(func, ...)
	if status == false or err then
		log(err)
	end
end

for name, recipe in pairs(data.raw.recipe) do
	if string.find(name, "-recycling") and recipe.category == "recycling" then
		try_catch(generate_recycling_recipe, recipe, 37.50, 2)
		try_catch(generate_recycling_recipe, recipe, 50.00, 3)
	end
end

if next(tier_recipes) ~= nil then
	data:extend(tier_recipes)
end