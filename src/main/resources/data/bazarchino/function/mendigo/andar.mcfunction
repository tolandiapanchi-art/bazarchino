tag @s add bz_yo
execute as @e[type=minecraft:marker,tag=bz_cofre] if score @s bz_cid = @e[type=minecraft:villager,tag=bz_yo,limit=1] bz_cid run tag @s add bz_meta
tag @s remove bz_yo
execute unless entity @e[type=minecraft:marker,tag=bz_meta] run tag @s remove bz_yendo
execute at @e[type=minecraft:marker,tag=bz_meta,limit=1] unless block ~ ~ ~ #bazarchino:cofres run function bazarchino:mendigo/sin_cofre
execute if entity @s[tag=bz_yendo] run function bazarchino:mendigo/avanzar
execute if entity @s[tag=bz_en_cofre] run function bazarchino:mendigo/en_cofre
tag @e[type=minecraft:marker] remove bz_meta
