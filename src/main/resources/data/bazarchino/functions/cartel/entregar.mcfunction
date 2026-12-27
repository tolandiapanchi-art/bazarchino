scoreboard players set #cartel_entregar bz_ret 0
execute if score #cartel_entregar bz_ret matches 0 unless score @s bz_job matches 1.. run function bazarchino:cartel/entregar__r0
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 1 store result score #tengo bz_tmp run bzclear @s {bz:"cogollo"} 0
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 2 store result score #tengo bz_tmp run bzclear @s {bz:"envuelto"} 0
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 3 store result score #tengo bz_tmp run bzclear @s {bz:"cigar"} 0
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 4 store result score #tengo bz_tmp run bzclear @s {bz:"seta_baggie"} 0
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 5 store result score #tengo bz_tmp run bzclear @s {bz:"cocaine_baggie"} 0
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 6 store result score #tengo bz_tmp run bzclear @s {bz:"cristal_baggie"} 0
execute if score #cartel_entregar bz_ret matches 0 if score #tengo bz_tmp < @s bz_jobn run function bazarchino:cartel/entregar__r1
execute if score #cartel_entregar bz_ret matches 0 store result storage bazarchino:cartel job.c int 1 run scoreboard players get @s bz_jobn
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 1 run bzm bazarchino:cartel/quitar/1 with storage bazarchino:cartel job
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 2 run bzm bazarchino:cartel/quitar/2 with storage bazarchino:cartel job
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 3 run bzm bazarchino:cartel/quitar/3 with storage bazarchino:cartel job
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 4 run bzm bazarchino:cartel/quitar/4 with storage bazarchino:cartel job
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 5 run bzm bazarchino:cartel/quitar/5 with storage bazarchino:cartel job
execute if score #cartel_entregar bz_ret matches 0 if score @s bz_job matches 6 run bzm bazarchino:cartel/quitar/6 with storage bazarchino:cartel job
execute if score #cartel_entregar bz_ret matches 0 run scoreboard players operation #precio bz_tmp *= @s bz_jobn
execute if score #cartel_entregar bz_ret matches 0 store result storage bazarchino:cartel pago.n int 1 run scoreboard players get #precio bz_tmp
execute if score #cartel_entregar bz_ret matches 0 run bzm bazarchino:cartel/pagar with storage bazarchino:cartel pago
execute if score #cartel_entregar bz_ret matches 0 run scoreboard players operation @s bz_xp += #precio bz_tmp
execute if score #cartel_entregar bz_ret matches 0 run scoreboard players operation @s bz_xp += #precio bz_tmp
execute if score #cartel_entregar bz_ret matches 0 run scoreboard players set @s bz_job 0
execute if score #cartel_entregar bz_ret matches 0 run tellraw @s [{"text": "Don Ramiro: ", "color": "gold", "bold": true}, {"text": "Así me gusta. Eres de la familia.", "color": "green", "bold": false}]
