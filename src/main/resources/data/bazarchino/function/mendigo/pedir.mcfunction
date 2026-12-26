execute unless items entity @s weapon.mainhand minecraft:emerald run return run tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "Una monedita, por favor... Dame 1 esmeralda (en la mano) y hago los tratos por ti.", "color": "white", "bold": false}]
item modify entity @s weapon.mainhand bazarchino:menos1
tag @e[tag=bz_beni] add bz_contratado
scoreboard players operation @e[tag=bz_beni] bz_due = @s bz_tel
scoreboard players set @e[tag=bz_beni] bz_stock 0
scoreboard players set @e[tag=bz_beni] bz_t3 0
scoreboard players set @e[tag=bz_beni] bz_g1 0
scoreboard players set @e[tag=bz_beni] bz_g2 0
scoreboard players set @e[tag=bz_beni] bz_g3 0
scoreboard players set @e[tag=bz_beni] bz_g4 0
scoreboard players set @e[tag=bz_beni] bz_g5 0
playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1
tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "¡Trato hecho! Dame cuero o Cigars (con ellos en la mano) y vendo 1 cada 3 minutos.", "color": "green", "bold": false}]
