execute at @s unless block ^ ^ ^0.5 #bazarchino:atravesable run tag @s add bz_fin
execute if entity @s[tag=bz_fin] run return 0
execute at @s run tp @s ^ ^ ^0.5
execute at @s positioned ~ ~-1 ~ as @e[type=!#bazarchino:no_golpeable,tag=!bz_lanzador,distance=..1.2,sort=nearest,limit=1] run function bazarchino:golpe
