clear @s minecraft:emerald 10
scoreboard players remove @s bz_cdeuda 1
execute store result score #di bz_wa run clear @s minecraft:emerald 0
execute if score @s bz_cdeuda matches 1.. if score #di bz_wa matches 10.. run function bazarchino:wa/coca_pagar_una
