summon minecraft:item_display ~ ~ ~ {Tags:["persig_pas","bz_nuevo"],item_display:"none",transformation:{translation:[0f,-0.95f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8808}}}
ride @e[type=minecraft:item_display,tag=bz_nuevo,limit=1] mount @s
tag @e[type=minecraft:item_display] remove bz_nuevo
tag @s remove bz_sinmodelo
