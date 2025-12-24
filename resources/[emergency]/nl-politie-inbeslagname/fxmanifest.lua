fx_version 'cerulean'
game 'gta5'

author 'NL Roleplay Team'
description 'Nederlandse Roleplay Server - nl-politie-inbeslagname'
version '1.0.0'

lua54 'yes'

shared_scripts {
    '@nl-core/shared/main.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua'
}
