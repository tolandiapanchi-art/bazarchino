execute at @e[type=minecraft:marker,tag=bz_casa,limit=1] run function bazarchino:cerrar
execute at @e[type=minecraft:marker,tag=bz_casa,limit=1] run forceload remove ~ ~
kill @e[type=minecraft:marker,tag=bz_casa]
execute as @a[tag=bz_persig] run function bazarchino:terminar
