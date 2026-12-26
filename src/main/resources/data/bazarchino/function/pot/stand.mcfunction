execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_stand] run return run title @s actionbar {"text": "Ya tiene soporte", "color": "red"}
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_stand
summon minecraft:item_display ~ ~ ~ {Tags:["bz_potd","bz_d_stand"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8977}}}
playsound minecraft:block.anvil.place block @a ~ ~ ~ 0.4 1.6
title @s actionbar {"text": "Soporte puesto. Ahora la lámpara", "color": "green"}
execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
