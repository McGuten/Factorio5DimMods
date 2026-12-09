-------------------------------------------------------------------------------
-- 5Dim's Battlefield - Gate Generation
-- Uses the centralized cost system from 5dim_core
-------------------------------------------------------------------------------

require("__5dim_core__.lib.battlefield.generation-gate")

local CostConfig = require("__5dim_core__.lib.costs.config")
local CostCalculator = require("__5dim_core__.lib.costs.calculator")
local RecipeTemplates = require("__5dim_core__.lib.recipe-templates")

-------------------------------------------------------------------------------
-- BASE CONFIGURATION
-- Scale: HP x5 (350 → 1750)
-------------------------------------------------------------------------------

local baseHealth = 350
local healthIncrement = 220               -- 350 → 2330 (~x6.7)
local baseTechCount = 500

-------------------------------------------------------------------------------
-- TIER DEFINITIONS
-------------------------------------------------------------------------------

local tierConfig = {
    [1]  = { order = "a", isVanilla = true },
    [2]  = { order = "b" },
    [3]  = { order = "c" },
    [4]  = { order = "d" },
    [5]  = { order = "e" },
    [6]  = { order = "f" },
    [7]  = { order = "g" },
    [8]  = { order = "h" },
    [9]  = { order = "i" },
    [10] = { order = "j" }
}

-------------------------------------------------------------------------------
-- TECHNOLOGY CONFIGURATION BY TIER
-------------------------------------------------------------------------------

local techConfig = {
    [2] = {
        countMultiplier = 1,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 }
        },
        prerequisites = { "gate", "5d-stone-wall-2" }
    },
    [3] = {
        countMultiplier = 2,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 }
        },
        prerequisites = { "5d-gate-2", "5d-stone-wall-3" }
    },
    [4] = {
        countMultiplier = 3,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 }
        },
        prerequisites = { "5d-gate-3", "5d-stone-wall-4" }
    },
    [5] = {
        countMultiplier = 4,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "production-science-pack", 1 }
        },
        prerequisites = { "5d-gate-4", "5d-stone-wall-5", "production-science-pack" }
    },
    [6] = {
        countMultiplier = 5,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "production-science-pack", 1 }
        },
        prerequisites = { "5d-gate-5", "5d-stone-wall-6" }
    },
    [7] = {
        countMultiplier = 6,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "production-science-pack", 1 }
        },
        prerequisites = { "5d-gate-6", "5d-stone-wall-7" }
    },
    [8] = {
        countMultiplier = 7,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "production-science-pack", 1 },
            { "utility-science-pack", 1 }
        },
        prerequisites = { "5d-gate-7", "5d-stone-wall-8", "utility-science-pack" }
    },
    [9] = {
        countMultiplier = 8,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "production-science-pack", 1 },
            { "utility-science-pack", 1 }
        },
        prerequisites = { "5d-gate-8", "5d-stone-wall-9" }
    },
    [10] = {
        countMultiplier = 9,
        basePacks = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "military-science-pack", 1 },
            { "production-science-pack", 1 },
            { "utility-science-pack", 1 }
        },
        prerequisites = { "5d-gate-9", "5d-stone-wall-10" }
    }
}

local gateDeltaPrerequisites = {
    [3] = "concrete",
    [4] = "refined-concrete",
    [5] = "steel-processing",
    [10] = "low-density-structure"
}

local gateSpaceAgeMaterials = {
    [6] = { name = "calcite", amount = 12 },
    [7] = { name = "tungsten-plate", amount = 12 },
    [8] = { name = "holmium-plate", amount = 10 },
    [9] = { name = "supercapacitor", amount = 6 },
    [10] = { name = "lithium-plate", amount = 10, category = "cryogenics" }
}

local gateSpaceAgeSciencePacks = {
    [6] = { "space-science-pack", "metallurgic-science-pack" },
    [7] = { "space-science-pack", "metallurgic-science-pack" },
    [8] = { "space-science-pack", "electromagnetic-science-pack" },
    [9] = { "space-science-pack", "electromagnetic-science-pack" },
    [10] = { "space-science-pack", "cryogenic-science-pack" }
}

local gateSpaceAgeDeltaPrerequisites = {
    [6] = "foundry",
    [7] = "tungsten-steel",
    [8] = "electromagnetic-plant",
    [9] = "electromagnetic-plant",
    [10] = "lithium-processing"
}

local function copyPrerequisites(values)
    local result = {}

    for _, value in ipairs(values) do
        table.insert(result, value)
    end

    return result
end

local function addPrerequisiteIfMissing(prerequisites, prerequisite)
    if not prerequisite then
        return
    end

    for _, current in ipairs(prerequisites) do
        if current == prerequisite then
            return
        end
    end

    table.insert(prerequisites, prerequisite)
end

local function getGateDeltaPrerequisite(tier)
    if CostConfig.shouldUseSpaceAgeMaterials() and gateSpaceAgeDeltaPrerequisites[tier] then
        return gateSpaceAgeDeltaPrerequisites[tier]
    end

    return gateDeltaPrerequisites[tier]
end

-------------------------------------------------------------------------------
-- GENERATION LOOP
-------------------------------------------------------------------------------

for tier = 1, 10 do
    local config = tierConfig[tier]
    local tierNum = string.format("%02d", tier)

    -- Calculate stats for this tier
    local health = baseHealth + (tier - 1) * healthIncrement

    -- Get ingredients from template
    local ingredients = CostCalculator.processIngredients(RecipeTemplates.gate[tier], tier, {
        skipTierScaling = true,
        spaceAgeMaterialOverrides = gateSpaceAgeMaterials,
        replaceSpaceAgeDelta = true
    })

    -- Determine next upgrade (nil for tier 10)
    local nextUpgrade = nil
    if tier < 10 then
        nextUpgrade = "5d-gate-" .. string.format("%02d", tier + 1)
    end

    -- Build tech configuration if not vanilla (tier 1)
    local tech = nil
    if tier > 1 and techConfig[tier] then
        local tc = techConfig[tier]
        local prerequisites = copyPrerequisites(tc.prerequisites)

        addPrerequisiteIfMissing(prerequisites, getGateDeltaPrerequisite(tier))

        tech = {
            number = tier,
            count = baseTechCount * tc.countMultiplier,
            packs = CostCalculator.getTechPacks(tc.basePacks, tier, {
                spaceAgePackOverrides = gateSpaceAgeSciencePacks
            }),
            prerequisites = prerequisites
        }
    end

    -- Generate the gate
    genGates {
        number = tierNum,
        subgroup = "defense-gate",
        order = config.order,
        new = not config.isVanilla,
        health = health,
        ingredients = ingredients,
        recipeCategory = CostCalculator.getSpaceAgeRecipeCategory(tier, gateSpaceAgeMaterials),
        nextUpdate = nextUpgrade,
        tech = tech
    }
end
