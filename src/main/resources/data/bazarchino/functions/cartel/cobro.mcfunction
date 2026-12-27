scoreboard players operation @s bz_pago = #dia bz_tmp
execute if score @s bz_neg matches 1.. run give @s minecraft:emerald 6
execute if score @s bz_neg matches 2.. run give @s minecraft:emerald 6
execute if score @s bz_neg matches 3.. run give @s minecraft:emerald 6
execute if score @s bz_neg matches 1.. run tellraw @s [{"text": "Señora Wu: ", "color": "gold", "bold": true}, {"text": "Dinero limpio entregado. Recién planchado.", "color": "green", "bold": false}]
