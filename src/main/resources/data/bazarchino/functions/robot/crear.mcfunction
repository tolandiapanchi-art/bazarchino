summon minecraft:cow ~ ~ ~ {Tags:["bz_robot","bz_rn"],CustomName:'"Robot Minero"',Silent:1b,Invulnerable:1b,PersistenceRequired:1b,Age:0,Attributes:[{Name:"minecraft:generic.movement_speed",Base:0.0d}],ActiveEffects:[{Id:14,Duration:-1,Amplifier:0b,ShowParticles:0b}],Passengers:[{id:"minecraft:item_display",Tags:["bz_robskin"],item_display:"none",transformation:{translation:[0f,-0.9f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9102}}}]}
scoreboard players set @e[type=minecraft:cow,tag=bz_rn] bz_rjob 0
tag @e[type=minecraft:cow,tag=bz_rn] remove bz_rn
kill @s
