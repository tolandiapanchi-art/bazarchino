execute as @e[type=minecraft:marker,tag=bz_pot_new] at @s align xyz positioned ~0.5 ~ ~0.5 run function bazarchino:pot/crear
execute as @e[type=minecraft:interaction,tag=bz_pot] at @s if data entity @s interaction run function bazarchino:pot/clic
execute as @e[type=minecraft:interaction,tag=bz_pot] at @s if data entity @s attack run function bazarchino:pot/romper
execute as @e[type=minecraft:interaction,tag=bz_pot,tag=bz_tierra,tag=bz_semilla,tag=bz_agua,tag=bz_stand,tag=bz_lamp,scores={bz_grow=..3599}] at @s run function bazarchino:pot/crecer
execute at @e[type=minecraft:interaction,tag=bz_pot,tag=bz_lamp] run particle minecraft:witch ~ ~1.6 ~ 0.25 0.2 0.25 0 1
