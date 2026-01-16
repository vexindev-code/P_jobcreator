ESX = exports['es_extended']:getSharedObject()
PlayerData = {}

CreateThread(function()
    while not ESX.PlayerLoaded do Wait(100) end
    PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
    RefreshJobSystem()
end)

RegisterNetEvent('esx:setJob', function(job)
    PlayerData.job = job
    RefreshJobSystem()
end)

function RefreshJobSystem()
    -- Reload Points and Radial based on new job
    TriggerEvent('P_jobcreator:updateRadial')
end
