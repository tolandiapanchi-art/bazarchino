scoreboard players set #pot_tierra bz_ret 0
execute if score #pot_tierra bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_tierra] run function bazarchino:pot/tierra__r0
execute if score #pot_tierra bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_tierra
execute if score #pot_tierra bz_ret matches 0 run data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.tag.CustomModelData set value 8971
execute if score #pot_tierra bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_agua] run data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.tag.CustomModelData set value 8972
execute if score #pot_tierra bz_ret matches 0 run playsound minecraft:item.hoe.till block @a ~ ~ ~ 1 0.8
execute if score #pot_tierra bz_ret matches 0 if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
execute if score #pot_tierra bz_ret matches 0 run function bazarchino:pot/lista
