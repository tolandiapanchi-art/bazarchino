execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,scores={bz_grow=3600..}] run return run title @s actionbar {"text": "Todavía no está lista", "color": "red"}
loot spawn ~ ~1 ~ loot bazarchino:cosecha
playsound minecraft:entity.sheep.shear block @a ~ ~ ~ 1 1
scoreboard players set @e[type=minecraft:interaction,tag=bz_sel,limit=1] bz_grow 0
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_tierra
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_semilla
tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] remove bz_agua
kill @e[type=minecraft:item_display,tag=bz_d_planta,distance=..0.3]
data modify entity @e[type=minecraft:item_display,tag=bz_d_pot,distance=..0.3,limit=1] item.components."minecraft:custom_model_data" set value 8970
execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:desgaste
