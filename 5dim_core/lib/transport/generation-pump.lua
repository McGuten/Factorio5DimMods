function genPumps(inputs)
    -- Copy electric furnace
    local item = table.deepcopy(data.raw.item["pump"])
    local recipe = table.deepcopy(data.raw.recipe["pump"])
    local entity = table.deepcopy(data.raw["pump"]["pump"])
    local tech = table.deepcopy(data.raw.technology["advanced-oil-processing"])

    --Item
    if inputs.new then
        item.name = "5d-pump-" .. inputs.number
    end
    item.icon =
        "__5dim_transport__/graphics/icon/pump/pump-icon-" .. inputs.number .. ".png"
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
    entity.next_upgrade = inputs.nextUpdate or nil
    entity.icon = item.icon
    entity.minable.result = item.name
    entity.pumping_speed = inputs.craftingSpeed
    entity.energy_usage = inputs.energyUsage .. "kW"
    entity.energy_source.emissions_per_minute = inputs.pollution
    -- fast_replaceable_group se hereda de la bomba vanilla ("pipe" en vanilla):
    -- cambiarlo quita la sustitucion tuberia -> bomba y rompe la carga con mods
    -- que encadenan su propia bomba a la vanilla (Bob's Logistics).

    -- Arte por tier. En 2.0 la animacion vanilla va en layers (cuerpo + sombra),
    -- asi que un filename en la raiz se ignora. Nuestras hojas tienen la sombra
    -- pintada dentro y la misma rejilla que el cuerpo vanilla: sustituyen la capa
    -- del cuerpo y se quita la de sombra para no dibujarla dos veces.
    -- El tier vanilla conserva su arte.
    if inputs.new then
        for _, direction in ipairs({ "north", "east", "south", "west" }) do
            local animation = entity.animations[direction]
            local filename = "__5dim_transport__/graphics/entities/pump/pump-" .. direction ..
                "/pump-" .. direction .. "-" .. inputs.number .. ".png"
            if animation.layers then
                local body = animation.layers[1]
                body.filename = filename
                animation.layers = { body }
            else
                animation.filename = filename
            end
        end
    end

    data:extend({entity, recipe, item})

    -- Technology
    if inputs.tech then
        tech.name = "5d-pump-" .. inputs.tech.number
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
