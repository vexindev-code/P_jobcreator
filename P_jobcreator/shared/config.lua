Config = {}
Config.Debug = false

-- Jobs allowed to access the creator
Config.AdminGroups = {['superadmin'] = true, ['admin'] = true}

-- Default radius for interactions
Config.InteractionRadius = 2.0

-- Key to open Job Creator menu
Config.CreatorCommand = 'jobcreator'

-- Key for Radial Menu (RegisterKeyMapping is handled by ox_lib radial, but we might want custom logic)
Config.RadialKey = 'Z'
