-- Client Actions Implementation
-- Handles logic for 'actions' triggered via Points or Radial Menu
RegisterNetEvent('P_jobcreator:cl:openStash', function(jobId)
    -- Typically opened via server-side, but sometimes client hooks needed
    -- ox_inventory forces open from server naturally.
end)

-- Garage Logic
-- This is complex. We need spawn, store, and list logic.

function OpenGarageMenu(spawnCoords, allowedVehicles)
    local options = {
        {
            title = 'Guardar Vehículo',
            icon = 'parking',
            onSelect = function()
                local veh = GetVehiclePedIsIn(cache.ped, false)
                if veh ~= 0 then
                    ESX.Game.DeleteVehicle(veh)
                    lib.notify({
                        type = 'success',
                        description = 'Vehículo guardado'
                    })
                else
                    lib.notify({
                        type = 'error',
                        description = 'No estás en un vehículo'
                    })
                end
            end
        }
    }

    -- If allowedVehicles is empty/nil, assume ALL/Admin or generic list?
    -- For enterprise, we should strictly follow configuration.

    if allowedVehicles and #allowedVehicles > 0 then
        for _, model in ipairs(allowedVehicles) do
            table.insert(options, {
                title = 'Sacar ' .. model,
                icon = 'car',
                onSelect = function()
                    ESX.Game.SpawnVehicle(model, spawnCoords, spawnCoords.w,
                                          function(veh)
                        TaskWarpPedIntoVehicle(cache.ped, veh, -1)
                        SetVehicleFuelLevel(veh, 100.0)
                        lib.notify({
                            type = 'success',
                            description = 'Vehículo entregado'
                        })
                    end)
                end
            })
        end
    else
        table.insert(options, {
            title = 'No hay vehículos configurados',
            disabled = true
        })
    end

    lib.registerContext({
        id = 'job_garage_ctx',
        title = 'Garaje de Trabajo',
        options = options
    })
    lib.showContext('job_garage_ctx')
end
