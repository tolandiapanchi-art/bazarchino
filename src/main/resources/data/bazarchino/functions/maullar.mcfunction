execute store result score @s bz_r run random value 1..4
execute if score @s bz_r matches 1 at @s run playsound minecraft:entity.cat.ambient player @s ~ ~ ~ 1 1.3
execute if score @s bz_r matches 1 run give @s minecraft:emerald 1
