-- Orbital Ion Cannon compatibility
if mods["Orbital Ion Cannon"] then
    data.raw["ammo-turret"]["ion-cannon-targeter"].next_upgrade = nil
    data.raw["ammo-turret"]["ion-cannon-targeter"].fast_replaceable_group = nil
end

-- Kux Orbital Ion Cannon compatibility
if mods["Kux-OrbitalIonCannon"] then
    data.raw["ammo-turret"]["ion-cannon-targeter"].next_upgrade = nil
    data.raw["ammo-turret"]["ion-cannon-targeter"].fast_replaceable_group = nil
end

-- Loader Redux compatibility
if mods["LoaderRedux"] and mods["5dim_transport"] then
    data.raw["loader"]["express-loader"].next_upgrade = "5d-loader-04"
end

-- AAI Industry compatibility
if mods["aai-industry"] then
    data.raw["offshore-pump"]["offshore-pump"].collision_box = { { -0.6, -1.05 }, { 0.6, 0.3 } }
    data.raw["offshore-pump"]["offshore-pump"].selection_box = { { -0.6, -1.49 }, { 0.6, 0.49 } }
end

-- Krastorio 2 compatibility
if mods["Krastorio2"] then
    for _, pipe in pairs(data.raw["pipe"]) do
        pipe.collision_mask = { layers = { item = true, object = true, water_tile = true } }
    end
    for _, pipe in pairs(data.raw["pipe-to-ground"]) do
        pipe.collision_mask = { layers = { item = true, object = true, water_tile = true } }
    end
end

-- Cargo Ships compatibility
if mods["cargo-ships"] then
    data.raw["radar"]["or_radar"].next_upgrade = nil
    -- or_lamp is (temporarily?) commented out in the cargo ships mod currently, thus causing an error on startup when attempting to set next_upgrade
    --data.raw["lamp"]["or_lamp"].next_upgrade = nil
    data.raw["mining-drill"]["oil_rig"].next_upgrade = nil
end

-- AAI Industry and Space Exploration compatibility
if mods["aai-industry"] and mods["space-exploration"] then
    data.raw["offshore-pump"]["offshore-pump"].next_upgrade = nil
end

-- Bob's mods compatibility
-- Bob's crea sus tiers copiando la entidad vanilla despues de que 5Dim la haya
-- tocado, y le cambia el fast_replaceable_group. Factorio exige que toda cadena
-- de next_upgrade comparta grupo, asi que aqui se recolocan las dos cadenas.

-- Los tiers 5d que cuelgan de una entidad vanilla siguen el grupo con el que
-- acaba esa entidad (Bob's lo reasigna despues de que carguemos).
local function follow_vanilla_group(entityType, vanillaName)
    local entities = data.raw[entityType]
    local vanilla = entities and entities[vanillaName]
    if not vanilla then
        return
    end
    local group = vanilla.fast_replaceable_group
    local seen = { [vanillaName] = true }
    local nextName = vanilla.next_upgrade
    -- La cadena puede pasar primero por los tiers de Bob's antes de llegar a los 5d.
    while nextName and not seen[nextName] and entities[nextName] do
        seen[nextName] = true
        if string.sub(nextName, 1, 3) == "5d-" then
            entities[nextName].fast_replaceable_group = group
        end
        nextName = entities[nextName].next_upgrade
    end
end

-- Un tier de Bob's que hereda al copiar el vanilla nuestra mejora (hacia un 5d)
-- la pierde: cada mod mantiene su propia cadena.
local function drop_inherited_5d_upgrade(entityType, names)
    local entities = data.raw[entityType]
    for _, name in ipairs(names) do
        local entity = entities and entities[name]
        if entity and entity.next_upgrade and string.sub(entity.next_upgrade, 1, 3) == "5d-" then
            entity.next_upgrade = nil
        end
    end
end

if mods["bobpower"] and mods["5dim_nuclear"] then
    drop_inherited_5d_upgrade("boiler", { "bob-heat-exchanger-2", "bob-heat-exchanger-3", "bob-heat-exchanger-4" })
    follow_vanilla_group("boiler", "heat-exchanger")
end
if mods["bobpower"] and mods["5dim_energy"] then
    follow_vanilla_group("electric-pole", "medium-electric-pole")
    follow_vanilla_group("electric-pole", "big-electric-pole")
    follow_vanilla_group("electric-pole", "substation")
end
-- Con Space Age, 5dim_transport y Bob's Logistics usan el mismo nombre
-- "logistics-4" y gana la de 5dim_transport (carga despues). Bob's sustituye en
-- todo el arbol "turbo-transport-belt" por "logistics-4", y la nuestra, que
-- dependia de la turbo, acaba dependiendo de si misma. Se quita ese requisito y
-- se hereda en su lugar lo que pedia la tecnologia turbo, que Bob's oculta.
if mods["boblogistics"] and mods["5dim_transport"] and mods["space-age"] then
    local technologies = data.raw.technology
    local turbo = technologies["turbo-transport-belt"]
    for name, tech in pairs(technologies) do
        if string.sub(name, 1, 10) == "logistics-" and tech.prerequisites then
            local prerequisites = {}
            local hadSelf = false
            for _, prerequisite in ipairs(tech.prerequisites) do
                if prerequisite == name then
                    hadSelf = true
                else
                    table.insert(prerequisites, prerequisite)
                end
            end
            if hadSelf and turbo and turbo.prerequisites then
                for _, inherited in ipairs(turbo.prerequisites) do
                    local present = inherited == name
                    for _, prerequisite in ipairs(prerequisites) do
                        if prerequisite == inherited then
                            present = true
                        end
                    end
                    if not present then
                        table.insert(prerequisites, inherited)
                    end
                end
            end
            tech.prerequisites = prerequisites
        end
    end
end
-- 5Dim y Bob's usan los mismos nombres para algunas tecnologias por tier. La que
-- carga despues sustituye a la otra y las recetas que desbloqueaba la perdida
-- se quedan sin forma de investigarse. Cada receta huerfana vuelve a la
-- tecnologia que sobrevive con ese nombre.
local function unlocked_recipes()
    local unlocked = {}
    for _, tech in pairs(data.raw.technology) do
        for _, effect in pairs(tech.effects or {}) do
            if effect.type == "unlock-recipe" then
                unlocked[effect.recipe] = true
            end
        end
    end
    return unlocked
end

local function restore_orphan_unlocks(shared)
    local unlocked = unlocked_recipes()
    for techName, recipeNames in pairs(shared) do
        local tech = data.raw.technology[techName]
        if tech then
            for _, recipeName in ipairs(recipeNames) do
                local recipe = data.raw.recipe[recipeName]
                if recipe and recipe.enabled == false and not unlocked[recipeName] then
                    tech.effects = tech.effects or {}
                    table.insert(tech.effects, { type = "unlock-recipe", recipe = recipeName })
                    unlocked[recipeName] = true
                end
            end
        end
    end
end

-- Las recetas que no existan (mod no instalado) se ignoran.
if mods["boblibrary"] then
    restore_orphan_unlocks({
        ["automation-4"] = { "5d-assembling-machine-04" },
        ["automation-5"] = { "5d-assembling-machine-05" },
        ["automation-6"] = { "5d-assembling-machine-06" },
        ["advanced-material-processing-3"] = { "5d-electric-furnace-02" },
        ["advanced-material-processing-4"] = { "5d-electric-furnace-03" },
        ["effect-transmission-2"] = { "5d-beacon-02" },
        ["effect-transmission-3"] = { "5d-beacon-03" },
        ["logistics-4"] = { "turbo-transport-belt", "turbo-underground-belt", "turbo-splitter" },
        ["logistics-5"] = { "bob-ultimate-transport-belt", "bob-ultimate-underground-belt", "bob-ultimate-splitter" },
    })
end
if mods["bobtech"] and mods["5dim_automation"] then
    local inputLab = "bob-advanced-logistic-science-pack"
    if data.raw.item[inputLab] then
        for name, lab in pairs(data.raw["lab"]) do
            if string.sub(name, 1, 7) == "5d-lab-" or string.sub(name, 1, 10) == "5d-biolab-" then
                local present = false
                for _, input in ipairs(lab.inputs) do
                    if input == inputLab then
                        present = true
                    end
                end
                if not present then
                    table.insert(lab.inputs, inputLab)
                end
            end
        end
    end
end

-- Transport drones
if mods["Transport_Drones"] and mods["5dim_transport"] then
    data.raw["pump"]["transport-depot-writer"].next_upgrade = nil
end

--Bio Industries
if mods["Bio_Industries"] and mods["5dim_decoration"] then
    data.raw.tree["5d-banner-1"].minable = { hardness = 0.2, mining_time = 0.5, result = "5d-banner-1" }
    data.raw.tree["5d-banner-2"].minable = { hardness = 0.2, mining_time = 0.5, result = "5d-banner-2" }
    data.raw.tree["5d-banner-3"].minable = { hardness = 0.2, mining_time = 0.5, result = "5d-banner-3" }
    data.raw.tree["5d-obelisk"].minable = { hardness = 0.2, mining_time = 0.5, result = "5d-obelisk" }
    data.raw.tree["5d-statue"].minable = { hardness = 0.2, mining_time = 0.5, result = "5d-statue" }
end

-- ModSmash
if mods["modmashsplinterlogistics"] and mods["5dim_transport"] then
    -- Logistics 4
    table.insert(data.raw.technology["logistics-4"].effects, { type = "unlock-recipe", recipe = "5d-inserter-04" })
    table.insert(data.raw.technology["logistics-4"].effects, { type = "unlock-recipe", recipe = "5d-filter-inserter-04" })
    table.insert(data.raw.technology["logistics-4"].effects, { type = "unlock-recipe", recipe = "5d-transport-belt-04" })
    table.insert(
        data.raw.technology["logistics-4"].effects,
        { type = "unlock-recipe", recipe = "5d-underground-belt-04" }
    )
    table.insert(
        data.raw.technology["logistics-4"].effects,
        { type = "unlock-recipe", recipe = "5d-underground-belt-30-04" }
    )
    table.insert(
        data.raw.technology["logistics-4"].effects,
        { type = "unlock-recipe", recipe = "5d-underground-belt-50-04" }
    )
    table.insert(data.raw.technology["logistics-4"].effects, { type = "unlock-recipe", recipe = "5d-splitter-04" })
    table.insert(data.raw.technology["logistics-4"].effects, { type = "unlock-recipe", recipe = "5d-loader-04" })

    -- Logistics 5
    table.insert(data.raw.technology["logistics-5"].effects, { type = "unlock-recipe", recipe = "5d-inserter-05" })
    table.insert(data.raw.technology["logistics-5"].effects, { type = "unlock-recipe", recipe = "5d-filter-inserter-05" })
    table.insert(data.raw.technology["logistics-5"].effects, { type = "unlock-recipe", recipe = "5d-transport-belt-05" })
    table.insert(
        data.raw.technology["logistics-5"].effects,
        { type = "unlock-recipe", recipe = "5d-underground-belt-05" }
    )
    table.insert(
        data.raw.technology["logistics-5"].effects,
        { type = "unlock-recipe", recipe = "5d-underground-belt-30-05" }
    )
    table.insert(
        data.raw.technology["logistics-5"].effects,
        { type = "unlock-recipe", recipe = "5d-underground-belt-50-05" }
    )
    table.insert(data.raw.technology["logistics-5"].effects, { type = "unlock-recipe", recipe = "5d-splitter-05" })
    table.insert(data.raw.technology["logistics-5"].effects, { type = "unlock-recipe", recipe = "5d-loader-05" })
end

-- ModSmash
if mods["modmashsplinterassembling"] and mods["5dim_automation"] then
    -- Automation 4
    table.insert(
        data.raw.technology["automation-4"].effects,
        { type = "unlock-recipe", recipe = "5d-assembling-machine-04" }
    )

    -- Automation 5
    table.insert(
        data.raw.technology["automation-5"].effects,
        { type = "unlock-recipe", recipe = "5d-assembling-machine-05" }
    )
end
