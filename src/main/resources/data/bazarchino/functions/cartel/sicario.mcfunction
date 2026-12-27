scoreboard players remove @s bz_vivo 1
scoreboard players set #cartel_sicario bz_ret 0
execute if score #cartel_sicario bz_ret matches 0 if score @s bz_vivo matches ..0 run function bazarchino:cartel/sicario__r0
execute if score #cartel_sicario bz_ret matches 0 run function bazarchino:ia/mover
