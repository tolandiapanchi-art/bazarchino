execute if block ~ ~-0.01 ~ #bazarchino:paso run tp @s ~ ~-0.25 ~
scoreboard players add @s bz_ir 1
execute at @s facing entity @e[type=minecraft:marker,tag=bz_meta,limit=1] feet rotated ~ 0 run function bazarchino:mendigo/paso
execute if score @s bz_ir matches 300.. at @e[type=minecraft:marker,tag=bz_meta,limit=1] run function bazarchino:mendigo/saltar
execute at @s if entity @e[type=minecraft:marker,tag=bz_meta,distance=..1.8] run function bazarchino:mendigo/llegar
