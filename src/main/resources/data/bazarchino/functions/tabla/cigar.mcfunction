data merge entity @s {NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b,CustomName:'{"text":"Mesa de Cigar"}',VillagerData:{profession:"minecraft:librarian",level:5,type:"minecraft:plains"},Xp:250,Offers:{Recipes:[{buy:{id:"minecraft:gunpowder",Count:1b},buyB:{id:"minecraft:leather",Count:1b},sell:{id:"minecraft:paper",Count:1b,tag:{bz:"cigar",CustomModelData:8821,bz_food:{n:0,s:0.0f,always:1b,secs:2.0f,fx:[]},display:{Name:'{"text": "Cigar", "color": "gold", "italic": false}',Lore:['{"text": "Que no lo vea la policía", "color": "gray", "italic": false}']}}},maxUses:999999,rewardExp:0b}]},ActiveEffects:[{Id:14,Duration:-1,Amplifier:0b,ShowParticles:0b}]}
execute if entity @p[y_rotation=-45..45] run tp @s ~ ~ ~ 180 0
execute if entity @p[y_rotation=45..135] run tp @s ~ ~ ~ -90 0
execute if entity @p[y_rotation=135..-135] run tp @s ~ ~ ~ 0 0
execute if entity @p[y_rotation=-135..-45] run tp @s ~ ~ ~ 90 0
summon minecraft:item_display ~ ~ ~ {Tags:["mesa_pas","bz_nuevo"],item_display:"none",transformation:{translation:[0f,-1.45f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:8954}}}
ride @e[type=minecraft:item_display,tag=bz_nuevo,limit=1] mount @s
tag @e[type=minecraft:item_display] remove bz_nuevo
tag @s remove bz_tabla_new
tag @s add bz_tabla
