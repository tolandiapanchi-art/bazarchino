advancement revoke @s only bazarchino:wu
scoreboard players set #cartel_clic_wu bz_ret 0
execute if score #cartel_clic_wu bz_ret matches 0 unless predicate bazarchino:agachado run function bazarchino:cartel/clic_wu__r0
execute if score #cartel_clic_wu bz_ret matches 0 if score @s bz_neg matches 3.. run function bazarchino:cartel/clic_wu__r1
execute if score #cartel_clic_wu bz_ret matches 0 store result score #tengo bz_tmp run clear @s minecraft:emerald 0
execute if score #cartel_clic_wu bz_ret matches 0 unless score #tengo bz_tmp matches 64.. run function bazarchino:cartel/clic_wu__r2
execute if score #cartel_clic_wu bz_ret matches 0 run clear @s minecraft:emerald 64
execute if score #cartel_clic_wu bz_ret matches 0 run scoreboard players add @s bz_neg 1
execute if score #cartel_clic_wu bz_ret matches 0 run tellraw @s [{"text": "Señora Wu: ", "color": "gold", "bold": true}, {"text": "Trato hecho. Cobras cada mañana.", "color": "green", "bold": false}]
execute if score #cartel_clic_wu bz_ret matches 0 run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1
