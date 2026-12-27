tag @s remove bz_persig
tag @s remove bz_cogio
tag @s remove bz_pillado
scoreboard players set @s bz_muerte 0
stopsound @s master bazarchino:entero
execute unless entity @a[tag=bz_persig] as @e[type=minecraft:vindicator,tag=bz_perseguidor] at @s run function bazarchino:volver_casa
