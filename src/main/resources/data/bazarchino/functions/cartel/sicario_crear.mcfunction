summon minecraft:vindicator ~ ~ ~ {Tags:["bz_sicario","bz_enemigo","bz_nuevo_s"],Team:"bz_chinos",CustomName:'"Sicario"',NoAI:1b,PersistenceRequired:1b,CanPickUpLoot:0b,Health:20f,DeathLootTable:"bazarchino:sicario",HandDropChances:[0.0f,0.0f]}
scoreboard players set @e[type=minecraft:vindicator,tag=bz_nuevo_s] bz_vivo 900
tag @e[type=minecraft:vindicator] remove bz_nuevo_s
