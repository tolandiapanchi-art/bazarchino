tag @s add bz_entrega
kill @e[type=minecraft:marker,tag=bz_cita]
kill @e[type=minecraft:marker,tag=bz_pedido]
execute at @s if entity @e[type=minecraft:marker,tag=bz_calle,distance=..120] run function bazarchino:wa/sitio_bazar
execute unless entity @e[type=minecraft:marker,tag=bz_cita] at @s run function bazarchino:wa/sitio_libre
execute at @e[type=minecraft:marker,tag=bz_cita,limit=1] run forceload add ~ ~
execute at @e[type=minecraft:marker,tag=bz_cita,limit=1] run function bazarchino:wa/cliente
execute store result score #x bz_wa run data get entity @e[type=minecraft:marker,tag=bz_cita,limit=1] Pos[0]
execute store result score #y bz_wa run data get entity @e[type=minecraft:marker,tag=bz_cita,limit=1] Pos[1]
execute store result score #z bz_wa run data get entity @e[type=minecraft:marker,tag=bz_cita,limit=1] Pos[2]
execute if score #prod bz_wa matches 1 run summon minecraft:marker ~ ~ ~ {Tags:["bz_pedido"],CustomName:'"1 Cigar (12 de hierro)"'}
execute if score #prod bz_wa matches 2 run summon minecraft:marker ~ ~ ~ {Tags:["bz_pedido"],CustomName:'"1 Cogollo (1 esmeralda)"'}
execute if score #prod bz_wa matches 3 run summon minecraft:marker ~ ~ ~ {Tags:["bz_pedido"],CustomName:'"1 Cogollo Envuelto (2 esmeraldas)"'}
execute if score #quien bz_wa matches 1 if score #prod bz_wa matches 1 run tellraw @s [{"text": "[WhatsApp] Paco: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 12 de hierro por 1 Cigar. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 1 if score #prod bz_wa matches 2 run tellraw @s [{"text": "[WhatsApp] Paco: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 1 esmeralda por 1 Cogollo. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 1 if score #prod bz_wa matches 3 run tellraw @s [{"text": "[WhatsApp] Paco: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 2 esmeraldas por 1 Cogollo Envuelto. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 1 run scoreboard players set #c1 bz_est 2
execute if score #quien bz_wa matches 2 if score #prod bz_wa matches 1 run tellraw @s [{"text": "[WhatsApp] Wei: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 12 de hierro por 1 Cigar. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 2 if score #prod bz_wa matches 2 run tellraw @s [{"text": "[WhatsApp] Wei: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 1 esmeralda por 1 Cogollo. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 2 if score #prod bz_wa matches 3 run tellraw @s [{"text": "[WhatsApp] Wei: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 2 esmeraldas por 1 Cogollo Envuelto. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 2 run scoreboard players set #c2 bz_est 2
execute if score #quien bz_wa matches 3 if score #prod bz_wa matches 1 run tellraw @s [{"text": "[WhatsApp] Lola: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 12 de hierro por 1 Cigar. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 3 if score #prod bz_wa matches 2 run tellraw @s [{"text": "[WhatsApp] Lola: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 1 esmeralda por 1 Cogollo. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 3 if score #prod bz_wa matches 3 run tellraw @s [{"text": "[WhatsApp] Lola: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 2 esmeraldas por 1 Cogollo Envuelto. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 3 run scoreboard players set #c3 bz_est 2
execute if score #quien bz_wa matches 4 if score #prod bz_wa matches 1 run tellraw @s [{"text": "[WhatsApp] Kevin: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 12 de hierro por 1 Cigar. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 4 if score #prod bz_wa matches 2 run tellraw @s [{"text": "[WhatsApp] Kevin: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 1 esmeralda por 1 Cogollo. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 4 if score #prod bz_wa matches 3 run tellraw @s [{"text": "[WhatsApp] Kevin: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 2 esmeraldas por 1 Cogollo Envuelto. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 4 run scoreboard players set #c4 bz_est 2
execute if score #quien bz_wa matches 1 if score #prod bz_wa matches 4 run tellraw @s [{"text": "[WhatsApp] Paco: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 5 esmeraldas por 1 Cocaine Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 1 if score #prod bz_wa matches 5 run tellraw @s [{"text": "[WhatsApp] Paco: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 7 esmeraldas por 1 Cristal Azul Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 1 if score #prod bz_wa matches 6 run tellraw @s [{"text": "[WhatsApp] Paco: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 3 esmeraldas por 1 Seta Mágica Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 2 if score #prod bz_wa matches 4 run tellraw @s [{"text": "[WhatsApp] Wei: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 5 esmeraldas por 1 Cocaine Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 2 if score #prod bz_wa matches 5 run tellraw @s [{"text": "[WhatsApp] Wei: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 7 esmeraldas por 1 Cristal Azul Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 2 if score #prod bz_wa matches 6 run tellraw @s [{"text": "[WhatsApp] Wei: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 3 esmeraldas por 1 Seta Mágica Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 3 if score #prod bz_wa matches 4 run tellraw @s [{"text": "[WhatsApp] Lola: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 5 esmeraldas por 1 Cocaine Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 3 if score #prod bz_wa matches 5 run tellraw @s [{"text": "[WhatsApp] Lola: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 7 esmeraldas por 1 Cristal Azul Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 3 if score #prod bz_wa matches 6 run tellraw @s [{"text": "[WhatsApp] Lola: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 3 esmeraldas por 1 Seta Mágica Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 4 if score #prod bz_wa matches 4 run tellraw @s [{"text": "[WhatsApp] Kevin: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 5 esmeraldas por 1 Cocaine Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 4 if score #prod bz_wa matches 5 run tellraw @s [{"text": "[WhatsApp] Kevin: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 7 esmeraldas por 1 Cristal Azul Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #quien bz_wa matches 4 if score #prod bz_wa matches 6 run tellraw @s [{"text": "[WhatsApp] Kevin: ", "color": "gold", "bold": true}, {"text": "¡Sí! Te doy 3 esmeraldas por 1 Seta Mágica Baggie. Tienes 1 minuto.", "color": "green", "bold": false}]
execute if score #prod bz_wa matches 4 run summon minecraft:marker ~ ~ ~ {Tags:["bz_pedido"],CustomName:'"1 Cocaine Baggie (5 esmeraldas)"'}
execute if score #prod bz_wa matches 5 run summon minecraft:marker ~ ~ ~ {Tags:["bz_pedido"],CustomName:'"1 Cristal Azul Baggie (7 esmeraldas)"'}
execute if score #prod bz_wa matches 6 run summon minecraft:marker ~ ~ ~ {Tags:["bz_pedido"],CustomName:'"1 Seta Mágica Baggie (3 esmeraldas)"'}
tellraw @s [{"text": "📍: ", "color": "gold", "bold": true}, {"text": "Las coordenadas están en tu chat del móvil.", "color": "yellow", "bold": false}]
scoreboard players set #t bz_wa 1200
bossbar set bazarchino:tiempo max 60
bossbar set bazarchino:tiempo players @s
bossbar set bazarchino:tiempo visible true
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.6
