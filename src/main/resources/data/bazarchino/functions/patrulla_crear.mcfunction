tag @s add bz_con_poli
summon minecraft:villager ~ ~ ~ {Tags:["bz_patrulla","bz_nuevo_p"],Team:"bz_chinos",CustomName:'"Policía"',Silent:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,VillagerData:{profession:"minecraft:nitwit",level:1,type:"minecraft:plains"},ActiveEffects:[{Id:14,Duration:-1,Amplifier:0b,ShowParticles:0b}],Passengers:[{id:"minecraft:item_display",Tags:["poli_pas"],item_display:"none",transformation:{translation:[0f,-0.95f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:8819}}}]}
tp @e[type=minecraft:villager,tag=bz_nuevo_p,limit=1] ~ ~ ~ ~90 0
tag @e[type=minecraft:villager] remove bz_nuevo_p
