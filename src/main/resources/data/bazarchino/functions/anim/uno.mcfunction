execute store result score @s bz_x on vehicle run data get entity @s Pos[0] 100
execute store result score @s bz_z on vehicle run data get entity @s Pos[2] 100
scoreboard players operation #dx bz_x = @s bz_x
scoreboard players operation #dx bz_x -= @s bz_px
scoreboard players operation #dz bz_x = @s bz_z
scoreboard players operation #dz bz_x -= @s bz_pz
scoreboard players operation @s bz_px = @s bz_x
scoreboard players operation @s bz_pz = @s bz_z
scoreboard players remove @s[scores={bz_mov=1..}] bz_mov 1
execute unless score #dx bz_x matches -1..1 run scoreboard players set @s bz_mov 4
execute unless score #dz bz_x matches -1..1 run scoreboard players set @s bz_mov 4
scoreboard players add @s bz_fase 0
execute if score @s bz_mov matches 1.. run scoreboard players add @s bz_fase 1
execute unless score @s bz_mov matches 1.. run scoreboard players set @s bz_fase 0
execute if score @s bz_fase matches 16.. run scoreboard players set @s bz_fase 0
scoreboard players set #f bz_x 0
execute if score @s bz_fase matches 2..3 run scoreboard players set #f bz_x 1
execute if score @s bz_fase matches 4..5 run scoreboard players set #f bz_x 2
execute if score @s bz_fase matches 6..7 run scoreboard players set #f bz_x 1
execute if score @s bz_fase matches 10..11 run scoreboard players set #f bz_x 3
execute if score @s bz_fase matches 12..13 run scoreboard players set #f bz_x 4
execute if score @s bz_fase matches 14..15 run scoreboard players set #f bz_x 3
scoreboard players add @s bz_frame 0
execute unless score @s bz_frame = #f bz_x run function bazarchino:anim/poner
