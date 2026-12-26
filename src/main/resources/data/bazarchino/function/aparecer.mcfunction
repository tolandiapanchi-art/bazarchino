schedule function bazarchino:aparecer 60s replace
execute as @a[sort=random,limit=1] at @s if dimension minecraft:overworld unless entity @e[type=minecraft:villager,tag=chino_libre,distance=..160] run function bazarchino:buscar_sitio
