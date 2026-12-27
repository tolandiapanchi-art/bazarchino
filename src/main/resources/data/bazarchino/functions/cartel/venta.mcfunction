execute store result score #dia bz_tmp run time query day
scoreboard players set #cartel_venta bz_ret 0
execute if score #cartel_venta bz_ret matches 0 if score @s bz_compra = #dia bz_tmp run function bazarchino:cartel/venta__r0
execute if score #cartel_venta bz_ret matches 0 run scoreboard players operation @s bz_compra = #dia bz_tmp
execute if score #cartel_venta bz_ret matches 0 run item modify entity @p[tag=bz_vend] weapon.mainhand bazarchino:menos1
execute if score #cartel_venta bz_ret matches 0 run scoreboard players add @s bz_lealtad 1
execute if score #cartel_venta bz_ret matches 0 if score #mix bz_tmp matches 1.. run scoreboard players add #precio bz_tmp 2
execute if score #cartel_venta bz_ret matches 0 if score @s bz_lealtad matches 5.. run scoreboard players add #precio bz_tmp 1
execute if score #cartel_venta bz_ret matches 0 store result storage bazarchino:cartel pago.n int 1 run scoreboard players get #precio bz_tmp
execute if score #cartel_venta bz_ret matches 0 as @p[tag=bz_vend] at @s run bzm bazarchino:cartel/pagar with storage bazarchino:cartel pago
execute if score #cartel_venta bz_ret matches 0 run scoreboard players add #precio bz_tmp 2
execute if score #cartel_venta bz_ret matches 0 run scoreboard players operation @p[tag=bz_vend] bz_xp += #precio bz_tmp
execute if score #cartel_venta bz_ret matches 0 run particle minecraft:happy_villager ~ ~1.5 ~ 0.4 0.4 0.4 0 10
