execute if entity @a[tag=bz_lanzador] run damage @s 6 minecraft:thrown by @p[tag=bz_lanzador]
execute unless entity @a[tag=bz_lanzador] run damage @s 6 minecraft:thrown
execute at @s run playsound minecraft:entity.player.attack.knockback player @a ~ ~ ~ 1 1
execute if entity @s[tag=chino] at @s run playsound bazarchino:enfadado neutral @a ~ ~ ~ 1 1
execute if entity @s[tag=china] at @s run function bazarchino:doblarse
tag @e[type=minecraft:item_display,tag=bz_actual] add bz_fin
