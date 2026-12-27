scoreboard players set #cartel_contrato bz_ret 0
execute if score #cartel_contrato bz_ret matches 0 if score @s bz_trato matches 3 run function bazarchino:cartel/contrato__r0
execute if score #cartel_contrato bz_ret matches 0 unless score @s bz_trato matches 2 run function bazarchino:cartel/contrato__r1
execute if score #cartel_contrato bz_ret matches 0 if score @s bz_job matches 1.. run function bazarchino:cartel/contrato__r2
execute if score #cartel_contrato bz_ret matches 0 store result score @s bz_job run random value 1..3
execute if score #cartel_contrato bz_ret matches 0 if score @s bz_rango matches 3.. store result score @s bz_job run random value 1..6
execute if score #cartel_contrato bz_ret matches 0 store result score @s bz_jobn run random value 4..10
execute if score #cartel_contrato bz_ret matches 0 run function bazarchino:cartel/recordar
