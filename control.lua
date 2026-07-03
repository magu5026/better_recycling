local on_research_finished = function(EventData)
    if (EventData.research.name:match("^recycling%-%d$")) then
        local tier = string.sub(EventData.research.name, string.find(EventData.research.name, "%d"))
        local recipes = EventData.research.force.recipes
        for i, r in pairs(recipes) do
            local old_recipe_pattern
            if (tier == '2') then
                old_recipe_pattern = "%-recycling"
            else
                old_recipe_pattern = "%-recycling-" .. tier - 1 .. "$"
            end
            
            if (r.name:match(old_recipe_pattern)) then
                r.enabled = false
            end

            if (r.name:match("%-recycling%-" .. tier .. "$")) then
                r.enabled = true
            end
        end
    end
end
--script.on_event(defines.events.on_research_finished, on_research_finished)
