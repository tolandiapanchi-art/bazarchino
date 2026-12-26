execute unless items entity @s container.* *[minecraft:custom_data~{bz:"envuelto"}] unless items entity @s weapon.offhand *[minecraft:custom_data~{bz:"envuelto"}] run return run tellraw @s [{"text": "[WhatsApp] Cliente: ", "color": "gold", "bold": true}, {"text": "¿Y el Cogollo Envuelto? No tienes ninguno.", "color": "red", "bold": false}]
clear @s *[minecraft:custom_data~{bz:"envuelto"}] 1
give @s minecraft:diamond 2
tellraw @s [{"text": "[WhatsApp] Cliente: ", "color": "gold", "bold": true}, {"text": "¡Perfecto! Aquí tienes.", "color": "green", "bold": false}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.3
execute if score #c1 bz_est matches 2 run scoreboard players set #c1 bz_est 3
execute if score #c2 bz_est matches 2 run scoreboard players set #c2 bz_est 3
execute if score #c3 bz_est matches 2 run scoreboard players set #c3 bz_est 3
execute if score #c4 bz_est matches 2 run scoreboard players set #c4 bz_est 3
function bazarchino:wa/fin
