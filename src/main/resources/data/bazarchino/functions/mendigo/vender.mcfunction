scoreboard players set @s bz_t3 0
scoreboard players remove @s bz_stock 1
execute store result score @s bz_r run random value 1..5
execute if score @s bz_r matches 1 run scoreboard players add @s bz_g1 8
execute if score @s bz_r matches 2 run scoreboard players add @s bz_g2 12
execute if score @s bz_r matches 3 run scoreboard players add @s bz_g3 10
execute if score @s bz_r matches 4 run scoreboard players add @s bz_g4 2
execute if score @s bz_r matches 5 run scoreboard players add @s bz_g5 30
scoreboard players operation #tel bz_tel = @s bz_due
execute as @a if score @s bz_tel = #tel bz_tel run tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "(WhatsApp) He vendido 1. Pásate a por lo tuyo.", "color": "green", "bold": false}]
execute if score @s bz_stock matches ..0 run forceload remove ~ ~
