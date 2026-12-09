-- Walkable pipes and upgrade chains.
--
-- prototypes/changes.lua gives the vanilla pipe and pipe-to-ground a collision
-- mask without the player layer, so the player can walk over them. Factorio
-- requires an entity and its next_upgrade target to have the same collision
-- mask, so any mod that links its own pipes to the vanilla ones through
-- next_upgrade (Omnimatter's omt-pipe-to-ground, for example) fails to load
-- with "next_upgrade target ... must have the same collision mask".
--
-- Instead of patching mods one by one, every pipe linked to the vanilla ones by
-- next_upgrade (in either direction, transitively) gets the vanilla mask.

local PIPE_TYPES = { "pipe", "pipe-to-ground" }

for _, pipe_type in pairs(PIPE_TYPES) do
    local prototypes = data.raw[pipe_type] or {}
    local root = prototypes[pipe_type]

    if root and root.collision_mask then
        -- Undirected next_upgrade graph inside this prototype type
        local links = {}
        local function link(a, b)
            links[a] = links[a] or {}
            links[b] = links[b] or {}
            links[a][b] = true
            links[b][a] = true
        end
        for name, prototype in pairs(prototypes) do
            local target = prototype.next_upgrade
            if target and prototypes[target] then
                link(name, target)
            end
        end

        -- Everything reachable from the vanilla prototype shares its mask
        local visited = { [root.name] = true }
        local queue = { root.name }
        while #queue > 0 do
            local current = table.remove(queue)
            for neighbour in pairs(links[current] or {}) do
                if not visited[neighbour] then
                    visited[neighbour] = true
                    table.insert(queue, neighbour)
                    prototypes[neighbour].collision_mask = table.deepcopy(root.collision_mask)
                end
            end
        end
    end
end
