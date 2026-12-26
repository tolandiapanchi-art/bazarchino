scoreboard players add @s bz_giro 1
execute if score @s bz_giro matches 4.. run scoreboard players set @s bz_giro 0
execute if score @s bz_giro matches 0 run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0.0000f,1.0000f]}}
execute if score @s bz_giro matches 1 run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0.7071f,0.7071f]}}
execute if score @s bz_giro matches 2 run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,1.0000f,0.0000f]}}
execute if score @s bz_giro matches 3 run data merge entity @s {transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0.7071f,-0.7071f]}}
