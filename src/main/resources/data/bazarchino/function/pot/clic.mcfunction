tag @s add bz_sel
execute on target at @e[type=minecraft:interaction,tag=bz_sel,limit=1] run function bazarchino:pot/usar
data remove entity @s interaction
tag @s remove bz_sel
