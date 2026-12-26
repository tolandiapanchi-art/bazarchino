execute as @e[type=minecraft:villager,tag=china,limit=1] at @s run particle minecraft:heart ~ ~1.4 ~ 0.2 0.1 0.2 0 2
execute as @e[type=minecraft:item_display,tag=china_pas] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.95f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
