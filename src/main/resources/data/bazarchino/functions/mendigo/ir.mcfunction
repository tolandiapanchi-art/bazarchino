execute unless score @s bz_cid matches 1.. store result score @s bz_cid run scoreboard players add #ultimo bz_cid 1
execute as @e[type=minecraft:marker,tag=bz_cofre] if score @s bz_cid = @e[type=minecraft:villager,tag=bz_beni,limit=1] bz_cid run kill @s
tag @s remove bz_yendo
tag @s remove bz_en_cofre
scoreboard players set @s bz_ir 0
forceload remove ~ ~
execute align xyz positioned ~0.5 ~ ~0.5 run function bazarchino:mendigo/buscar
