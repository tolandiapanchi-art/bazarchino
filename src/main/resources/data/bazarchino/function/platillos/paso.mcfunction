execute if entity @s[tag=!bz_tabla,tag=!bz_regreso] at @s unless block ^ ^ ^0.5 #bazarchino:atravesable run tag @s add bz_regreso
execute if entity @s[tag=!bz_regreso] at @s run tp @s ^ ^ ^0.5
execute if entity @s[tag=bz_regreso] at @s facing entity @p[tag=bz_dueno] eyes run tp @s ^ ^ ^0.6
execute at @s positioned ~ ~-1 ~ as @e[type=!#bazarchino:no_golpeable,tag=!bz_dueno,distance=..1.3] run damage @s 4 minecraft:player_attack by @p[tag=bz_dueno]
execute if entity @s[tag=bz_regreso] at @s positioned ~ ~-1.6 ~ if entity @p[tag=bz_dueno,distance=..1.3] run tag @s add bz_fin
