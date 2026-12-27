schedule function bazarchino:aparecer 1200s replace
execute as @a[sort=random,limit=1] at @s if dimension minecraft:overworld unless entity @e[type=minecraft:villager,tag=chino_libre,distance=..500] if predicate bazarchino:chino_raro run function bazarchino:buscar_sitio
