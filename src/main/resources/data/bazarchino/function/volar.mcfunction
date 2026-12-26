execute as @a if score @s bz_id = @e[type=minecraft:item_display,tag=bz_actual,limit=1] bz_id run tag @s add bz_lanzador
function bazarchino:paso
execute if entity @s[tag=!bz_fin] at @s run function bazarchino:paso
execute if entity @s[tag=!bz_fin] at @s run function bazarchino:paso
scoreboard players remove @s bz_vida 1
execute if score @s bz_vida matches ..0 run tag @s add bz_fin
execute if entity @s[tag=bz_fin] at @s run function bazarchino:volver
tag @a remove bz_lanzador
