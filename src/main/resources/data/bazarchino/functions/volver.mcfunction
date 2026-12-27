summon minecraft:item ~ ~ ~ {Tags:["bz_vuelta"],PickupDelay:0s,Item:{id:"minecraft:stone",Count:1b}}
data modify entity @e[type=minecraft:item,tag=bz_vuelta,limit=1] Item set from entity @s item
execute at @p[tag=bz_lanzador] run tp @e[type=minecraft:item,tag=bz_vuelta] ~ ~ ~
tag @e[type=minecraft:item,tag=bz_vuelta] remove bz_vuelta
kill @s
