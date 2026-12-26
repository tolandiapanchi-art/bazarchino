execute as @e[type=minecraft:villager,tag=bz_tabla_new,tag=bz_t_cigar] at @s run function bazarchino:tabla/cigar
execute as @e[type=minecraft:villager,tag=bz_tabla_new,tag=bz_t_pack] at @s run function bazarchino:tabla/pack
execute as @e[type=minecraft:villager,tag=bz_tabla] at @s run function bazarchino:girar
tag @e[type=minecraft:item_display,tag=mesa_pas] add bz_suelto
execute as @e[type=minecraft:villager,tag=bz_tabla] on passengers run tag @s remove bz_suelto
kill @e[type=minecraft:item_display,tag=mesa_pas,tag=bz_suelto]
