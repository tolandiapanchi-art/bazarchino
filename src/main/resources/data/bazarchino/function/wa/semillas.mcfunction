tellraw @s {"text": "[WhatsApp] Tú: Quiero semilla de Cogollo 1", "color": "green"}
execute if entity @a[tag=bz_entrega] run return run tellraw @s [{"text": "[WhatsApp] Chef Berto: ", "color": "gold", "bold": true}, {"text": "Termina primero el pedido que tienes en marcha.", "color": "red"}]
tag @s add bz_entrega
kill @e[type=minecraft:marker,tag=bz_cita]
kill @e[type=minecraft:marker,tag=bz_pedido]
execute at @s if entity @e[type=minecraft:marker,tag=bz_calle,distance=..120] run function bazarchino:wa/sitio_bazar
execute unless entity @e[type=minecraft:marker,tag=bz_cita] at @s run function bazarchino:wa/sitio_libre
execute at @e[type=minecraft:marker,tag=bz_cita,limit=1] run forceload add ~ ~
execute store result score #x bz_wa run data get entity @e[type=minecraft:marker,tag=bz_cita,limit=1] Pos[0]
execute store result score #y bz_wa run data get entity @e[type=minecraft:marker,tag=bz_cita,limit=1] Pos[1]
execute store result score #z bz_wa run data get entity @e[type=minecraft:marker,tag=bz_cita,limit=1] Pos[2]
scoreboard players set #quien bz_wa 5
scoreboard players set #prod bz_wa 9
scoreboard players set #c5 bz_est 2
execute at @e[type=minecraft:marker,tag=bz_cita,limit=1] run summon minecraft:villager ~ ~ ~ {Tags:["bz_cliente"],Team:"bz_chinos",CustomName:'"Chef Berto"',CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Glowing:1b,VillagerData:{profession:"minecraft:butcher",level:1,type:"minecraft:plains"}}
tellraw @s [{"text": "[WhatsApp] Chef Berto: ", "color": "gold", "bold": true}, {"text": "Quedamos en 2 minutos en "}, {"score": {"name": "#x", "objective": "bz_wa"}, "color": "aqua"}, {"text": " "}, {"score": {"name": "#y", "objective": "bz_wa"}, "color": "aqua"}, {"text": " "}, {"score": {"name": "#z", "objective": "bz_wa"}, "color": "aqua"}]
scoreboard players set #t bz_wa 2400
bossbar set bazarchino:tiempo max 120
bossbar set bazarchino:tiempo players @s
bossbar set bazarchino:tiempo visible true
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.6
scoreboard players add #ver bz_ver 1
