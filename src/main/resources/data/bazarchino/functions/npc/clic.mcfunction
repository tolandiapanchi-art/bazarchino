advancement revoke @s only bazarchino:cliente_tienda
execute as @e[type=minecraft:villager,tag=bz_npc1,distance=..8,sort=nearest,limit=1] at @s run tag @s add bz_hablando
execute as @e[type=minecraft:villager,tag=bz_npc2,distance=..8,sort=nearest,limit=1] at @s run tag @s add bz_hablando
execute as @e[type=minecraft:villager,tag=bz_npc3,distance=..8,sort=nearest,limit=1] at @s run tag @s add bz_hablando
execute as @e[type=minecraft:villager,tag=bz_npc4,distance=..8,sort=nearest,limit=1] at @s run tag @s add bz_hablando
tag @s add bz_oferente
execute as @e[type=minecraft:villager,tag=bz_hablando,sort=nearest,limit=1] at @s run function bazarchino:npc/oferta
tag @s remove bz_oferente
tag @e[type=minecraft:villager,tag=bz_hablando] remove bz_hablando
