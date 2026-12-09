-- Los tiers 5d de cada poste se encadenan por next_upgrade desde el poste
-- vanilla, y Factorio exige que toda la cadena comparta fast_replaceable_group.
-- Otros mods (Bob's Power) reasignan el grupo del poste vanilla despues de que
-- carguemos, asi que aqui los tiers 5d siguen el grupo con el que acaba el vanilla.
local poles = data.raw["electric-pole"]

for _, vanillaName in ipairs({ "medium-electric-pole", "big-electric-pole", "substation" }) do
    local vanilla = poles[vanillaName]
    if vanilla then
        local group = vanilla.fast_replaceable_group
        local seen = { [vanillaName] = true }
        local nextName = vanilla.next_upgrade
        while nextName and not seen[nextName] and string.sub(nextName, 1, 3) == "5d-" and poles[nextName] do
            seen[nextName] = true
            poles[nextName].fast_replaceable_group = group
            nextName = poles[nextName].next_upgrade
        end
    end
end
