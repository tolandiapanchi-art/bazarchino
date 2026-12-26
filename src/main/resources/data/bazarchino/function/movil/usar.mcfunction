execute unless score @s bz_tel matches 1.. store result score @s bz_tel run scoreboard players add #ultimo bz_tel 1
scoreboard players operation #tel bz_tel = @s bz_tel
scoreboard players set #hay bz_tel 0
execute as @e[type=minecraft:chest_boat,tag=bz_movil] if score @s bz_tel = #tel bz_tel run scoreboard players set #hay bz_tel 1
execute if score #hay bz_tel matches 0 anchored eyes positioned ^ ^ ^1.8 positioned ~ ~-0.28 ~ run function bazarchino:movil/crear
execute anchored eyes positioned ^ ^ ^1.8 positioned ~ ~-0.28 ~ as @e[type=minecraft:chest_boat,tag=bz_movil] if score @s bz_tel = #tel bz_tel run function bazarchino:movil/seguir
