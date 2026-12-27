scoreboard players set #pot_semilla_coca bz_ret 0
execute if score #pot_semilla_coca bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_semilla] run function bazarchino:pot/semilla_coca__r0
execute if score #pot_semilla_coca bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_semilla
execute if score #pot_semilla_coca bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_coca
execute if score #pot_semilla_coca bz_ret matches 0 run scoreboard players set @e[type=minecraft:interaction,tag=bz_sel,limit=1] bz_grow 0
execute if score #pot_semilla_coca bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_potd","bz_d_planta"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:8990}}}
execute if score #pot_semilla_coca bz_ret matches 0 run playsound minecraft:item.crop.plant block @a ~ ~ ~ 1 1
execute if score #pot_semilla_coca bz_ret matches 0 if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
execute if score #pot_semilla_coca bz_ret matches 0 run function bazarchino:pot/lista
