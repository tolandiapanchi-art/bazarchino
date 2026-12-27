scoreboard players set #mendigo_pedir bz_ret 0
execute if score #mendigo_pedir bz_ret matches 0 unless entity @s[nbt={SelectedItem:{id:"minecraft:emerald",Count:1b}}] run function bazarchino:mendigo/pedir__r0
execute if score #mendigo_pedir bz_ret matches 0 run item modify entity @s weapon.mainhand bazarchino:menos1
execute if score #mendigo_pedir bz_ret matches 0 run tag @e[tag=bz_beni] add bz_contratado
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players operation @e[tag=bz_beni] bz_due = @s bz_tel
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_stock 0
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_t3 0
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_g1 0
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_g2 0
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_g3 0
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_g4 0
execute if score #mendigo_pedir bz_ret matches 0 run scoreboard players set @e[tag=bz_beni] bz_g5 0
execute if score #mendigo_pedir bz_ret matches 0 run playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1
execute if score #mendigo_pedir bz_ret matches 0 run tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "¡Trato hecho! Dame cuero o Cigars (con ellos en la mano) y vendo 1 cada 3 minutos.", "color": "green", "bold": false}]
