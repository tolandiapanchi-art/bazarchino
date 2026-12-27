execute as @e[type=minecraft:item_display,tag=bz_van,limit=1] at @s unless entity @a[distance=..8] run function bazarchino:van/mover
execute at @e[type=minecraft:item_display,tag=bz_van,limit=1] run tp @e[type=minecraft:villager,tag=bz_yababa] ^ ^1.2 ^ ~90 0
execute at @e[type=minecraft:item_display,tag=bz_van,limit=1] run tp @e[type=minecraft:text_display,tag=bz_vant1] ^1.3 ^1.1 ^-0.3 ~-90 0
execute at @e[type=minecraft:item_display,tag=bz_van,limit=1] run tp @e[type=minecraft:text_display,tag=bz_vant2] ^-1.3 ^1.1 ^-0.3 ~90 0
scoreboard players add #van bz_est 1
execute if score #van bz_est matches 1200.. unless entity @e[tag=bz_van] run function bazarchino:van/buscar
execute if score #van bz_est matches 1200.. run scoreboard players set #van bz_est 0
