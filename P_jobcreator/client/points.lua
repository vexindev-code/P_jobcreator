local ActivePoints = {}

RegisterNetEvent('P_jobcreator:syncPoints', function(serverPoints)
    -- Remove old points
    for _, p in pairs(ActivePoints) do p:remove() end
    ActivePoints = {}

    for _, data in ipairs(serverPoints) do
        -- Only create points relevant to the player? 
        -- Optimization: Create all points but only show interaction if job matches.
        -- This allows 'public' interactions if needed later.

        local point = lib.points.new({
            coords = data.coords,
            distance = 2.0,
            jobData = {name = data.job}, -- Custom data passed to self
            type = data.type,
            meta = data.data
        })

        function point:onEnter()
            if not PlayerData.job or PlayerData.job.name ~= self.jobData.name then
                return
            end

            local text = '[E] Interactuar'
            if self.type == 'stash' then
                text = '[E] Abrir Inventario'
            elseif self.type == 'garage' then
                text = '[E] Garaje'
            elseif self.type == 'boss' then
                text = '[E] Menu Jefe'
            end

            lib.showTextUI(text)
        end

        function point:onExit() lib.hideTextUI() end

        function point:nearby()
            if not PlayerData.job or PlayerData.job.name ~= self.jobData.name then
                return
            end

            DrawMarker(2, self.coords.x, self.coords.y, self.coords.z, 0, 0, 0,
                       0, 0, 0, 0.3, 0.3, 0.3, 50, 150, 255, 200, false, true,
                       2, nil, nil, false)

            if self.currentDistance < 1.0 and IsControlJustReleased(0, 38) then
                if self.type == 'garage' then
                    if self.meta and self.meta.spawn then
                        local spawn = vector4(self.meta.spawn.x,
                                              self.meta.spawn.y,
                                              self.meta.spawn.z,
                                              self.meta.spawn.w)
                        OpenGarageMenu(spawn, self.meta.vehicles)
                    else
                        lib.notify({
                            type = 'error',
                            description = 'Garaje mal configurado'
                        })
                    end
                else
                    TriggerServerEvent('P_jobcreator:sv:triggerAction', {
                        job = self.jobData.name,
                        type = self.type,
                        min_grade = self.meta.min_grade or 0
                    })
                end
            end
        end

        table.insert(ActivePoints, point)
    end
end)
