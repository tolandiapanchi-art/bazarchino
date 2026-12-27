scoreboard players add @s bz_ir 1
execute if score @s bz_ir matches ..99 run return 0
scoreboard players set @s bz_ir 0
scoreboard players set #coge bz_stock 0
execute at @e[type=minecraft:marker,tag=bz_meta,limit=1] run function bazarchino:mendigo/vaciar_todo
execute if score #coge bz_stock matches 1.. run function bazarchino:mendigo/cogido
execute at @s if score @s bz_stock matches 1.. run forceload add ~ ~
