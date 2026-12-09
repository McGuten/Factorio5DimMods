local Braking = require("__5dim_core__.lib.trains.braking")

function genFluidWagons(inputs)
    -- Copy electric furnace
    local item = table.deepcopy(data.raw["item-with-entity-data"]["fluid-wagon"])
    local recipe = table.deepcopy(data.raw.recipe["fluid-wagon"])
    local entity = table.deepcopy(data.raw["fluid-wagon"]["fluid-wagon"])
    local tech = table.deepcopy(data.raw.technology["railway"])

    --Item
    if inputs.new then
        item.name = "5d-fluid-wagon-" .. inputs.number
    end
    item.icon =
        "__5dim_trains__/graphics/icon/fluid-wagon/fluid-wagon-" .. inputs.number .. ".png"
    item.subgroup = inputs.subgroup
    item.order = inputs.order
    item.place_result = item.name

    --Recipe
    recipe.name = item.name
    recipe.icon = item.icon
    recipe.icon_size = 64
    if inputs.new then
        recipe.enabled = false
        recipe.results = { { type = "item", name = item.name, amount = 1 } }
        recipe.ingredients = inputs.ingredients
    end
    if inputs.recipeCategory then recipe.categories = { inputs.recipeCategory } end

    --Entity
    entity.name = item.name
    -- entity.next_upgrade = inputs.nextUpdate or nil
    entity.icon = item.icon
    entity.minable.result = item.name
    local vanilla = data.raw["fluid-wagon"]["fluid-wagon"]
    entity.max_speed = inputs.maxSpeed or entity.max_speed
    entity.capacity = inputs.cargo or entity.capacity
    entity.weight = inputs.weight or entity.weight
    entity.max_health = inputs.health or entity.max_health
    if inputs.new then Braking.scaleBrakingForce(vanilla, entity) end
    entity.fast_replaceable_group = "fluid-wagon"

    data:extend({entity, recipe, item})

    -- Technology
    if inputs.tech then
        tech.name = "5d-fluid-wagon-" .. inputs.tech.number
        tech.icon = item.icon
        tech.icon_size = 64
        tech.unit.count = inputs.tech.count
        tech.unit.ingredients = inputs.tech.packs
        tech.prerequisites = inputs.tech.prerequisites
        tech.effects = {
            {
                type = "unlock-recipe",
                recipe = item.name
            }
        }
        data:extend({tech})
    end
end
