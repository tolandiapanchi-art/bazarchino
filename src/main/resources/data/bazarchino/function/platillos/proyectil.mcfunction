tag @s add bz_platillo
tp @s ~ ~ ~ ~ ~
data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8881}},teleport_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.7071f,0f,0f,0.7071f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0.0000f,1.0000f]}}
scoreboard players operation @s bz_id = @p[tag=bz_lanzador_p] bz_id
scoreboard players set @s bz_vida 12
