-- Database Operations
function LoadAllPoints()
    local points = MySQL.query.await('SELECT * FROM p_job_points')
    P_Points = {}
    if points then
        for _, v in pairs(points) do
            local coords = json.decode(v.coords)
            local data = v.data and json.decode(v.data) or {}
            table.insert(P_Points, {
                id = v.id,
                job = v.job,
                type = v.type,
                coords = vector3(coords.x, coords.y, coords.z),
                data = data
            })

            -- Register specific ox_inventory stashes
            if v.type == 'stash' then
                exports.ox_inventory:RegisterStash('stash_' .. v.job,
                                                   'Stash ' .. v.job,
                                                   data.slots or 50,
                                                   data.weight or 100000, nil,
                                                   {[v.job] = 0})
            end
        end
    end
    TriggerClientEvent('P_jobcreator:syncPoints', -1, P_Points)
end

function LoadAllRadials()
    local radials = MySQL.query.await('SELECT * FROM p_job_radials')
    P_Radials = {}
    if radials then
        for _, v in pairs(radials) do
            if not P_Radials[v.job] then P_Radials[v.job] = {} end
            table.insert(P_Radials[v.job], {
                id = v.id,
                label = v.label,
                icon = v.icon,
                event = v.event,
                type = v.type,
                min_grade = v.min_grade,
                require_duty = v.require_duty
            })
        end
    end
    TriggerClientEvent('P_jobcreator:syncRadials', -1, P_Radials)
end

-- Create Point
RegisterNetEvent('P_jobcreator:sv:addPoint', function(data)
    local src = source
    if not IsAdmin(src) then return end

    local coordsJson = json.encode({
        x = data.coords.x,
        y = data.coords.y,
        z = data.coords.z
    })
    local extras = data.data and json.encode(data.data) or '{}'

    MySQL.insert.await(
        'INSERT INTO p_job_points (job, type, coords, data) VALUES (?, ?, ?, ?)',
        {data.job, data.type, coordsJson, extras})

    LoadAllPoints() -- Refresh cache
    lib.notify(src,
               {type = 'success', description = 'Punto creado correctamente'})
end)

-- Create Radial Option
RegisterNetEvent('P_jobcreator:sv:addRadial', function(data)
    local src = source
    if not IsAdmin(src) then return end

    MySQL.insert.await(
        'INSERT INTO p_job_radials (job, label, icon, event, type, min_grade, require_duty) VALUES (?, ?, ?, ?, ?, ?, ?)',
        {
            data.job, data.label, data.icon, data.event, data.type,
            data.min_grade or 0, data.require_duty or false
        })

    LoadAllRadials()
    lib.notify(src, {type = 'success', description = 'Opción radial añadida'})
end)

-- Job Management
RegisterNetEvent('P_jobcreator:sv:requestUI', function()
    local src = source
    if not IsAdmin(src) then return end

    local jobs = MySQL.query.await('SELECT * FROM jobs')
    TriggerClientEvent('P_jobcreator:cl:openUI', src, jobs)
end)

RegisterNetEvent('P_jobcreator:sv:createJob', function(data)
    local src = source
    if not IsAdmin(src) then return end

    local exists = MySQL.scalar.await('SELECT name FROM jobs WHERE name = ?',
                                      {data.name})
    if exists then
        lib.notify(src, {type = 'error', description = 'El trabajo ya existe'})
        return
    end

    -- Insert Job
    MySQL.insert.await('INSERT INTO jobs (name, label) VALUES (?, ?)',
                       {data.name, data.label})

    -- Insert Grades
    for _, g in ipairs(data.grades) do
        MySQL.insert.await(
            'INSERT INTO job_grades (job_name, grade, name, label, salary, skin_male, skin_female) VALUES (?, ?, ?, ?, ?, ?, ?)',
            {data.name, g.grade, g.name, g.label, g.salary, '{}', '{}'})
    end

    -- Society
    if data.whitelisted then
        local society = 'society_' .. data.name
        MySQL.insert.await(
            'INSERT IGNORE INTO addon_account (name, label, shared) VALUES (?, ?, ?)',
            {society, data.label, 1})
        MySQL.insert.await(
            'INSERT IGNORE INTO addon_inventory (name, label, shared) VALUES (?, ?, ?)',
            {society, data.label, 1})
        MySQL.insert.await(
            'INSERT IGNORE INTO datastore (name, label, shared) VALUES (?, ?, ?)',
            {society, data.label, 1})
    end

    lib.notify(src, {
        type = 'success',
        description = 'Trabajo creado. Reiniciar servidor recomendado.'
    })
    -- LogDiscord(...)
end)

MySQL.ready(function()
    Wait(1000)
    LoadAllPoints()
    LoadAllRadials()
end)

-- Player Join Sync
RegisterNetEvent('esx:playerLoaded', function(playerId, xPlayer)
    TriggerClientEvent('P_jobcreator:syncPoints', playerId, P_Points)
    TriggerClientEvent('P_jobcreator:syncRadials', playerId, P_Radials)
end)
