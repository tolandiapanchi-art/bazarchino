execute store result score #vida bz_vida run data get entity @s Health
execute at @e[type=minecraft:marker,tag=bz_casa,limit=1] run function bazarchino:reponer
execute on passengers run kill @s
tp @s ~ -500 ~
kill @s
execute at @e[type=minecraft:marker,tag=bz_casa,limit=1] run forceload remove ~ ~
kill @e[type=minecraft:marker,tag=bz_casa]
