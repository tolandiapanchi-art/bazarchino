execute store result score @s bz_emb run random value 9000..18000
execute unless score @s bz_xp matches 150.. run return 0
execute if score @s bz_tregua matches 1.. run return 0
execute if entity @s[gamemode=creative] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless dimension minecraft:overworld run return 0
execute store result score #hora bz_tmp run time query daytime
execute unless score #hora bz_tmp matches 13000..22500 run return 0
execute if entity @e[type=minecraft:villager,tag=bz_don,distance=..40] run return 0
execute at @s rotated ~ 0 positioned ^3 ^ ^-9 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:cartel/sicario_crear
execute at @s rotated ~ 0 positioned ^-3 ^ ^-9 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:cartel/sicario_crear
title @s actionbar {"text": "Te están siguiendo... (Don Ramiro vende treguas)", "color": "red"}
