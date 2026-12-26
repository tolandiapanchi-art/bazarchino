execute if block ~ ~ ~ minecraft:dropper align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @e[type=minecraft:marker,tag=bz_mesa,distance=..0.3] run return run function bazarchino:mesa/crear
scoreboard players remove #rayo bz_prog 1
execute if score #rayo bz_prog matches 1.. positioned ^ ^ ^0.1 run function bazarchino:mesa/rayo
