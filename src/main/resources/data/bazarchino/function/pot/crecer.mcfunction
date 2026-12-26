scoreboard players add @s bz_grow 1
execute if score @s bz_grow matches 1200 run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.components."minecraft:custom_model_data" set value 8974
execute if score @s bz_grow matches 2400 run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.components."minecraft:custom_model_data" set value 8975
execute if score @s bz_grow matches 3600 run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.components."minecraft:custom_model_data" set value 8976
