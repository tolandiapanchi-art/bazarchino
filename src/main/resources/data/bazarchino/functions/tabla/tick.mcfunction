execute as @e[type=minecraft:villager,tag=bz_t_cigar] at @s run function bazarchino:tabla/convertir_cigar
execute as @e[type=minecraft:villager,tag=bz_t_pack] at @s run function bazarchino:tabla/convertir_pack
tag @e[type=minecraft:item_display,tag=mesa_pas] add bz_suelto
kill @e[type=minecraft:item_display,tag=mesa_pas,tag=bz_suelto]
