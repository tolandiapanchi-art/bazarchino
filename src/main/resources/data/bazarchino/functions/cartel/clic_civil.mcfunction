advancement revoke @s only bazarchino:civil
tag @s add bz_vend
execute as @e[type=minecraft:villager,tag=bz_civil,distance=..7,sort=nearest,limit=1] at @s run function bazarchino:cartel/civil
tag @s remove bz_vend
