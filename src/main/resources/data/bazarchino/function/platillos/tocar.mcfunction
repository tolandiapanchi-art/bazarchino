scoreboard players set @s bz_pcd 30
tag @s add bz_tocador
playsound bazarchino:platillos player @a ~ ~ ~ 2 1
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:explosion ~ ~0.5 ~ 2 0.2 2 0 10 force
function bazarchino:platillos/anillo
execute as @e[type=!#bazarchino:no_golpeable,tag=!bz_tabla,tag=!bz_tocador,distance=..5] at @s run function bazarchino:platillos/onda
tag @s remove bz_tocador
