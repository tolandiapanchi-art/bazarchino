execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_semilla] run return run title @s actionbar {"text": "Primero tierra y semilla", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_agua] run return run title @s actionbar {"text": "Ya está regada", "color": "red"}
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_agua
data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.components."minecraft:custom_model_data" set value 8972
particle minecraft:splash ~ ~0.7 ~ 0.2 0.05 0.2 0 40
playsound minecraft:item.bucket.empty block @a ~ ~ ~ 1 1
execute if entity @s[gamemode=!creative] run item replace entity @s weapon.mainhand with minecraft:bucket
title @s actionbar {"text": "Regada. Necesita un soporte con lámpara para crecer", "color": "aqua"}
