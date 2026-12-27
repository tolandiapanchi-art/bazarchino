execute if score @s bz_rjob matches 1 if score @s bz_rdir matches 0 rotated 0 0 run function bazarchino:robot/tunel
execute if score @s bz_rjob matches 1 if score @s bz_rdir matches 1 rotated 90 0 run function bazarchino:robot/tunel
execute if score @s bz_rjob matches 1 if score @s bz_rdir matches 2 rotated 180 0 run function bazarchino:robot/tunel
execute if score @s bz_rjob matches 1 if score @s bz_rdir matches 3 rotated -90 0 run function bazarchino:robot/tunel
execute if score @s bz_rjob matches 2 if score @s bz_rdir matches 0 rotated 0 0 run function bazarchino:robot/escalera
execute if score @s bz_rjob matches 2 if score @s bz_rdir matches 1 rotated 90 0 run function bazarchino:robot/escalera
execute if score @s bz_rjob matches 2 if score @s bz_rdir matches 2 rotated 180 0 run function bazarchino:robot/escalera
execute if score @s bz_rjob matches 2 if score @s bz_rdir matches 3 rotated -90 0 run function bazarchino:robot/escalera
execute if score @s bz_rjob matches 3 run function bazarchino:robot/zona
scoreboard players remove @s bz_rsteps 1
execute if score @s bz_rsteps matches ..0 if score @s bz_rjob matches 1..2 run function bazarchino:robot/fin
