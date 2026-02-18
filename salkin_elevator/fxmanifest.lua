fx_version 'cerulean'
game 'gta5'

description 'Advanced OX Elevator'
author 'SALKIN.G'
version '1.0'


-- Hier muss @ox_lib/init.lua hinzugefügt werden!
client_scripts {
    '@ox_lib/init.lua', 
    'config.lua',
    'client.lua'
}

dependencies {
    'ox_lib',
    'ox_target'
}