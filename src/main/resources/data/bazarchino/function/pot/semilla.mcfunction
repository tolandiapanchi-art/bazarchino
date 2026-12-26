execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_tierra] run return run title @s actionbar {"text": "Primero pon tierra", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_semilla] run return run title @s actionbar {"text": "Ya hay una semilla", "color": "red"}
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_semilla
scoreboard players set @e[type=minecraft:interaction,tag=bz_sel,limit=1] bz_grow 0
summon minecraft:item_display ~ ~ ~ {Tags:["bz_potd","bz_d_planta"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8973}}}
playsound minecraft:item.crop.plant block @a ~ ~ ~ 1 1
title @s actionbar {"text": "Ahora riégala con un cubo de agua", "color": "green"}
execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
