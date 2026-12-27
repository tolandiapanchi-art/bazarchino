clear @s minecraft:iron_ingot 10
scoreboard players remove @s bz_deuda 1
execute store result score #fe bz_wa run clear @s minecraft:iron_ingot 0
execute if score @s bz_deuda matches 1.. if score #fe bz_wa matches 10.. run function bazarchino:wa/pagar_una
