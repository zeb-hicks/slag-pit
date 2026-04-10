function tick(e)
    for _, player in pairs(game.players) do
        if not player or not player.valid then return end

        if has_legendary_ghost(player, "wood") then
            player.cursor_stack.set_stack { name = "infinity-chest", count = 1 }
        end

        if has_legendary_ghost(player, "stone") then
            if player.force.current_research ~= nil then
                player.force.research_progress = 1
                player.clear_cursor()
            end
        end

        if has_legendary_ghost(player, "burner-inserter") then
            player.cheat_mode = not player.cheat_mode
            player.clear_cursor()
        end
    end
end

function has_legendary_ghost(player, item)
    if not player.cursor_ghost then return false end

    local ghost = player.cursor_ghost

    if ghost.quality.name ~= "legendary" then return false end
    if ghost.name.name ~= item then return false end

    return true
end

script.on_event(defines.events.on_tick, tick)