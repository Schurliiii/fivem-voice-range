
fx_version 'cerulean'
games { 'gta5' }
author 'discord.gg/WxdVfZvHnR'
description 'FiveM Script zur Anzeige und Visualisierung der aktuellen Sprachreichweite eines Spielers.'
lua54 'yes'

client_scripts {
	'client/*',
    'config/cl.config.lua'
}

dependencies {
	'pma-voice',
    '/server:6129',
    '/onesync',
}