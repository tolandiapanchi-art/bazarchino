tellraw @s {"text":"--- Maceta ---","color":"gold"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_tierra] run tellraw @s {"text": "✔ Tierra", "color": "green"}
execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_tierra] run tellraw @s {"text": "✘ Tierra", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_semilla] run tellraw @s {"text": "✔ Semilla", "color": "green"}
execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_semilla] run tellraw @s {"text": "✘ Semilla", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_agua] run tellraw @s {"text": "✔ Agua", "color": "green"}
execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_agua] run tellraw @s {"text": "✘ Agua", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_stand] run tellraw @s {"text": "✔ Soporte", "color": "green"}
execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_stand] run tellraw @s {"text": "✘ Soporte", "color": "red"}
execute if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_lamp] run tellraw @s {"text": "✔ Lámpara", "color": "green"}
execute unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_lamp] run tellraw @s {"text": "✘ Lámpara", "color": "red"}
