execute store result score @s bz_vid run scoreboard players add #ultimo bz_vid 1
execute if entity @s[tag=bz_moto] run function bazarchino:veh_modelo_moto
execute if entity @s[tag=bz_coche] run function bazarchino:veh_modelo_coche
scoreboard players operation @e[type=minecraft:item_display,tag=bz_nuevo_v] bz_vid = @s bz_vid
tag @e[type=minecraft:item_display] remove bz_nuevo_v
