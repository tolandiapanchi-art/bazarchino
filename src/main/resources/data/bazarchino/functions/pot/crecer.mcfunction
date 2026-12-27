scoreboard players add @s bz_grow 1
execute if entity @s[tag=bz_speed] run scoreboard players add @s bz_grow 2
execute if score @s bz_grow matches 1200..1202 unless entity @s[tag=bz_coca] run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.tag.CustomModelData set value 8974
execute if score @s bz_grow matches 1200..1202 if entity @s[tag=bz_coca] run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.tag.CustomModelData set value 8991
execute if score @s bz_grow matches 2400..2402 unless entity @s[tag=bz_coca] run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.tag.CustomModelData set value 8975
execute if score @s bz_grow matches 2400..2402 if entity @s[tag=bz_coca] run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.tag.CustomModelData set value 8992
execute if score @s bz_grow matches 3600.. unless entity @s[tag=bz_coca] run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.tag.CustomModelData set value 8976
execute if score @s bz_grow matches 3600.. if entity @s[tag=bz_coca] run data modify entity @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3,limit=1] item.tag.CustomModelData set value 8993
