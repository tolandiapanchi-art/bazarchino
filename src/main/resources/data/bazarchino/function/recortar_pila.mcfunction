execute if score #c bz_n matches 1.. run scoreboard players operation #c bz_n -= #falta bz_n
execute if score #c bz_n matches 1.. store result entity @s Item.count int 1 run scoreboard players get #c bz_n
execute if score #c bz_n matches 1.. run scoreboard players set #falta bz_n 0
