-- Otros mods pueden quitar un objeto vanilla o cambiarle el tipo (los mods de
-- lanzaminas convierten la mina terrestre en municion). proto() lo busca con el
-- mismo nombre entre todos los tipos de objeto, y si no existe devuelve una tabla
-- descartable: la ordenacion de ese objeto se omite en vez de romper la carga.
local ITEM_TYPES = {
    "item", "ammo", "armor", "blueprint", "blueprint-book", "capsule", "copy-paste-tool",
    "deconstruction-item", "gun", "item-with-entity-data", "item-with-inventory",
    "item-with-label", "item-with-tags", "module", "rail-planner", "repair-tool",
    "selection-tool", "space-platform-starter-pack", "spidertron-remote", "tool", "upgrade-item"
}
local IS_ITEM_TYPE = {}
for _, typeName in ipairs(ITEM_TYPES) do
    IS_ITEM_TYPE[typeName] = true
end

local function proto(typeName, name)
    local found = data.raw[typeName] and data.raw[typeName][name]
    if found then
        return found
    end
    if IS_ITEM_TYPE[typeName] then
        for _, otherType in ipairs(ITEM_TYPES) do
            found = data.raw[otherType] and data.raw[otherType][name]
            if found then
                return found
            end
        end
    end
    return {}
end

--Armor
proto("armor", "light-armor").subgroup = "armor-armor"
proto("armor", "light-armor").order = "a"
proto("armor", "heavy-armor").subgroup = "armor-armor"
proto("armor", "heavy-armor").order = "b"
proto("armor", "modular-armor").subgroup = "armor-armor"
proto("armor", "modular-armor").order = "c"
proto("armor", "power-armor").subgroup = "armor-power-armor"
proto("armor", "power-armor").order = "a"
proto("armor", "power-armor-mk2").subgroup = "armor-power-armor"
proto("armor", "power-armor-mk2").order = "b"
proto("item", "solar-panel-equipment").subgroup = "armor-solar"
proto("item", "solar-panel-equipment").order = "a"
proto("item", "fission-reactor-equipment").subgroup = "armor-fission-reactor"
proto("item", "fission-reactor-equipment").order = "a"
proto("item", "battery-equipment").subgroup = "armor-battery"
proto("item", "battery-equipment").order = "a"
proto("item", "battery-mk2-equipment").subgroup = "armor-battery"
proto("item", "battery-mk2-equipment").order = "b"
proto("item", "exoskeleton-equipment").subgroup = "armor-exoskeleton"
proto("item", "exoskeleton-equipment").order = "a"
proto("item", "personal-roboport-equipment").subgroup = "armor-roboport"
proto("item", "personal-roboport-equipment").order = "a"
proto("item", "personal-roboport-mk2-equipment").subgroup = "armor-roboport"
proto("item", "personal-roboport-mk2-equipment").order = "b"
proto("item", "night-vision-equipment").subgroup = "armor-util"
proto("item", "night-vision-equipment").order = "d"
proto("item", "belt-immunity-equipment").subgroup = "armor-util"
proto("item", "belt-immunity-equipment").order = "a"
proto("item", "energy-shield-equipment").subgroup = "armor-shield"
proto("item", "energy-shield-equipment").order = "a"
proto("item", "energy-shield-mk2-equipment").subgroup = "armor-shield"
proto("item", "energy-shield-mk2-equipment").order = "b"
proto("item", "personal-laser-defense-equipment").subgroup = "armor-laser"
proto("item", "personal-laser-defense-equipment").order = "a"
proto("item", "discharge-defense-equipment").subgroup = "armor-util"
proto("item", "discharge-defense-equipment").order = "b"
proto("capsule", "discharge-defense-remote").subgroup = "armor-util"
proto("capsule", "discharge-defense-remote").order = "c"

if mods["space-age"] then
    proto("armor", "mech-armor").subgroup = "armor-mech-armor"
    proto("armor", "mech-armor").order = "a"
    proto("item", "battery-mk3-equipment").subgroup = "armor-battery"
    proto("item", "battery-mk3-equipment").order = "c"
    proto("item", "fusion-reactor-equipment").subgroup = "armor-reactor"
    proto("item", "fusion-reactor-equipment").order = "a"
    proto("item", "toolbelt-equipment").subgroup = "armor-util"
    proto("item", "toolbelt-equipment").order = "d"
end

-- Automatization
proto("item", "inserter").subgroup = "transport-inserter"
proto("item", "inserter").order = "a"
proto("item", "long-handed-inserter").subgroup = "transport-misc"
proto("item", "long-handed-inserter").order = "b"
proto("item", "fast-inserter").subgroup = "transport-inserter"
proto("item", "fast-inserter").order = "b"
proto("item", "burner-inserter").subgroup = "transport-misc"
proto("item", "burner-inserter").order = "a"
proto("item", "bulk-inserter").subgroup = "transport-bulk-inserter"
proto("item", "bulk-inserter").order = "a"
proto("item", "assembling-machine-1").subgroup = "assembling-machine"
proto("item", "assembling-machine-1").order = "a"
proto("item", "assembling-machine-2").subgroup = "assembling-machine"
proto("item", "assembling-machine-2").order = "b"
proto("item", "assembling-machine-3").subgroup = "assembling-machine"
proto("item", "assembling-machine-3").order = "c"

if mods["space-age"] then
    proto("item", "stack-inserter").subgroup = "transport-stack-inserter"
    proto("item", "stack-inserter").order = "a"
end

--Defense
proto("item", "laser-turret").subgroup = "defense-laser-turret"
proto("item", "laser-turret").order = "a"
proto("item", "gun-turret").subgroup = "defense-gun-turret"
proto("item", "gun-turret").order = "a"
proto("item", "flamethrower-turret").subgroup = "defense-flame"
proto("item", "flamethrower-turret").order = "a"
proto("item", "artillery-turret").subgroup = "defense-artillery"
proto("item", "artillery-turret").order = "a"
proto("ammo", "artillery-shell").subgroup = "defense-ammo-artillery"
proto("ammo", "artillery-shell").order = "a"
proto("capsule", "artillery-targeting-remote").subgroup = "defense-artillery"
proto("capsule", "artillery-targeting-remote").order = "z"
proto("item", "stone-wall").subgroup = "defense-wall"
proto("item", "stone-wall").order = "a"
proto("item", "gate").subgroup = "defense-gate"
proto("item", "gate").order = "a"
proto("item", "radar").subgroup = "defense-radar"
proto("item", "radar").order = "a"

if mods["space-age"] then
    proto("item", "tesla-turret").subgroup = "turrets-tesla-sa"
    proto("item", "tesla-turret").order = "a"
    proto("item", "railgun-turret").subgroup = "turrets-railgun"
    proto("item", "railgun-turret").order = "a"
    proto("item", "rocket-turret").subgroup = "turrets-rocket"
    proto("item", "rocket-turret").order = "a"
end

--Decoration
proto("item", "stone-brick").subgroup = "decoration-floor"
proto("item", "stone-brick").order = "a-a"
proto("item", "concrete").subgroup = "decoration-floor"
proto("item", "concrete").order = "a-b"
proto("item", "refined-concrete").subgroup = "decoration-floor"
proto("item", "refined-concrete").order = "a-ba"
proto("item", "hazard-concrete").subgroup = "decoration-floor"
proto("item", "hazard-concrete").order = "a-bb"
proto("item", "refined-hazard-concrete").subgroup = "decoration-floor"
proto("item", "refined-hazard-concrete").order = "a-bc"
proto("capsule", "cliff-explosives").subgroup = "decoration-floor"
proto("capsule", "cliff-explosives").order = "a-aa"
proto("item", "landfill").subgroup = "decoration-landfill"
proto("item", "landfill").order = "a"

if mods["space-age"] then
    proto("item", "artificial-yumako-soil").subgroup = "decoration-landfill"
    proto("item", "artificial-yumako-soil").order = "b"
    proto("item", "overgrowth-yumako-soil").subgroup = "decoration-landfill"
    proto("item", "overgrowth-yumako-soil").order = "c"
    proto("item", "artificial-jellynut-soil").subgroup = "decoration-landfill"
    proto("item", "artificial-jellynut-soil").order = "d"
    proto("item", "overgrowth-jellynut-soil").subgroup = "decoration-landfill"
    proto("item", "overgrowth-jellynut-soil").order = "e"
    proto("item", "ice-platform").subgroup = "decoration-landfill"
    proto("item", "ice-platform").order = "f"
    proto("item", "foundation").subgroup = "decoration-landfill"
    proto("item", "foundation").order = "g"
end

--Equipment
proto("gun", "flamethrower").subgroup = "equipment-flame"
proto("gun", "flamethrower").order = "a"
proto("item", "land-mine").subgroup = "defense-land-mine"
proto("item", "land-mine").order = "a"
proto("gun", "rocket-launcher").subgroup = "equipment-rocket"
proto("gun", "rocket-launcher").order = "a"
proto("gun", "shotgun").subgroup = "equipment-shotgun"
proto("gun", "shotgun").order = "a"
proto("gun", "combat-shotgun").subgroup = "equipment-shotgun"
proto("gun", "combat-shotgun").order = "b"
proto("gun", "submachine-gun").subgroup = "equipment-bullet"
proto("gun", "submachine-gun").order = "b"
proto("gun", "pistol").subgroup = "equipment-bullet"
proto("gun", "pistol").order = "a"
if data.raw.gun["5d-sniper-rifle"] then
    proto("gun", "5d-sniper-rifle").subgroup = "equipment-sniper"
    proto("gun", "5d-sniper-rifle").order = "a"
end
proto("ammo", "piercing-rounds-magazine").subgroup = "equipment-bullet"
proto("ammo", "piercing-rounds-magazine").order = "e"
proto("ammo", "firearm-magazine").subgroup = "equipment-bullet"
proto("ammo", "firearm-magazine").order = "d"
proto("ammo", "flamethrower-ammo").subgroup = "equipment-flame"
proto("ammo", "flamethrower-ammo").order = "b"
proto("ammo", "explosive-rocket").subgroup = "equipment-rocket"
proto("ammo", "explosive-rocket").order = "c"
proto("ammo", "rocket").subgroup = "equipment-rocket"
proto("ammo", "rocket").order = "b"
proto("ammo", "piercing-shotgun-shell").subgroup = "equipment-shotgun"
proto("ammo", "piercing-shotgun-shell").order = "d"
proto("ammo", "shotgun-shell").subgroup = "equipment-shotgun"
proto("ammo", "shotgun-shell").order = "c"
if data.raw.ammo["5d-tungsten-shotgun-shell"] then
    proto("ammo", "5d-tungsten-shotgun-shell").subgroup = "equipment-shotgun"
    proto("ammo", "5d-tungsten-shotgun-shell").order = "e"
end
if data.raw.ammo["5d-uranium-shotgun-shell"] then
    proto("ammo", "5d-uranium-shotgun-shell").subgroup = "equipment-shotgun"
    proto("ammo", "5d-uranium-shotgun-shell").order = "f"
end
if data.raw.ammo["5d-uranium-tungsten-shotgun-shell"] then
    proto("ammo", "5d-uranium-tungsten-shotgun-shell").subgroup = "equipment-shotgun"
    proto("ammo", "5d-uranium-tungsten-shotgun-shell").order = "g"
end
proto("capsule", "grenade").subgroup = "equipment-grenade"
proto("capsule", "grenade").order = "a"
proto("capsule", "cluster-grenade").subgroup = "equipment-cluster-grenade"
proto("capsule", "cluster-grenade").order = "a"
proto("capsule", "poison-capsule").subgroup = "equipment-poison-capsule"
proto("capsule", "poison-capsule").order = "a"
proto("capsule", "slowdown-capsule").subgroup = "equipment-slowdown-capsule"
proto("capsule", "slowdown-capsule").order = "a"
proto("capsule", "defender-capsule").subgroup = "equipment-defender"
proto("capsule", "defender-capsule").order = "a"
proto("capsule", "distractor-capsule").subgroup = "equipment-distractor"
proto("capsule", "distractor-capsule").order = "a"
proto("capsule", "destroyer-capsule").subgroup = "equipment-destroyer"
proto("capsule", "destroyer-capsule").order = "a"
if data.raw.ammo["5d-tungsten-rifle-magazine"] then
    proto("ammo", "5d-tungsten-rifle-magazine").subgroup = "equipment-bullet"
    proto("ammo", "5d-tungsten-rifle-magazine").order = "f"
end
proto("ammo", "uranium-rounds-magazine").subgroup = "equipment-bullet"
proto("ammo", "uranium-rounds-magazine").order = "g"
if data.raw.ammo["5d-uranium-tungsten-rifle-magazine"] then
    proto("ammo", "5d-uranium-tungsten-rifle-magazine").subgroup = "equipment-bullet"
    proto("ammo", "5d-uranium-tungsten-rifle-magazine").order = "h"
end
if data.raw.ammo["5d-sniper-magazine"] then
    proto("ammo", "5d-sniper-magazine").subgroup = "equipment-sniper"
    proto("ammo", "5d-sniper-magazine").order = "b"
end
if data.raw.ammo["5d-piercing-sniper-magazine"] then
    proto("ammo", "5d-piercing-sniper-magazine").subgroup = "equipment-sniper"
    proto("ammo", "5d-piercing-sniper-magazine").order = "c"
end
if data.raw.ammo["5d-tungsten-sniper-magazine"] then
    proto("ammo", "5d-tungsten-sniper-magazine").subgroup = "equipment-sniper"
    proto("ammo", "5d-tungsten-sniper-magazine").order = "d"
end
if data.raw.ammo["5d-uranium-sniper-magazine"] then
    proto("ammo", "5d-uranium-sniper-magazine").subgroup = "equipment-sniper"
    proto("ammo", "5d-uranium-sniper-magazine").order = "e"
end
if data.raw.ammo["5d-uranium-tungsten-sniper-magazine"] then
    proto("ammo", "5d-uranium-tungsten-sniper-magazine").subgroup = "equipment-sniper"
    proto("ammo", "5d-uranium-tungsten-sniper-magazine").order = "f"
end
if data.raw.recipe["pistol"] then
    proto("recipe", "pistol").subgroup = "equipment-bullet"
    proto("recipe", "pistol").order = "a"
end
if data.raw.recipe["submachine-gun"] then
    proto("recipe", "submachine-gun").subgroup = "equipment-bullet"
    proto("recipe", "submachine-gun").order = "b"
end
if data.raw.recipe["5d-sniper-rifle"] then
    proto("recipe", "5d-sniper-rifle").subgroup = "equipment-sniper"
    proto("recipe", "5d-sniper-rifle").order = "a"
end
if data.raw.recipe["firearm-magazine"] then
    proto("recipe", "firearm-magazine").subgroup = "equipment-bullet"
    proto("recipe", "firearm-magazine").order = "d"
end
if data.raw.recipe["piercing-rounds-magazine"] then
    proto("recipe", "piercing-rounds-magazine").subgroup = "equipment-bullet"
    proto("recipe", "piercing-rounds-magazine").order = "e"
end
if data.raw.recipe["5d-tungsten-rifle-magazine"] then
    proto("recipe", "5d-tungsten-rifle-magazine").subgroup = "equipment-bullet"
    proto("recipe", "5d-tungsten-rifle-magazine").order = "f"
end
if data.raw.recipe["uranium-rounds-magazine"] then
    proto("recipe", "uranium-rounds-magazine").subgroup = "equipment-bullet"
    proto("recipe", "uranium-rounds-magazine").order = "g"
end
if data.raw.recipe["5d-uranium-tungsten-rifle-magazine"] then
    proto("recipe", "5d-uranium-tungsten-rifle-magazine").subgroup = "equipment-bullet"
    proto("recipe", "5d-uranium-tungsten-rifle-magazine").order = "h"
end
if data.raw.recipe["5d-sniper-magazine"] then
    proto("recipe", "5d-sniper-magazine").subgroup = "equipment-sniper"
    proto("recipe", "5d-sniper-magazine").order = "b"
end
if data.raw.recipe["5d-piercing-sniper-magazine"] then
    proto("recipe", "5d-piercing-sniper-magazine").subgroup = "equipment-sniper"
    proto("recipe", "5d-piercing-sniper-magazine").order = "c"
end
if data.raw.recipe["5d-tungsten-sniper-magazine"] then
    proto("recipe", "5d-tungsten-sniper-magazine").subgroup = "equipment-sniper"
    proto("recipe", "5d-tungsten-sniper-magazine").order = "d"
end
if data.raw.recipe["5d-tungsten-shotgun-shell"] then
    proto("recipe", "5d-tungsten-shotgun-shell").subgroup = "equipment-shotgun"
    proto("recipe", "5d-tungsten-shotgun-shell").order = "e"
end
if data.raw.recipe["5d-uranium-sniper-magazine"] then
    proto("recipe", "5d-uranium-sniper-magazine").subgroup = "equipment-sniper"
    proto("recipe", "5d-uranium-sniper-magazine").order = "e"
end
if data.raw.recipe["5d-uranium-shotgun-shell"] then
    proto("recipe", "5d-uranium-shotgun-shell").subgroup = "equipment-shotgun"
    proto("recipe", "5d-uranium-shotgun-shell").order = "f"
end
if data.raw.recipe["5d-uranium-tungsten-sniper-magazine"] then
    proto("recipe", "5d-uranium-tungsten-sniper-magazine").subgroup = "equipment-sniper"
    proto("recipe", "5d-uranium-tungsten-sniper-magazine").order = "f"
end
if data.raw.recipe["5d-uranium-tungsten-shotgun-shell"] then
    proto("recipe", "5d-uranium-tungsten-shotgun-shell").subgroup = "equipment-shotgun"
    proto("recipe", "5d-uranium-tungsten-shotgun-shell").order = "g"
end
proto("ammo", "atomic-bomb").subgroup = "equipment-rocket"
proto("ammo", "atomic-bomb").order = "d"

if mods["space-age"] then
    proto("gun", "railgun").subgroup = "equipment-railgun"
    proto("gun", "railgun").order = "a"
    proto("ammo", "railgun-ammo").subgroup = "equipment-railgun"
    proto("ammo", "railgun-ammo").order = "b"
    proto("gun", "teslagun").subgroup = "equipment-teslagun"
    proto("gun", "teslagun").order = "a"
    proto("ammo", "tesla-ammo").subgroup = "equipment-teslagun"
    proto("ammo", "tesla-ammo").order = "b"
    proto("ammo", "capture-robot-rocket").subgroup = "equipment-rocket"
    proto("ammo", "capture-robot-rocket").order = "e"
end

--Energy
proto("item", "big-electric-pole").subgroup = "energy-big"
proto("item", "big-electric-pole").order = "a"
proto("item", "medium-electric-pole").subgroup = "energy-medium"
proto("item", "medium-electric-pole").order = "a"
proto("item", "small-electric-pole").subgroup = "energy-pole"
proto("item", "small-electric-pole").order = "a"
proto("item", "solar-panel").subgroup = "energy-solar-panel"
proto("item", "solar-panel").order = "a"
proto("item", "accumulator").subgroup = "energy-accumulator"
proto("item", "accumulator").order = "a"
proto("item", "boiler").subgroup = "energy-boiler"
proto("item", "boiler").order = "a"
proto("item", "steam-engine").subgroup = "energy-engine-1"
proto("item", "steam-engine").order = "a"
proto("item", "small-lamp").subgroup = "energy-lamp"
proto("item", "small-lamp").order = "a"
proto("item", "offshore-pump").subgroup = "liquid-offshore-pump"
proto("item", "offshore-pump").order = "a"
proto("item", "pump").subgroup = "liquid-small-pump"
proto("item", "pump").order = "a"
proto("item", "substation").subgroup = "energy-substation"
proto("item", "substation").order = "a"

--Intermediate
proto("item", "iron-stick").subgroup = "intermediate-misc"
proto("item", "iron-stick").order = "a"
proto("item", "engine-unit").subgroup = "intermediate-misc"
proto("item", "engine-unit").order = "b"
proto("item", "electric-engine-unit").subgroup = "intermediate-misc"
proto("item", "electric-engine-unit").order = "c"
proto("item", "explosives").subgroup = "intermediate-misc"
proto("item", "explosives").order = "f"
proto("item", "battery").subgroup = "intermediate-misc"
proto("item", "battery").order = "e"
proto("item", "flying-robot-frame").subgroup = "intermediate-misc"
proto("item", "flying-robot-frame").order = "d"
-- Science packs are type "item" in Factorio 2.x (the "tool" type no longer exists)
proto("item", "automation-science-pack").subgroup = "intermediate-lab"
proto("item", "logistic-science-pack").subgroup = "intermediate-lab"
proto("item", "chemical-science-pack").subgroup = "intermediate-lab"
proto("item", "military-science-pack").subgroup = "intermediate-lab"
proto("item", "production-science-pack").subgroup = "intermediate-lab"
proto("item", "utility-science-pack").subgroup = "intermediate-lab"
proto("item", "space-science-pack").subgroup = "intermediate-lab"
proto("item", "electronic-circuit").subgroup = "intermediate-chip"
proto("item", "electronic-circuit").order = "a"
proto("item", "advanced-circuit").subgroup = "intermediate-chip"
proto("item", "advanced-circuit").order = "b"
proto("item", "processing-unit").subgroup = "intermediate-chip"
proto("item", "processing-unit").order = "c"
proto("item", "copper-cable").subgroup = "intermediate-gear"
proto("item", "copper-cable").order = "a"
proto("item", "iron-gear-wheel").subgroup = "intermediate-gear"
proto("item", "iron-gear-wheel").order = "b"
proto("item", "low-density-structure").subgroup = "intermediate-silo"
proto("item", "low-density-structure").order = "y"
proto("item", "rocket-fuel").subgroup = "intermediate-silo"
proto("item", "rocket-fuel").order = "x"
proto("item", "rocket-part").subgroup = "intermediate-silo"
proto("item", "rocket-part").order = "z"
-- Space Age: the rocket silo family moves to the orbit group, in its own
-- "orbit-silo" subgroup (above the cargo bay). Without Space Age it stays in
-- intermediate-silo next to the rocket components.
if mods["space-age"] then
    proto("item", "rocket-silo").subgroup = "orbit-silo"
    proto("item", "rocket-silo").order = "a"
else
    proto("item", "rocket-silo").subgroup = "intermediate-silo"
    proto("item", "rocket-silo").order = "a"
end
-- Space Age removes the satellite item, so only sort it when it exists.
if data.raw.item["satellite"] then
    proto("item", "satellite").subgroup = "intermediate-silo"
    proto("item", "satellite").order = "y"
end

if mods["space-age"] then
    proto("item", "cargo-landing-pad").subgroup = "orbit-landing-pad"
    proto("item", "cargo-landing-pad").order = "a"
end

if mods["space-age"] then
    proto("item", "metallurgic-science-pack").subgroup = "intermediate-lab-space"
    proto("item", "electromagnetic-science-pack").subgroup = "intermediate-lab-space"
    proto("item", "agricultural-science-pack").subgroup = "intermediate-lab-space"
    proto("item", "cryogenic-science-pack").subgroup = "intermediate-lab-space"
    proto("item", "promethium-science-pack").subgroup = "intermediate-lab-space"
    proto("recipe", "agricultural-science-pack").subgroup = "intermediate-lab-space"
end

--Liquids
proto("item", "chemical-plant").subgroup = "liquid-plant"
proto("item", "chemical-plant").order = "a"
proto("item", "oil-refinery").subgroup = "liquid-refinery"
proto("item", "oil-refinery").order = "a"
proto("item", "pumpjack").subgroup = "liquid-pump"
proto("item", "pumpjack").order = "a"
proto("item", "storage-tank").subgroup = "liquid-store"
proto("item", "storage-tank").order = "a"
proto("recipe", "sulfuric-acid").subgroup = "liquid-recipe"
proto("recipe", "basic-oil-processing").subgroup = "liquid-recipe"
proto("recipe", "advanced-oil-processing").subgroup = "liquid-recipe"
proto("recipe", "heavy-oil-cracking").subgroup = "liquid-recipe"
proto("recipe", "light-oil-cracking").subgroup = "liquid-recipe"
proto("recipe", "sulfuric-acid").subgroup = "liquid-recipe"
proto("recipe", "solid-fuel-from-light-oil").subgroup = "liquid-recipe"
proto("recipe", "solid-fuel-from-petroleum-gas").subgroup = "liquid-recipe"
proto("recipe", "solid-fuel-from-heavy-oil").subgroup = "liquid-recipe"
proto("recipe", "lubricant").subgroup = "liquid-recipe"
proto("recipe", "coal-liquefaction").subgroup = "liquid-recipe"
proto("recipe", "barrel").subgroup = "liquid-item"
proto("item", "barrel").subgroup = "liquid-item"

-- Barreling
for _, fluid in pairs(data.raw.fluid) do
    local barrel = fluid.name .. "-barrel"
    local fill = fluid.name .. "-barrel"
    local empty = "empty-" .. fluid.name .. "-barrel"
    if data.raw.item[barrel] then
        data.raw.item[barrel].subgroup = "liquid-item"
    end
    if data.raw.recipe[fill] then
        data.raw.recipe[fill].subgroup = "liquid-fill"
    end
    if data.raw.recipe[empty] then
        data.raw.recipe[empty].subgroup = "liquid-empty"
    end
end


if mods["space-age"] then
    proto("recipe", "simple-coal-liquefaction").subgroup = "liquid-recipe"
    proto("recipe", "acid-neutralisation").subgroup = "liquid-recipe"
    proto("recipe", "steam-condensation").subgroup = "liquid-recipe"
    proto("recipe", "ice-melting").subgroup = "liquid-recipe"
end

--Logistic
proto("item", "logistic-robot").subgroup = "logistic-robot"
proto("item", "logistic-robot").order = "a"
proto("item", "construction-robot").subgroup = "logistic-robot-c"
proto("item", "construction-robot").order = "a"
proto("item", "roboport").subgroup = "logistic-roboport"
proto("item", "roboport").order = "a"
proto("item", "passive-provider-chest").subgroup = "logistic-pasive"
proto("item", "passive-provider-chest").order = "a"
proto("item", "buffer-chest").subgroup = "logistic-buffer"
proto("item", "buffer-chest").order = "a"
proto("item", "active-provider-chest").subgroup = "logistic-active"
proto("item", "active-provider-chest").order = "a"
proto("item", "storage-chest").subgroup = "logistic-storage"
proto("item", "storage-chest").order = "a"
proto("item", "requester-chest").subgroup = "logistic-requester"
proto("item", "requester-chest").order = "a"
proto("item", "red-wire").subgroup = "logistic-wire"
proto("item", "red-wire").order = "b"
proto("item", "green-wire").subgroup = "logistic-wire"
proto("item", "green-wire").order = "c"
proto("item", "beacon").subgroup = "beacon"
proto("item", "beacon").order = "a"
proto("item", "arithmetic-combinator").subgroup = "logistic-comb"
proto("item", "arithmetic-combinator").order = "a"
proto("item", "decider-combinator").subgroup = "logistic-comb"
proto("item", "decider-combinator").order = "b"
proto("item", "constant-combinator").subgroup = "logistic-comb"
proto("item", "constant-combinator").order = "c"
proto("item", "selector-combinator").subgroup = "logistic-comb"
proto("item", "selector-combinator").order = "d"
proto("item", "display-panel").subgroup = "logistic-comb"
proto("item", "display-panel").order = "e"
proto("upgrade-item", "upgrade-planner").subgroup = "logistic-plan"
proto("upgrade-item", "upgrade-planner").order = "c"
proto("deconstruction-item", "deconstruction-planner").subgroup = "logistic-plan"
proto("deconstruction-item", "deconstruction-planner").order = "c"
proto("blueprint", "blueprint").subgroup = "logistic-plan"
proto("blueprint", "blueprint").order = "b"
proto("blueprint-book", "blueprint-book").subgroup = "logistic-plan"
proto("blueprint-book", "blueprint-book").order = "a"
proto("item", "power-switch").subgroup = "logistic-comb"
proto("item", "power-switch").order = "d"
proto("item", "programmable-speaker").subgroup = "logistic-comb"
proto("item", "programmable-speaker").order = "d"

--Mining
proto("item", "electric-mining-drill").subgroup = "mining-speed"
proto("item", "electric-mining-drill").order = "a"
proto("item", "burner-mining-drill").subgroup = "mining-range"
proto("item", "burner-mining-drill").order = "a"
proto("repair-tool", "repair-pack").subgroup = "repair"
proto("repair-tool", "repair-pack").order = "a"
proto("item", "lab").subgroup = "lab"
proto("item", "lab").order = "a"

if mods["quality"] and not mods["space-age"] then
    proto("item", "recycler").subgroup = "mining-recycler"
    proto("item", "recycler").order = "a"
end
if mods["space-age"] then
    proto("item", "recycler").subgroup = "fulgora-recycler"
    proto("item", "recycler").order = "a"
    proto("item", "biolab").subgroup = "biolab"
    proto("item", "biolab").order = "a"
end

--Module
proto("module", "speed-module").subgroup = "speed"
proto("module", "speed-module").order = "a"
proto("module", "speed-module-2").subgroup = "speed"
proto("module", "speed-module-2").order = "b"
proto("module", "speed-module-3").subgroup = "speed"
proto("module", "speed-module-3").order = "c"
proto("module", "productivity-module").subgroup = "productivity"
proto("module", "productivity-module").order = "a"
proto("module", "productivity-module-2").subgroup = "productivity"
proto("module", "productivity-module-2").order = "b"
proto("module", "productivity-module-3").subgroup = "productivity"
proto("module", "productivity-module-3").order = "c"
proto("module", "efficiency-module").subgroup = "efficiency"
proto("module", "efficiency-module").order = "a"
proto("module", "efficiency-module-2").subgroup = "efficiency"
proto("module", "efficiency-module-2").order = "b"
proto("module", "efficiency-module-3").subgroup = "efficiency"
proto("module", "efficiency-module-3").order = "c"

if mods["quality"] then
    proto("module", "quality-module").subgroup = "quality"
    proto("module", "quality-module").order = "a"
    proto("module", "quality-module-2").subgroup = "quality"
    proto("module", "quality-module-2").order = "b"
    proto("module", "quality-module-3").subgroup = "quality"
    proto("module", "quality-module-3").order = "c"
end

--Resources
proto("item", "stone-furnace").subgroup = "furnace-coal"
proto("item", "stone-furnace").order = "a"
proto("item", "steel-furnace").subgroup = "furnace-coal"
proto("item", "steel-furnace").order = "b"
proto("item", "electric-furnace").subgroup = "furnace-electric"
proto("item", "electric-furnace").order = "a"

--Plates
proto("item", "iron-plate").subgroup = "plates-plates"
proto("item", "iron-plate").order = "aa"
proto("item", "copper-plate").subgroup = "plates-plates"
proto("item", "copper-plate").order = "ab"
proto("item", "uranium-235").subgroup = "plates-plates"
proto("item", "uranium-235").order = "y"
proto("item", "uranium-238").subgroup = "plates-plates"
proto("item", "uranium-238").order = "z"
proto("item", "steel-plate").subgroup = "plates-misc"
proto("item", "steel-plate").order = "a"
proto("item", "sulfur").subgroup = "plates-misc"
proto("item", "sulfur").order = "c"
proto("item", "plastic-bar").subgroup = "plates-misc"
proto("item", "plastic-bar").order = "b"
proto("item", "wood").subgroup = "plates-misc"
proto("item", "coal").subgroup = "plates-fuel"
proto("item", "coal").order = "b"
proto("item", "solid-fuel").subgroup = "plates-fuel"
proto("item", "solid-fuel").order = "c"
proto("item", "nuclear-fuel").subgroup = "plates-fuel"
proto("item", "nuclear-fuel").order = "d"
proto("recipe", "nuclear-fuel").subgroup = "plates-fuel"
proto("recipe", "nuclear-fuel").order = "d"
proto("item", "iron-ore").subgroup = "plates-ore"
proto("item", "iron-ore").order = "a"
proto("item", "copper-ore").subgroup = "plates-ore"
proto("item", "copper-ore").order = "b"
proto("item", "stone").subgroup = "plates-ore"
proto("item", "stone").order = "c"
proto("item", "uranium-ore").subgroup = "plates-ore"
proto("item", "uranium-ore").order = "d"
proto("capsule", "raw-fish").subgroup = "plates-ore"
proto("capsule", "raw-fish").order = "e"

--Trains
proto("rail-planner", "rail").subgroup = "trains-rails"
proto("rail-planner", "rail").order = "a"
proto("item", "train-stop").subgroup = "trains-rails"
proto("item", "train-stop").order = "d"
proto("item", "rail-signal").subgroup = "trains-rails"
proto("item", "rail-signal").order = "e"
proto("item", "rail-chain-signal").subgroup = "trains-rails"
proto("item", "rail-chain-signal").order = "f"
proto("item-with-entity-data", "locomotive").subgroup = "trains-locomotive"
proto("item-with-entity-data", "locomotive").order = "a"
proto("item-with-entity-data", "cargo-wagon").subgroup = "trains-wagons"
proto("item-with-entity-data", "cargo-wagon").order = "a"
proto("item-with-entity-data", "fluid-wagon").subgroup = "trains-liquids"
proto("item-with-entity-data", "fluid-wagon").order = "a"
proto("item-with-entity-data", "artillery-wagon").subgroup = "trains-artillery"
proto("item-with-entity-data", "artillery-wagon").order = "a"

if mods["elevated-rails"] then
    proto("rail-planner", "rail-ramp").subgroup = "trains-rails"
    proto("rail-planner", "rail-ramp").order = "b"
    proto("item", "rail-support").subgroup = "trains-rails"
    proto("item", "rail-support").order = "c"
end

--Nuclear
proto("item", "steam-turbine").subgroup = "nuclear-turbine"
proto("item", "steam-turbine").order = "a"
proto("item", "heat-exchanger").subgroup = "nuclear-heat"
proto("item", "heat-exchanger").order = "a"
proto("item", "nuclear-reactor").subgroup = "nuclear-reactor"
proto("item", "nuclear-reactor").order = "a"
proto("item", "heat-pipe").subgroup = "nuclear-pipe"
proto("item", "heat-pipe").order = "a"
proto("item", "centrifuge").subgroup = "nuclear-centri"
proto("item", "centrifuge").order = "a"
proto("item", "uranium-fuel-cell").subgroup = "nuclear-item"
proto("item", "uranium-fuel-cell").order = "a"
proto("item", "depleted-uranium-fuel-cell").subgroup = "nuclear-item"
proto("item", "depleted-uranium-fuel-cell").order = "b"
proto("recipe", "uranium-processing").subgroup = "nuclear-recipe"
proto("recipe", "uranium-processing").order = "a"
proto("recipe", "uranium-fuel-cell").subgroup = "nuclear-recipe"
proto("recipe", "uranium-fuel-cell").order = "b"
proto("recipe", "nuclear-fuel-reprocessing").subgroup = "nuclear-recipe"
proto("recipe", "nuclear-fuel-reprocessing").order = "c"
proto("recipe", "kovarex-enrichment-process").subgroup = "nuclear-recipe"
proto("recipe", "kovarex-enrichment-process").order = "d"

if mods["space-age"] then
    proto("item", "fusion-reactor").subgroup = "space-fusion-reactor"
    proto("item", "fusion-reactor").order = "a"
    proto("item", "fusion-generator").subgroup = "space-fusion-generator"
    proto("item", "fusion-generator").order = "a"
end

--Transport
proto("item", "loader").subgroup = "transport-loader"
proto("item", "loader").order = "a"
proto("item", "fast-loader").subgroup = "transport-loader"
proto("item", "fast-loader").order = "b"
proto("item", "express-loader").subgroup = "transport-loader"
proto("item", "express-loader").order = "c"
proto("item", "splitter").subgroup = "transport-splitters"
proto("item", "splitter").order = "a"
proto("item", "fast-splitter").subgroup = "transport-splitters"
proto("item", "fast-splitter").order = "b"
proto("item", "express-splitter").subgroup = "transport-splitters"
proto("item", "express-splitter").order = "c"
proto("item", "transport-belt").subgroup = "transport-belt"
proto("item", "transport-belt").order = "a"
proto("item", "fast-transport-belt").subgroup = "transport-belt"
proto("item", "fast-transport-belt").order = "b"
proto("item", "express-transport-belt").subgroup = "transport-belt"
proto("item", "express-transport-belt").order = "c"
proto("item", "underground-belt").subgroup = "transport-ground"
proto("item", "underground-belt").order = "a"
proto("item", "fast-underground-belt").subgroup = "transport-ground"
proto("item", "fast-underground-belt").order = "b"
proto("item", "express-underground-belt").subgroup = "transport-ground"
proto("item", "express-underground-belt").order = "c"
proto("item", "pipe").subgroup = "transport-pipe"
proto("item", "pipe").order = "a"
proto("item", "pipe-to-ground").subgroup = "transport-pipe"
proto("item", "pipe-to-ground").order = "b"
proto("item", "wooden-chest").subgroup = "store-solid"
proto("item", "wooden-chest").order = "a"
proto("item", "iron-chest").subgroup = "store-solid"
proto("item", "iron-chest").order = "b"
proto("item", "steel-chest").subgroup = "store-steel-chest"
proto("item", "steel-chest").order = "a"

if mods["space-age"] then
    if mods["5dim_transport"] then
        -- data.raw.item["turbo-loader"].subgroup = "transport-turbo-belt"
        -- data.raw.item["turbo-loader"].order = "d"
        -- data.raw.item["turbo-splitter"].subgroup = "transport-turbo-belt"
        -- data.raw.item["turbo-splitter"].order = "c"
        -- data.raw.item["turbo-transport-belt"].subgroup = "transport-turbo-belt"
        -- data.raw.item["turbo-transport-belt"].order = "a"
        -- data.raw.item["turbo-underground-belt"].subgroup = "transport-turbo-belt"
        -- data.raw.item["turbo-underground-belt"].order = "b"
    else
        proto("item", "turbo-loader").subgroup = "transport-loader"
        proto("item", "turbo-loader").order = "d"
        proto("item", "turbo-splitter").subgroup = "transport-splitters"
        proto("item", "turbo-splitter").order = "d"
        proto("item", "turbo-transport-belt").subgroup = "transport-belt"
        proto("item", "turbo-transport-belt").order = "d"
        proto("item", "turbo-underground-belt").subgroup = "transport-ground"
        proto("item", "turbo-underground-belt").order = "d"
    end
    proto("recipe", "casting-pipe").subgroup = "transport-pipe"
    proto("recipe", "casting-pipe").order = "e"
    proto("recipe", "casting-pipe-to-ground").subgroup = "transport-pipe"
    proto("recipe", "casting-pipe-to-ground").order = "f"
end

--Vehicles
proto("item-with-entity-data", "tank").subgroup = "vehicles-tank"
proto("item-with-entity-data", "tank").order = "a"
proto("item-with-entity-data", "car").subgroup = "vehicles-car"
proto("item-with-entity-data", "car").order = "a"
proto("ammo", "cannon-shell").subgroup = "vehicles-tank"
proto("ammo", "cannon-shell").order = "w"
proto("ammo", "explosive-cannon-shell").subgroup = "vehicles-tank"
proto("ammo", "explosive-cannon-shell").order = "x"
proto("ammo", "uranium-cannon-shell").subgroup = "vehicles-tank"
proto("ammo", "uranium-cannon-shell").order = "y"
proto("ammo", "explosive-uranium-cannon-shell").subgroup = "vehicles-tank"
proto("ammo", "explosive-uranium-cannon-shell").order = "z"
proto("item-with-entity-data", "spidertron").subgroup = "vehicles-spider"
proto("item-with-entity-data", "spidertron").order = "a"
proto("spidertron-remote", "spidertron-remote").subgroup = "vehicles-spider"
proto("spidertron-remote", "spidertron-remote").order = "z"


-- Planets
-- Orbit
if mods["space-age"] then
    proto("item", "space-platform-foundation").subgroup = "orbit-platform"
    proto("item", "space-platform-foundation").order = "a"
    proto("space-platform-starter-pack", "space-platform-starter-pack").subgroup = "orbit-platform"
    proto("space-platform-starter-pack", "space-platform-starter-pack").order = "b"
    proto("item", "cargo-bay").subgroup = "orbit-cargo-bay"
    proto("item", "cargo-bay").order = "a"
    proto("item", "landing-pad-unloading-bay").subgroup = "orbit-unloading-bay"
    proto("item", "landing-pad-unloading-bay").order = "a"
    proto("recipe", "landing-pad-unloading-bay").subgroup = "orbit-unloading-bay"
    proto("recipe", "landing-pad-unloading-bay").order = "a"
    proto("item", "asteroid-collector").subgroup = "orbit-asteroid-collector"
    proto("item", "asteroid-collector").order = "a"
    proto("item", "crusher").subgroup = "orbit-crusher"
    proto("item", "crusher").order = "a"
    proto("item", "thruster").subgroup = "orbit-thruster"
    proto("item", "thruster").order = "a"
    proto("recipe", "metallic-asteroid-reprocessing").subgroup = "orbit-reprocesing"
    proto("recipe", "carbonic-asteroid-reprocessing").subgroup = "orbit-reprocesing"
    proto("recipe", "oxide-asteroid-reprocessing").subgroup = "orbit-reprocesing"
    proto("recipe", "metallic-asteroid-crushing").subgroup = "orbit-crushing"
    proto("recipe", "carbonic-asteroid-crushing").subgroup = "orbit-crushing"
    proto("recipe", "oxide-asteroid-crushing").subgroup = "orbit-crushing"
    proto("recipe", "advanced-metallic-asteroid-crushing").subgroup = "orbit-advanced-crushing"
    proto("recipe", "advanced-carbonic-asteroid-crushing").subgroup = "orbit-advanced-crushing"
    proto("recipe", "advanced-oxide-asteroid-crushing").subgroup = "orbit-advanced-crushing"
    proto("recipe", "thruster-fuel").subgroup = "orbit-liquids"
    proto("recipe", "thruster-fuel").order = "a"
    proto("recipe", "advanced-thruster-fuel").subgroup = "orbit-liquids"
    proto("recipe", "advanced-thruster-fuel").order = "b"
    proto("recipe", "thruster-oxidizer").subgroup = "orbit-liquids"
    proto("recipe", "thruster-oxidizer").order = "c"
    proto("recipe", "advanced-thruster-oxidizer").subgroup = "orbit-liquids"
    proto("recipe", "advanced-thruster-oxidizer").order = "d"
    proto("item", "metallic-asteroid-chunk").subgroup = "orbit-chunks"
    proto("item", "metallic-asteroid-chunk").order = "a"
    proto("item", "carbonic-asteroid-chunk").subgroup = "orbit-chunks"
    proto("item", "carbonic-asteroid-chunk").order = "b"
    proto("item", "oxide-asteroid-chunk").subgroup = "orbit-chunks"
    proto("item", "oxide-asteroid-chunk").order = "c"
    proto("item", "promethium-asteroid-chunk").subgroup = "orbit-chunks"
    proto("item", "promethium-asteroid-chunk").order = "d"
    proto("item", "carbon").subgroup = "orbit-resources"
    proto("recipe", "carbon").subgroup = "orbit-resources"
    proto("item", "ice").subgroup = "orbit-resources"
    proto("recipe", "coal-synthesis").subgroup = "orbit-resources"
end

-- Nauvis
-- if mods["space-age"] then
-- end

-- Vulcanus
if mods["space-age"] then
    proto("item", "foundry").subgroup = "vulcanus-foundry"
    proto("item", "foundry").order = "a"
    proto("item", "big-mining-drill").subgroup = "vulcanus-mining-big"
    proto("item", "big-mining-drill").order = "a"
    proto("recipe", "molten-iron-from-lava").subgroup = "vulcanus-metallurgy"
    proto("recipe", "molten-copper-from-lava").subgroup = "vulcanus-metallurgy"
    proto("recipe", "iron-ore-melting").subgroup = "vulcanus-metallurgy"
    proto("recipe", "copper-ore-melting").subgroup = "vulcanus-metallurgy"
    proto("recipe", "casting-iron").subgroup = "vulcanus-metallurgy-plates"
    proto("recipe", "casting-copper").subgroup = "vulcanus-metallurgy-plates"
    proto("recipe", "casting-steel").subgroup = "vulcanus-metallurgy-plates"
    proto("recipe", "casting-iron-gear-wheel").subgroup = "vulcanus-metallurgy-items"
    proto("recipe", "casting-iron-stick").subgroup = "vulcanus-metallurgy-items"
    proto("recipe", "casting-pipe").subgroup = "vulcanus-metallurgy-items"
    proto("recipe", "casting-pipe-to-ground").subgroup = "vulcanus-metallurgy-items"
    proto("recipe", "casting-low-density-structure").subgroup = "vulcanus-metallurgy-items"
    proto("recipe", "concrete-from-molten-iron").subgroup = "vulcanus-metallurgy-items"
    proto("recipe", "casting-copper-cable").subgroup = "vulcanus-metallurgy-items"
    proto("item", "calcite").subgroup = "vulcanus-metallurgy-tungsten"
    proto("item", "tungsten-ore").subgroup = "vulcanus-metallurgy-tungsten"
    proto("item", "tungsten-plate").subgroup = "vulcanus-metallurgy-tungsten"
    proto("item", "tungsten-carbide").subgroup = "vulcanus-metallurgy-tungsten"
    proto("recipe", "tungsten-plate").subgroup = "vulcanus-metallurgy-tungsten"
    proto("recipe", "tungsten-carbide").subgroup = "vulcanus-metallurgy-tungsten"
end

-- Fulgora
if mods["space-age"] then
    proto("item", "electromagnetic-plant").subgroup = "fulgora-electromagnetic"
    proto("item", "electromagnetic-plant").order = "a"
    proto("item", "lightning-rod").subgroup = "fulgora-rod"
    proto("item", "lightning-rod").order = "a"
    proto("item", "lightning-collector").subgroup = "fulgora-collector"
    proto("item", "lightning-collector").order = "a"
    proto("recipe", "scrap-recycling").subgroup = "fulgora-resources"
    proto("recipe", "holmium-plate").subgroup = "fulgora-resources"
    proto("item", "holmium-plate").subgroup = "fulgora-resources"
    proto("recipe", "superconductor").subgroup = "fulgora-resources"
    proto("item", "superconductor").subgroup = "fulgora-resources"
    proto("recipe", "supercapacitor").subgroup = "fulgora-resources"
    proto("item", "supercapacitor").subgroup = "fulgora-resources"
    proto("item", "holmium-ore").subgroup = "fulgora-resources"
    proto("item", "scrap").subgroup = "fulgora-resources"
    proto("recipe", "holmium-solution").subgroup = "fulgora-liquids"
    proto("recipe", "electrolyte").subgroup = "fulgora-liquids"
end

-- Gleba
if mods["space-age"] then
    proto("item", "agricultural-tower").subgroup = "gleba-agricultural-tower"
    proto("item", "agricultural-tower").order = "a"
    proto("item", "biochamber").subgroup = "gleba-biochamber"
    proto("item", "biochamber").order = "a"
    proto("item", "captive-biter-spawner").subgroup = "gleba-captive"
    proto("item", "captive-biter-spawner").order = "a"
    proto("recipe", "yumako-processing").subgroup = "gleba-agricultural-processing"
    proto("recipe", "jellynut-processing").subgroup = "gleba-agricultural-processing"
    proto("recipe", "nutrients-from-spoilage").subgroup = "gleba-nutrient"
    proto("recipe", "nutrients-from-yumako-mash").subgroup = "gleba-nutrient"
    proto("recipe", "nutrients-from-bioflux").subgroup = "gleba-nutrient"
    proto("recipe", "copper-bacteria").subgroup = "gleba-seeds"
    proto("recipe", "iron-bacteria").subgroup = "gleba-seeds"
    proto("recipe", "pentapod-egg").subgroup = "gleba-seeds"
    proto("item", "yumako-seed").subgroup = "gleba-seeds"
    proto("item", "jellynut-seed").subgroup = "gleba-seeds"
    proto("recipe", "copper-bacteria-cultivation").subgroup = "gleba-cultivation"
    proto("recipe", "iron-bacteria-cultivation").subgroup = "gleba-cultivation"
    proto("recipe", "rocket-fuel-from-jelly").subgroup = "gleba-items"
    proto("recipe", "bioflux").subgroup = "gleba-items"
    proto("recipe", "bioplastic").subgroup = "gleba-items"
    proto("recipe", "biosulfur").subgroup = "gleba-items"
    proto("recipe", "carbon-fiber").subgroup = "gleba-items"
    proto("recipe", "burnt-spoilage").subgroup = "gleba-items"
    proto("capsule", "yumako").subgroup = "gleba-items"
    proto("capsule", "jellynut").subgroup = "gleba-items"
    proto("item", "copper-bacteria").subgroup = "gleba-items"
    proto("item", "iron-bacteria").subgroup = "gleba-items"
    proto("item", "spoilage").subgroup = "gleba-items"
    proto("item", "nutrients").subgroup = "gleba-items"
    proto("capsule", "bioflux").subgroup = "gleba-items2"
    proto("capsule", "yumako-mash").subgroup = "gleba-items2"
    proto("capsule", "jelly").subgroup = "gleba-items2"
    proto("item", "carbon-fiber").subgroup = "gleba-items2"
    proto("item", "biter-egg").subgroup = "gleba-items2"
    proto("item", "pentapod-egg").subgroup = "gleba-items2"
    proto("recipe", "biolubricant").subgroup = "gleba-liquids"
    proto("item", "tree-seed").subgroup = "gleba-nauvis-wood"
    proto("recipe", "tree-seed").subgroup = "gleba-nauvis-wood"
    proto("recipe", "fish-breeding").subgroup = "gleba-nauvis-wood"
    proto("recipe", "nutrients-from-fish").subgroup = "gleba-nauvis-wood"
    proto("recipe", "nutrients-from-biter-egg").subgroup = "gleba-nauvis-wood"
end

-- Aquilo
if mods["space-age"] then
    proto("item", "cryogenic-plant").subgroup = "aquilo-cryogenic"
    proto("item", "cryogenic-plant").order = "a"
    proto("item", "heating-tower").subgroup = "aquilo-heating-tower"
    proto("item", "heating-tower").order = "a"
    proto("recipe", "ammoniacal-solution-separation").subgroup = "aquilo-items"
    proto("recipe", "solid-fuel-from-ammonia").subgroup = "aquilo-items"
    proto("recipe", "ammonia-rocket-fuel").subgroup = "aquilo-items"
    proto("recipe", "lithium").subgroup = "aquilo-items"
    proto("item", "lithium").subgroup = "aquilo-items"
    proto("recipe", "lithium-plate").subgroup = "aquilo-items"
    proto("item", "lithium-plate").subgroup = "aquilo-items"
    proto("recipe", "quantum-processor").subgroup = "aquilo-items"
    proto("item", "quantum-processor").subgroup = "aquilo-items"
    proto("recipe", "fusion-power-cell").subgroup = "aquilo-items"
    proto("item", "fusion-power-cell").subgroup = "aquilo-items"
    proto("recipe", "fluoroketone").subgroup = "aquilo-liquids"
    proto("recipe", "fluoroketone-cooling").subgroup = "aquilo-liquids"
end
