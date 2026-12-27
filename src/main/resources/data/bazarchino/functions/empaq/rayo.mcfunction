scoreboard players set #empaq_rayo bz_ret 0
execute if score #empaq_rayo bz_ret matches 0 if block ~ ~ ~ minecraft:dropper align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @e[type=minecraft:marker,tag=bz_empaq,distance=..0.3] unless entity @e[type=minecraft:marker,tag=bz_mesa,distance=..0.3] run function bazarchino:empaq/rayo__r0
execute if score #empaq_rayo bz_ret matches 0 run scoreboard players remove #rayo bz_prog 1
execute if score #empaq_rayo bz_ret matches 0 if score #rayo bz_prog matches 1.. positioned ^ ^ ^0.1 run function bazarchino:empaq/rayo
