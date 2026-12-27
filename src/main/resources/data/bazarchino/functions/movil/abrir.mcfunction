item modify entity @s weapon.mainhand bazarchino:movil/base
execute if entity @s[tag=bz_con1] if score #c1 bz_est matches 0 run item modify entity @s weapon.mainhand bazarchino:movil/c1_0
execute if entity @s[tag=bz_con1] if score #c1 bz_est matches 1 run item modify entity @s weapon.mainhand bazarchino:movil/c1_1
execute if entity @s[tag=bz_con1] if score #c1 bz_est matches 2 run item modify entity @s weapon.mainhand bazarchino:movil/c1_2
execute if entity @s[tag=bz_con1] if score #c1 bz_est matches 3 run item modify entity @s weapon.mainhand bazarchino:movil/c1_3
execute if entity @s[tag=bz_con1] if score #c1 bz_est matches 4 run item modify entity @s weapon.mainhand bazarchino:movil/c1_4
execute if entity @s[tag=bz_con2] if score #c2 bz_est matches 0 run item modify entity @s weapon.mainhand bazarchino:movil/c2_0
execute if entity @s[tag=bz_con2] if score #c2 bz_est matches 1 run item modify entity @s weapon.mainhand bazarchino:movil/c2_1
execute if entity @s[tag=bz_con2] if score #c2 bz_est matches 2 run item modify entity @s weapon.mainhand bazarchino:movil/c2_2
execute if entity @s[tag=bz_con2] if score #c2 bz_est matches 3 run item modify entity @s weapon.mainhand bazarchino:movil/c2_3
execute if entity @s[tag=bz_con2] if score #c2 bz_est matches 4 run item modify entity @s weapon.mainhand bazarchino:movil/c2_4
execute if entity @s[tag=bz_con3] if score #c3 bz_est matches 0 run item modify entity @s weapon.mainhand bazarchino:movil/c3_0
execute if entity @s[tag=bz_con3] if score #c3 bz_est matches 1 run item modify entity @s weapon.mainhand bazarchino:movil/c3_1
execute if entity @s[tag=bz_con3] if score #c3 bz_est matches 2 run item modify entity @s weapon.mainhand bazarchino:movil/c3_2
execute if entity @s[tag=bz_con3] if score #c3 bz_est matches 3 run item modify entity @s weapon.mainhand bazarchino:movil/c3_3
execute if entity @s[tag=bz_con3] if score #c3 bz_est matches 4 run item modify entity @s weapon.mainhand bazarchino:movil/c3_4
execute if entity @s[tag=bz_con4] if score #c4 bz_est matches 0 run item modify entity @s weapon.mainhand bazarchino:movil/c4_0
execute if entity @s[tag=bz_con4] if score #c4 bz_est matches 1 run item modify entity @s weapon.mainhand bazarchino:movil/c4_1
execute if entity @s[tag=bz_con4] if score #c4 bz_est matches 2 run item modify entity @s weapon.mainhand bazarchino:movil/c4_2
execute if entity @s[tag=bz_con4] if score #c4 bz_est matches 3 run item modify entity @s weapon.mainhand bazarchino:movil/c4_3
execute if entity @s[tag=bz_con4] if score #c4 bz_est matches 4 run item modify entity @s weapon.mainhand bazarchino:movil/c4_4
execute if score #c5 bz_est matches 0 run item modify entity @s weapon.mainhand bazarchino:movil/c5_0
execute if score #c5 bz_est matches 2 run item modify entity @s weapon.mainhand bazarchino:movil/c5_2
execute if score #c5 bz_est matches 3 run item modify entity @s weapon.mainhand bazarchino:movil/c5_3
execute if score #c5 bz_est matches 4 run item modify entity @s weapon.mainhand bazarchino:movil/c5_4
scoreboard players operation @s bz_ver = #ver bz_ver
