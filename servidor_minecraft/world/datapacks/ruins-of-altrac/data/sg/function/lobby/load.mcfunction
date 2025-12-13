scoreboard players operation $state gamestate = $lobby gamestate
scoreboard players set $Count lobbyCountdown -1
scoreboard players reset * adminTeleportCooldown
scoreboard players set $Cooldown adminTeleportCooldown 200
scoreboard players set $EntityLoad lobbyVar 0
scoreboard players set $EntityLoadTimer lobbyVar 0
schedule clear sg:lobby/countdown

gamerule fall_damage false
gamerule show_death_messages false
gamerule natural_health_regeneration true
difficulty easy

function sg:game/logic/border/set_lobby
function sg:general/teams/friendly_fire_on
#the rest of the inits are in lobby/markers/delayed_load