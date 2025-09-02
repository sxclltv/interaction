fx_version 'cerulean'
games { 'gta5' }
lua54 'yes'

name 'Interaction'
author 'Infames'
version '2.0.0-beta'

dependencies {
    '/onesync',
    'ox_lib',
    'kernel',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@kernel/sh_functions.lua'
}

files {
    'web/hint.html',
    'web/build/index.html',
    'web/build/assets/*.js',
    'web/build/assets/*.css',
}

client_scripts {
    "client/api.lua",
    "client/utils.lua",
	"client/magic.lua",
    "config.lua",
    "client/c-render.lua",
    "client/c-menus.lua",
    "client/c-core.lua",
    "client/c-main.lua",
    "client/events.lua",
    "client/brancard.lua",
    "client/trunk.lua",
    "client/hostage.lua",
    "client/tv.lua",
    "client/scenes.lua",
    "client/gui.lua",
    "client/bar.lua",
    "client/pelotas.lua",
    "client/sillas.lua",
    "client/pinchar.lua",
    "client/editor.lua",
    "client/boss.lua",
    "client/cargar.lua",
    "client/cityhall.lua"
}

server_scripts {
    "@oxmysql/lib/MySQL.lua",
    "config.lua",
    "server/server.lua",
    "server/brancard.lua",
    "server/trunk.lua",
    "server/hostage.lua",
    "server/tv.lua",
    "server/scenes.lua",
    "server/sillas.lua",
    "server/pinchar.lua",
    "server/boss.lua",
    "server/cargar.lua",
    "server/cityhall.lua",
    "server/json.lua"
}


export 'OpenMenu'
export 'OpenInput'
export 'MagicFunction'
