execute if score #c5 bz_est matches 2 run scoreboard players set #c5 bz_est 0
execute if score #c1 bz_est matches 2 run scoreboard players set #c1 bz_est 0
execute if score #c2 bz_est matches 2 run scoreboard players set #c2 bz_est 0
execute if score #c3 bz_est matches 2 run scoreboard players set #c3 bz_est 0
execute if score #c4 bz_est matches 2 run scoreboard players set #c4 bz_est 0
tag @s remove bz_entrega
bossbar set bazarchino:tiempo visible false
tp @e[type=minecraft:villager,tag=bz_cliente] ~ -500 ~
kill @e[type=minecraft:villager,tag=bz_cliente]
execute at @e[type=minecraft:marker,tag=bz_cita] run forceload remove ~ ~
kill @e[type=minecraft:marker,tag=bz_cita]
scoreboard players add #ver bz_ver 1
kill @e[type=minecraft:marker,tag=bz_pedido]
