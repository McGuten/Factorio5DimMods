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
-- Solo las tuberias vanilla y las 5d: las de otros mods (las submarinas de
-- underwater-pipes, por ejemplo) traen su propia colision y no se tocan.
if mods["Krastorio2"] or mods["Krastorio2-spaced-out"] then
    for _, pipeType in ipairs({ "pipe", "pipe-to-ground" }) do
        for name, pipe in pairs(data.raw[pipeType]) do
            if name == pipeType or string.sub(name, 1, 3) == "5d-" then
                pipe.collision_mask = { layers = { item = true, object = true, water_tile = true } }
            end
        end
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
