execute as @e[type=minecraft:marker,tag=bz_reja,distance=..24] at @s run function bazarchino:poner_reja
execute as @e[type=minecraft:marker,tag=bz_reja,distance=..24] at @s run function bazarchino:poner_reja
playsound minecraft:block.iron_door.close block @a ~ ~ ~ 2 0.6
tellraw @a[distance=..30] {"text":"¡La verja del bazar se ha cerrado!","color":"red"}
