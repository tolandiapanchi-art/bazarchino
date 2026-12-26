execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_tierra] run return run title @s actionbar {"text": "La maceta ya tiene tierra", "color": "red"}
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_tierra
data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.components."minecraft:custom_model_data" set value 8971
playsound minecraft:item.hoe.till block @a ~ ~ ~ 1 0.8
title @s actionbar {"text": "Ahora la semilla", "color": "green"}
execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
