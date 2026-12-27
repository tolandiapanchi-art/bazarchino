execute store result score #s bz_wa run random value 1..4
execute if score #s bz_wa matches 1 at @e[type=minecraft:marker,tag=bz_calle,distance=..120,sort=random,limit=1] positioned ^12 ^ ^-4 run summon minecraft:marker ~ ~ ~ {Tags:["bz_cita"]}
execute if score #s bz_wa matches 2 at @e[type=minecraft:marker,tag=bz_calle,distance=..120,sort=random,limit=1] positioned ^-12 ^ ^-4 run summon minecraft:marker ~ ~ ~ {Tags:["bz_cita"]}
execute if score #s bz_wa matches 3 at @e[type=minecraft:marker,tag=bz_calle,distance=..120,sort=random,limit=1] positioned ^7 ^ ^-11 run summon minecraft:marker ~ ~ ~ {Tags:["bz_cita"]}
execute if score #s bz_wa matches 4 at @e[type=minecraft:marker,tag=bz_calle,distance=..120,sort=random,limit=1] positioned ^-7 ^ ^-11 run summon minecraft:marker ~ ~ ~ {Tags:["bz_cita"]}
execute at @e[type=minecraft:marker,tag=bz_cita] run spreadplayers ~ ~ 0 3 false @e[type=minecraft:marker,tag=bz_cita]
