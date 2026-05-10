-- juha_kill | Juha (CraftPlay777)
-- Comando /kill: mata jugadores o entidades según parámetro

-- Privilegio necesario para matar a otros
minetest.register_privilege("kill", {
    description = "Permite usar /kill all, /kill {jugador} y /kill {jugadores}",
    give_to_singleplayer = false,
})

minetest.register_chatcommand("kill", {
    params = "<all | me | jugador | jugador1, jugador2, ...>",
    description = "Mata entidades o jugadores según el parámetro dado",
    func = function(name, param)
        param = param:match("^%s*(.-)%s*$") -- quitar espacios

        if param == "" then
            return false, "Uso: /kill all | me | jugador | jugador1, jugador2, ..."
        end

        -- /kill me: cualquiera puede usarlo
        if param == "me" then
            local caller = minetest.get_player_by_name(name)
            if not caller then
                return false, "No se encontró al jugador ejecutor."
            end
            caller:set_hp(0)
            return true, "Te has matado."
        end

        -- El resto requiere privilegio kill
        if not minetest.check_player_privs(name, { kill = true }) then
            return false, "Necesitas el privilegio 'kill' para este comando."
        end

        -- /kill all: mata jugadores (menos el ejecutor) y entidades
        if param == "all" then
            local count = 0

            -- Matar jugadores conectados (excepto quien ejecuta)
            for _, player in ipairs(minetest.get_connected_players()) do
                if player:get_player_name() ~= name then
                    player:set_hp(0)
                    count = count + 1
                end
            end

            -- Matar entidades (mobs, items, etc.)
            local limite = 30000
            local objs = minetest.get_objects_in_area(
                { x = -limite, y = -limite, z = -limite },
                { x =  limite, y =  limite, z =  limite }
            )
            for _, obj in ipairs(objs) do
                if not obj:is_player() then
                    local ent = obj:get_luaentity()
                    if ent then
                        obj:remove()
                        count = count + 1
                    end
                end
            end

            return true, count .. " entidades/jugadores eliminados."
        end

        -- /kill jugador o /kill jugador1, jugador2, ...
        local objetivos = {}
        for target in param:gmatch("[^,]+") do
            local t = target:match("^%s*(.-)%s*$") -- trim por objetivo
            if t ~= "" then
                table.insert(objetivos, t)
            end
        end

        if #objetivos == 0 then
            return false, "No se especificaron jugadores."
        end

        local matados   = {}
        local no_encontrados = {}

        for _, objetivo in ipairs(objetivos) do
            local p = minetest.get_player_by_name(objetivo)
            if p then
                p:set_hp(0)
                table.insert(matados, objetivo)
            else
                table.insert(no_encontrados, objetivo)
            end
        end

        local msg = ""
        if #matados > 0 then
            msg = msg .. "Mataste a: " .. table.concat(matados, ", ") .. ". "
        end
        if #no_encontrados > 0 then
            msg = msg .. "No encontrados: " .. table.concat(no_encontrados, ", ") .. "."
        end

        return true, msg
    end,
})