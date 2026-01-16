function IsAdmin(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    local group = xPlayer.getGroup()
    return Config.AdminGroups[group] == true
end

-- Secure Action Execution
RegisterNetEvent('P_jobcreator:sv:triggerAction', function(data)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    if not xPlayer then return end

    -- 1. Validate Job
    if xPlayer.job.name ~= data.job then
        print(
            ('[SECURITY] Player %s tried to execute action for job %s but has %s'):format(
                src, data.job, xPlayer.job.name))
        return
    end

    -- 2. Validate Grade
    if data.min_grade and xPlayer.job.grade < data.min_grade then
        print(('[SECURITY] Player %s grade insufficient for action'):format(src))
        return
    end

    -- 3. Execute Action
    if data.type == 'stash' then
        exports.ox_inventory:forceOpenInventory(src, 'stash',
                                                'stash_' .. data.job)
    elseif data.type == 'boss' then
        if xPlayer.job.grade_name == 'boss' then
            TriggerClientEvent('esx_society:openBossMenu', src, data.job,
                               function(data, menu) menu.close() end,
                               {wash = false})
        end
    elseif data.type == 'radial_server' then
        -- Execute dynamic server event safely
        if data.event then TriggerEvent(data.event, src, xPlayer) end
    end
end)
