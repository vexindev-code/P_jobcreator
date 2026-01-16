local ActiveRadials = {}

RegisterNetEvent('P_jobcreator:syncRadials', function(serverRadials)
    ActiveRadials = serverRadials
    RefreshRadial()
end)

RegisterNetEvent('P_jobcreator:updateRadial', function() RefreshRadial() end)

function RefreshRadial()
    local myJob = PlayerData.job and PlayerData.job.name
    if not myJob or not ActiveRadials[myJob] then
        lib.removeRadialItem('job_menu')
        return
    end

    local menuItems = {}

    for _, item in ipairs(ActiveRadials[myJob]) do
        -- Filtering
        local canSee = true
        if item.min_grade and PlayerData.job.grade < item.min_grade then
            canSee = false
        end
        -- if item.require_duty ... (Add duty check logic here if ESX supports it naturally or custom var)

        if canSee then
            table.insert(menuItems, {
                label = item.label,
                icon = item.icon,
                onSelect = function()
                    if item.type == 'client' then
                        TriggerEvent(item.event)
                    elseif item.type == 'server' then
                        TriggerServerEvent(item.event)
                    elseif item.type == 'command' then
                        ExecuteCommand(item.event)
                    end
                end
            })
        end
    end

    if #menuItems > 0 then
        lib.registerRadial({id = 'job_radial_' .. myJob, items = menuItems})

        lib.addRadialItem({
            id = 'job_menu',
            icon = 'briefcase',
            label = 'Trabajo',
            menu = 'job_radial_' .. myJob
        })
    else
        lib.removeRadialItem('job_menu')
    end
end
