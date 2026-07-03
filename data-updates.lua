local get_effects = function(tier)
	local recyclingTech = data.raw.technology["recycling-" .. tier]
	if recyclingTech then
		return recyclingTech.effects
	end

	return nil
end

local add_recipe_unlock = function(recipe, tier)
	local effects = get_effects(tier)
	if not effects then
		recipe.enabled = true
		return
	end
	table.insert(effects, { type = "unlock-recipe", recipe = recipe.name, hidden = true })
end


local generate_recycling_recipe = function(recipe, probability, tier)
	local tier_recipe = table.deepcopy(recipe)
	tier_recipe.name = tier_recipe.name .. "-" .. tier
	tier_recipe.localised_name[1] = "recipe-name.recycling-" .. tier
	tier_recipe.categories = { "recycling-" .. tier }

	for _, result in pairs(tier_recipe.results) do
		-- calc probability. default 25%
		local final_probability = probability / 25

		-- generate_recycling_recipe
		if result.amount and result.extra_count_fraction then
			local amount = (result.amount + result.extra_count_fraction) * final_probability
			result.extra_count_fraction = amount % 1
			result.amount = amount - result.extra_count_fraction
		-- generate_self_recycling_recipe
		elseif result.independent_probability then
			result.independent_probability = probability / 100
		end
	end

	add_recipe_unlock(tier_recipe, tier)
	data.raw.recipe[tier_recipe.name] = tier_recipe
end

local try_catch = function(func, ...)
	local status, err = pcall(func, ...)
	if status == false or err then
		log(err)
	end
end

for name, recipe in pairs(data.raw.recipe) do
	if string.find(name, "-recycling") and table.compare(recipe.categories, { "recycling" }) then
		try_catch(generate_recycling_recipe, recipe, 37.50, 2)
		try_catch(generate_recycling_recipe, recipe, 50.00, 3)
	end
end