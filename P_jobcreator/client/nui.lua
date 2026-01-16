-- NUI Callback Handling and Data Parsing
RegisterNUICallback('createJob', function(data, cb)
    TriggerServerEvent('P_jobcreator:sv:createJob', data)
    cb('ok')
end)

RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNetEvent('P_jobcreator:cl:openUI', function(jobs)
    SetNuiFocus(true, true)
    SendNUIMessage({action = 'open', jobs = jobs})
end)

RegisterCommand(Config.CreatorCommand,
                function() TriggerServerEvent('P_jobcreator:sv:requestUI') end)
