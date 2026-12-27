execute store result score #tengo bz_tmp run clear @s minecraft:emerald 0
scoreboard players set #cartel_tregua bz_ret 0
execute if score #cartel_tregua bz_ret matches 0 unless score #tengo bz_tmp matches 16.. run function bazarchino:cartel/tregua__r0
execute if score #cartel_tregua bz_ret matches 0 run clear @s minecraft:emerald 16
execute if score #cartel_tregua bz_ret matches 0 run scoreboard players set @s bz_tregua 72000
execute if score #cartel_tregua bz_ret matches 0 run kill @e[type=minecraft:vindicator,tag=bz_sicario]
execute if score #cartel_tregua bz_ret matches 0 run tellraw @s [{"text": "Don Ramiro: ", "color": "gold", "bold": true}, {"text": "Tres días sin que mis chicos te toquen.", "color": "green", "bold": false}]
execute if score #cartel_tregua bz_ret matches 0 as @e[type=minecraft:vindicator,tag=bz_dummy] at @s run tp @s ~ -200 ~
