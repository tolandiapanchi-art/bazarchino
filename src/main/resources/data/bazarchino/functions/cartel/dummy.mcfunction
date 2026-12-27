scoreboard players remove @s bz_vivo 1
scoreboard players set #cartel_dummy bz_ret 0
execute if score #cartel_dummy bz_ret matches 0 if score @s bz_vivo matches ..0 run function bazarchino:cartel/dummy__r0
execute if score #cartel_dummy bz_ret matches 0 run function bazarchino:ia/mover
