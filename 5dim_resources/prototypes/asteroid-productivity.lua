-- Asteroid productivity (vanilla, infinite) also boosts the orbit dust chain:
-- the 5d crushing recipes and the mashing step that turns chunks into dust.
-- Without this, high research levels make vanilla crushing beat the dust path.
-- Runs in data-updates so the vanilla technology already exists.
if not mods["space-age"] then
    return
end

local tech = data.raw.technology["asteroid-productivity"]
if not tech then
    return
end

local recipes = {
    "5d-metallic-asteroid-mashing",
    "5d-carbonic-asteroid-mashing",
    "5d-oxide-asteroid-mashing",
    "5d-metallic-asteroid-crushing",
    "5d-carbonic-asteroid-crushing",
    "5d-oxide-asteroid-crushing",
    "5d-advanced-metallic-asteroid-crushing",
    "5d-advanced-carbonic-asteroid-crushing",
    "5d-advanced-oxide-asteroid-crushing"
}

-- Same step as the vanilla effects, so the bonus always matches.
local change = 0.1
for _, effect in pairs(tech.effects or {}) do
    if effect.type == "change-recipe-productivity" and effect.recipe == "metallic-asteroid-crushing" then
        change = effect.change
        break
    end
end

tech.effects = tech.effects or {}
for _, recipe in ipairs(recipes) do
    if data.raw.recipe[recipe] then
        table.insert(tech.effects, { type = "change-recipe-productivity", recipe = recipe, change = change })
    end
end
