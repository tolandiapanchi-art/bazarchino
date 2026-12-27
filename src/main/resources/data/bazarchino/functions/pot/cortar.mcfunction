scoreboard players set #pot_cortar bz_ret 0
execute if score #pot_cortar bz_ret matches 0 unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,scores={bz_grow=3600..}] run function bazarchino:pot/cortar__r0
execute if score #pot_cortar bz_ret matches 0 unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_coca] run loot spawn ~ ~1 ~ loot bazarchino:cosecha
execute if score #pot_cortar bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_coca] run loot spawn ~ ~1 ~ loot bazarchino:cosecha_coca
execute if score #pot_cortar bz_ret matches 0 run playsound minecraft:entity.sheep.shear block @a ~ ~ ~ 1 1
execute if score #pot_cortar bz_ret matches 0 run scoreboard players set @e[type=minecraft:interaction,tag=bz_sel,limit=1] bz_grow 0
execute if score #pot_cortar bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_tierra
execute if score #pot_cortar bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_semilla
execute if score #pot_cortar bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_agua
execute if score #pot_cortar bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_coca
execute if score #pot_cortar bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_speed
execute if score #pot_cortar bz_ret matches 0 run kill @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3]
execute if score #pot_cortar bz_ret matches 0 run data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.tag.CustomModelData set value 8970
execute if score #pot_cortar bz_ret matches 0 if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:desgaste
