scoreboard players set #van_mover bz_ret 0
execute if score #van_mover bz_ret matches 0 unless block ^ ^0.5 ^3 #minecraft:replaceable if block ^ ^1.5 ^3 #minecraft:replaceable if block ^ ^2.5 ^3 #minecraft:replaceable run function bazarchino:van/mover__r0
execute if score #van_mover bz_ret matches 0 unless block ^ ^0.5 ^3 #minecraft:replaceable run function bazarchino:van/mover__r1
execute if score #van_mover bz_ret matches 0 if block ^ ^-1 ^3 minecraft:water run function bazarchino:van/mover__r1
execute if score #van_mover bz_ret matches 0 if block ~ ~-0.2 ~ #minecraft:replaceable run function bazarchino:van/mover__r2
execute if score #van_mover bz_ret matches 0 run tp @s ^ ^ ^0.08 ~ 0
