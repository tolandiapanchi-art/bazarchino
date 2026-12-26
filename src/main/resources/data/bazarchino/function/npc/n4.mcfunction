execute store result score #dia bz_dia run time query day
execute if score @e[type=minecraft:villager,tag=bz_hablando,sort=nearest,limit=1] bz_dia = #dia bz_dia run return run tellraw @s [{"text": "Kevin: ", "color": "gold", "bold": true}, {"text": "Hoy no quiero saber nada de ti. Vuelve mañana.", "color": "red", "bold": false}]
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"cigar"}] unless items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"cogollo"}] unless items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"envuelto"}] run return run tellraw @s [{"text": "Kevin: ", "color": "gold", "bold": true}, {"text": "¿Tienes algo para probar? Enséñamelo en la mano (Cigar o Cogollo).", "color": "white", "bold": false}]
execute if entity @s[tag=bz_con4] run return run tellraw @s [{"text": "Kevin: ", "color": "gold", "bold": true}, {"text": "Ya tienes mi número. Escríbeme por WhatsApp.", "color": "green", "bold": false}]
item modify entity @s weapon.mainhand bazarchino:menos1
execute store result score #gusta bz_dia run random value 1..3
execute if score #gusta bz_dia matches 1..2 run return run function bazarchino:npc/si4
scoreboard players operation @e[type=minecraft:villager,tag=bz_hablando,sort=nearest,limit=1] bz_dia = #dia bz_dia
tellraw @s [{"text": "Kevin: ", "color": "gold", "bold": true}, {"text": "¡Puaj! ¡Voy a llamar a la policía!", "color": "red", "bold": false}]
playsound minecraft:entity.villager.no neutral @a ~ ~ ~ 1 1
execute at @s run function bazarchino:refuerzos
