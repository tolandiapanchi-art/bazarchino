data merge entity @s {NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b,CustomName:'{"text":"Packing Table"}',VillagerData:{profession:"minecraft:librarian",level:5,type:"minecraft:plains"},Xp:250,Offers:{Recipes:[{buy:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{"bz":"cogollo"}}},buyB:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{"bz":"baggie"}}},sell:{"id":"minecraft:paper","count":1,"components":{"minecraft:item_name":"{\"text\": \"Cogollo Envuelto\", \"color\": \"dark_green\"}","minecraft:lore":["{\"text\": \"Bien fresquito\", \"color\": \"gray\", \"italic\": false}"],"minecraft:custom_data":{"bz":"envuelto"},"minecraft:custom_model_data":8952}},maxUses:999999,rewardExp:0b}]},active_effects:[{id:"minecraft:invisibility",duration:-1,amplifier:0b,show_particles:0b}]}
execute if entity @p[y_rotation=-45..45] run tp @s ~ ~ ~ 180 0
execute if entity @p[y_rotation=45..135] run tp @s ~ ~ ~ -90 0
execute if entity @p[y_rotation=135..-135] run tp @s ~ ~ ~ 0 0
execute if entity @p[y_rotation=-135..-45] run tp @s ~ ~ ~ 90 0
summon minecraft:item_display ~ ~ ~ {Tags:["mesa_pas","bz_nuevo"],item_display:"none",transformation:{translation:[0f,-1.45f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_model_data":8955}}}
ride @e[type=minecraft:item_display,tag=bz_nuevo,limit=1] mount @s
tag @e[type=minecraft:item_display] remove bz_nuevo
tag @s remove bz_tabla_new
tag @s add bz_tabla
