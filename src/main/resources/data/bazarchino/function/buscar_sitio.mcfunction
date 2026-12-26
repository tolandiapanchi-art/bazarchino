summon minecraft:marker ~ ~ ~ {Tags:["bz_punto"]}
spreadplayers ~ ~ 1 24 false @e[type=minecraft:marker,tag=bz_punto]
execute at @e[type=minecraft:marker,tag=bz_punto] run function bazarchino:crear
kill @e[type=minecraft:marker,tag=bz_punto]
