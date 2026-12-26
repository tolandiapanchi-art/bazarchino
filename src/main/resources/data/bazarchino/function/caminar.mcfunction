execute unless entity @e[type=minecraft:marker,tag=bz_calle,distance=..7] facing entity @e[type=minecraft:marker,tag=bz_calle,sort=nearest,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.1 ~ ~
execute if entity @e[type=minecraft:marker,tag=bz_calle,distance=..7] run tp @s ^ ^ ^0.08
