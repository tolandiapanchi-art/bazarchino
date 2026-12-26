tag @s add bz_src
execute on passengers run data modify entity @s Rotation[0] set from entity @e[tag=bz_src,limit=1] Rotation[0]
tag @s remove bz_src
