-- Los sprites se escriben enteros en vez de parchear los del inserter copiado:
-- otros mods (Bob's, Angel's...) redefinen los graficos vanilla con otra forma
-- (sin `sheet`, con `layers`...) y el parche rompia la carga.
local GFX = "__5dim_transport__/graphics/entities/inserter/"

function fiveDimInserterPlatform(number)
    return {
        sheet = {
            filename = GFX .. "inserter-platform-" .. number .. ".png",
            priority = "extra-high",
            width = 105,
            height = 79,
            shift = util.by_pixel(1.5, 7.5 - 1),
            scale = 0.5
        }
    }
end

function fiveDimInserterHand(file, width, height)
    return {
        filename = GFX .. file,
        priority = "extra-high",
        width = width,
        height = height,
        scale = 0.25
    }
end

function genInserters(inputs)
    -- Copy electric furnace
    local copyName = inputs.copyName
    local item = table.deepcopy(data.raw.item[copyName])
    local recipe = table.deepcopy(data.raw.recipe[copyName])
    local entity = table.deepcopy(data.raw["inserter"][copyName])

    --Item
    if inputs.new then
        item.name = "5d-inserter-" .. inputs.number
    end
    local inserterName = item.name  -- Save for technology unlock
    item.icon = "__5dim_transport__/graphics/icon/inserter/inserter/inserter-icon-" .. inputs.number .. ".png"
    item.subgroup = "transport-inserter"
    item.order = inputs.order
    item.place_result = item.name

    --Recipe
    recipe.name = item.name
    recipe.icon = item.icon
    recipe.icon_size = 64
    if inputs.new then
        recipe.enabled = false
        recipe.results = { { type = "item", name = item.name, amount = 1 } }
        recipe.ingredients = inputs.ingredients.inserter
    end
    if inputs.recipeCategory then recipe.categories = { inputs.recipeCategory } end

    --Entity
    entity.name = item.name
    entity.next_upgrade = inputs.nextUpdate.inserter or nil
    entity.icon = item.icon
    entity.minable.result = item.name
    entity.extension_speed = inputs.extensionSpeed
    entity.rotation_speed = inputs.rotationSpeed
    entity.energy_per_movement = inputs.energyMovement .. "kJ"
    entity.energy_per_rotation = inputs.energyRotation .. "kJ"
    entity.pickup_position = { 0, -1 }
    entity.insert_position = { 0, 1.2 }
    entity.energy_source.drain = inputs.energyDrain .. "kW"
    entity.fast_replaceable_group = "inserter"

    entity.platform_picture = fiveDimInserterPlatform(inputs.number)
    entity.hand_base_picture = fiveDimInserterHand("inserter-hand-base.png", 32, 136)
    entity.hand_open_picture = fiveDimInserterHand("inserter-hand-open.png", 72, 164)
    entity.hand_closed_picture = fiveDimInserterHand("inserter-hand-closed.png", 72, 164)

    data:extend({ entity, recipe, item })

    local copyName = "bulk-inserter"
    local item = table.deepcopy(data.raw.item[copyName])
    local recipe = table.deepcopy(data.raw.recipe[copyName])
    local entity = table.deepcopy(data.raw["inserter"][copyName])
    local tech = table.deepcopy(data.raw.technology["bulk-inserter"])

    --Item
    if inputs.number ~= "01" then
        item.name = "5d-bulk-inserter-" .. inputs.number
    end
    local bulkInserter = item.name
    item.icon = "__5dim_transport__/graphics/icon/inserter/bulk-inserter/bulk-inserter-icon-" .. inputs.number .. ".png"
    item.subgroup = "transport-bulk-inserter"
    item.order = inputs.order
    item.place_result = item.name

    --Recipe
    recipe.name = item.name
    recipe.icon = item.icon
    recipe.icon_size = 64
    if inputs.new or inputs.number ~= '01' then
        recipe.enabled = false
        recipe.results = { { type = "item", name = item.name, amount = 1 } }
        recipe.ingredients = inputs.ingredients.bulkInserter
    end
    if inputs.recipeCategory then recipe.categories = { inputs.recipeCategory } end

    --Entity
    entity.name = item.name
    entity.next_upgrade = inputs.nextUpdate.bulkInserter or nil
    entity.icon = item.icon
    entity.minable.result = item.name
    entity.extension_speed = inputs.bulkExtensionSpeed or inputs.extensionSpeed
    entity.rotation_speed = inputs.bulkRotationSpeed or inputs.rotationSpeed
    entity.energy_per_movement = inputs.energyMovement * 4 .. "kJ"
    entity.energy_per_rotation = inputs.energyRotation * 4 .. "kJ"
    entity.pickup_position = { 0, -1 }
    entity.insert_position = { 0, 1.2 }
    entity.energy_source.drain = inputs.energyDrain .. "kW"
    entity.fast_replaceable_group = "inserter"

    entity.platform_picture = fiveDimInserterPlatform(inputs.number)
    entity.hand_base_picture = fiveDimInserterHand("stack-inserter-hand-base.png", 32, 136)
    entity.hand_open_picture = fiveDimInserterHand("inserter-hand-open.png", 72, 164)
    entity.hand_closed_picture = fiveDimInserterHand("inserter-hand-closed.png", 72, 164)

    data:extend({ entity, recipe, item })

    -- Technology
    if inputs.tech then
        tech.name = "5d-bulk-inserter-" .. inputs.tech.number
        -- tech.icon = itemTransportBelt.icon
        -- tech.icon_size = 64
        tech.unit.count = inputs.tech.count
        tech.unit.ingredients = inputs.tech.packs
        tech.prerequisites = inputs.tech.prerequisites
        tech.effects = {
            {
                type = "unlock-recipe",
                recipe = bulkInserter
            },
            {
                type = "unlock-recipe",
                recipe = inserterName
            },
        }
        data:extend({ tech })
    end
end
