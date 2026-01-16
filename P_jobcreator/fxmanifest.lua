fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'P_jobcreator'
description 'Enterprise Job Management System'
version '2.0.0'
author 'pulsezhn'

ui_page 'web/index.html'

shared_scripts {'@ox_lib/init.lua', 'shared/config.lua', 'shared/locales.lua'}

client_scripts {
    'client/main.lua', 'client/points.lua', 'client/radial.lua',
    'client/actions.lua', 'client/nui.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua', 'server/main.lua', 'server/crud.lua',
    'server/security.lua'
}

files {'web/index.html', 'web/style.css', 'web/script.js', 'web/assets/*.png'}

dependencies {
    'es_extended', 'ox_lib', 'oxmysql', 'ox_inventory'
    -- 'ox_target' (Optional support planned)
}
