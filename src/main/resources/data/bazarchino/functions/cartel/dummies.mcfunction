# vuelve cada 5-10 minutos
execute store result score @s bz_dtimer run random value 6000..12000
execute if entity @s[gamemode=creative] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless dimension minecraft:overworld run return 0
execute if score @s bz_tregua matches 1.. run return 0
execute if entity @e[type=minecraft:vindicator,tag=bz_dummy,distance=..48] run return 0
# si no hay hueco, reintenta en 30 s
scoreboard players set #hay bz_tmp 0
execute at @s rotated ~ 0 positioned ^3 ^ ^-8 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:cartel/dummy_crear
execute at @s rotated ~ 0 positioned ^-3 ^ ^-8 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:cartel/dummy_crear
execute if score #hay bz_tmp matches 0 at @s rotated ~ 0 positioned ^ ^ ^8 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:cartel/dummy_crear
scoreboard players set #cartel_dummies bz_ret 0
execute if score #cartel_dummies bz_ret matches 0 if score #hay bz_tmp matches 0 run function bazarchino:cartel/dummies__r0
execute if score #cartel_dummies bz_ret matches 0 run title @s actionbar {"text": "Los Cartel Dummies vienen a por ti: le dijiste que no a Don Ramiro", "color": "red"}
