data merge entity @s {NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b,CustomName:'{"text":"Mesa de Cigar"}',VillagerData:{profession:"minecraft:librarian",level:5,type:"minecraft:plains"},Xp:250,Offers:{Recipes:[{buy:{id:"minecraft:gunpowder",count:1},buyB:{id:"minecraft:leather",count:1},sell:{"id":"minecraft:paper","count":1,"components":{"minecraft:item_name":"{\"text\": \"Cigar\", \"color\": \"gold\"}","minecraft:lore":["{\"text\": \"Que no lo vea la policía\", \"color\": \"gray\", \"italic\": false}"],"minecraft:custom_data":{"bz":"cigar"},"minecraft:custom_model_data":8821,"minecraft:food":{"nutrition":0,"saturation":0.0f,"can_always_eat":1b,"eat_seconds":2.0f}}},maxUses:999999,rewardExp:0b}]},active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b}]}
execute if entity @p[y_rotation=-45..45] run tp @s ~ ~ ~ 180 0
execute if entity @p[y_rotation=45..135] run tp @s ~ ~ ~ -90 0
execute if entity @p[y_rotation=135..-135] run tp @s ~ ~ ~ 0 0
execute if entity @p[y_rotation=-135..-45] run tp @s ~ ~ ~ 90 0
summon minecraft:item_display ~ ~ ~ {Tags:["mesa_pas","bz_nuevo"],item_display:"none",transformation:{translation:[0f,-1.45f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8954}}}
ride @e[type=minecraft:item_display,tag=bz_nuevo,limit=1] mount @s
tag @e[type=minecraft:item_display] remove bz_nuevo
tag @s remove bz_tabla_new
tag @s add bz_tabla
