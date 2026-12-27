scoreboard players set #pot_regar bz_ret 0
execute if score #pot_regar bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_agua] run function bazarchino:pot/regar__r0
execute if score #pot_regar bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_agua
execute if score #pot_regar bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_tierra] run data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.tag.CustomModelData set value 8972
execute if score #pot_regar bz_ret matches 0 run particle minecraft:splash ~ ~0.7 ~ 0.2 0.05 0.2 0 40
execute if score #pot_regar bz_ret matches 0 run playsound minecraft:item.bucket.empty block @a ~ ~ ~ 1 1
execute if score #pot_regar bz_ret matches 0 if entity @s[gamemode=!creative] run item replace entity @s weapon.mainhand with minecraft:bucket
execute if score #pot_regar bz_ret matches 0 run function bazarchino:pot/lista
