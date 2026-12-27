scoreboard players operation #v bz_vid = @s bz_vid
execute as @e[type=minecraft:item_display,tag=bz_veh_pas] if score @s bz_vid = #v bz_vid run function bazarchino:veh_seguir
execute on passengers run tag @s add bz_montado
