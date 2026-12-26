execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_stand] run return run title @s actionbar {"text": "Primero pon el soporte", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_lamp] run return run title @s actionbar {"text": "Ya tiene lámpara", "color": "red"}
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_lamp
summon minecraft:item_display ~ ~ ~ {Tags:["bz_potd","bz_d_lamp"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8978}}}
execute if block ~ ~2 ~ minecraft:air run setblock ~ ~2 ~ minecraft:light[level=13]
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 0.5 2
title @s actionbar {"text": "Luz encendida", "color": "light_purple"}
execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
