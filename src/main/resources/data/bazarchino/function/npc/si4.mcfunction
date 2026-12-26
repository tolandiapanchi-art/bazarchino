tag @s add bz_con4
tellraw @s [{"text": "Kevin: ", "color": "gold", "bold": true}, {"text": "¡Está muy bueno! Te agrego al WhatsApp.", "color": "green", "bold": false}]
playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1
scoreboard players add #ver bz_ver 1
execute unless items entity @s container.* *[minecraft:custom_data~{bz:"phone"}] unless items entity @s weapon.offhand *[minecraft:custom_data~{bz:"phone"}] run function bazarchino:dar_phone
