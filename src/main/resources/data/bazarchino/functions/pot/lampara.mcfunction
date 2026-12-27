scoreboard players set #pot_lampara bz_ret 0
execute if score #pot_lampara bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_lamp] run function bazarchino:pot/lampara__r0
execute if score #pot_lampara bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_lamp
execute if score #pot_lampara bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_potd","bz_d_lamp"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:8978}}}
execute if score #pot_lampara bz_ret matches 0 if block ~ ~2 ~ minecraft:air run setblock ~ ~2 ~ minecraft:light[level=13]
execute if score #pot_lampara bz_ret matches 0 run playsound minecraft:block.beacon.activate block @a ~ ~ ~ 0.5 2
execute if score #pot_lampara bz_ret matches 0 run title @s actionbar {"text": "Luz encendida", "color": "light_purple"}
execute if score #pot_lampara bz_ret matches 0 if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
execute if score #pot_lampara bz_ret matches 0 run function bazarchino:pot/lista
