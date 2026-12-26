execute unless score @s bz_id matches 1.. store result score @s bz_id run scoreboard players add #ultimo bz_id 1
tag @s add bz_lanzador
execute at @s anchored eyes positioned ^ ^ ^0.3 summon minecraft:item_display run function bazarchino:proyectil
item replace entity @s weapon.mainhand with minecraft:air
playsound minecraft:entity.snowball.throw player @a ~ ~ ~ 1 0.7
tag @s remove bz_lanzador
