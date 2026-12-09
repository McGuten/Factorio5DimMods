-- Con Space Age, hasta 2.1.1 cada tecnologia Logistics desbloqueaba el Mk
-- siguiente (logistics-4 daba el Mk5, logistics-9 el Mk10). La migracion JSON de
-- esta version ya las ha renombrado a 5d-logistics-N (las JSON se aplican antes
-- que las Lua); aqui se sube cada estado un numero para que el Mk N quede en
-- 5d-logistics-N, que es su tecnologia desde ahora. 5d-logistics-4 es la
-- tecnologia oculta de prototypes/logistics-placeholder.lua.
if not script.active_mods["space-age"] then
    return
end

for _, force in pairs(game.forces) do
    local technologies = force.technologies
    local placeholder = technologies["5d-logistics-4"]

    if placeholder then
        -- De arriba abajo, para leer cada estado antes de sobrescribirlo.
        for level = 10, 5, -1 do
            local target = technologies["5d-logistics-" .. level]
            local source = technologies["5d-logistics-" .. (level - 1)]
            if target and source then
                target.researched = source.researched
            end
        end
        placeholder.researched = false
        force.reset_technology_effects()
    end
end
