scoreboard players set #hay bz_tmp 1
summon minecraft:vindicator ~ ~ ~ {Tags:["bz_dummy","bz_enemigo","bz_nuevo_d"],Team:"bz_chinos",CustomName:'"Cartel Dummy"',CustomNameVisible:1b,NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:20f,DeathLootTable:"bazarchino:dummy",ActiveEffects:[{Id:14,Duration:-1,Amplifier:0b,ShowParticles:0b}],Passengers:[{id:"minecraft:item_display",Tags:["dummy_pas"],item_display:"none",transformation:{translation:[0f,-0.95f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9310}}}]}
scoreboard players set @e[type=minecraft:vindicator,tag=bz_nuevo_d] bz_vivo 2400
tag @e[type=minecraft:vindicator] remove bz_nuevo_d
particle minecraft:large_smoke ~ ~1 ~ 0.3 0.5 0.3 0.01 20
