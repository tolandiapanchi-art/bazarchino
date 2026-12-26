tag @s add bz_persig
scoreboard players set @s bz_t 1200
scoreboard players set @s bz_a 0
scoreboard players set @s bz_muerte 0
execute unless entity @e[type=minecraft:vindicator,tag=bz_perseguidor] as @e[tag=chino,distance=..40,sort=nearest,limit=1] at @s run function bazarchino:salir
execute if entity @e[type=minecraft:vindicator,tag=bz_perseguidor] run title @s actionbar {"text":"¡Chino Li te persigue!","color":"red","bold":true}
execute unless entity @e[type=minecraft:vindicator,tag=bz_perseguidor] run tag @s remove bz_persig
