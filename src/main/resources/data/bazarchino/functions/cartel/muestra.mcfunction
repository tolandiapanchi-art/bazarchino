item modify entity @p[tag=bz_vend] weapon.mainhand bazarchino:menos1
execute if score #mix bz_tmp matches 1.. run scoreboard players add #prob bz_tmp 15
execute store result score #roll bz_tmp run random value 1..100
scoreboard players set #cartel_muestra bz_ret 0
execute if score #cartel_muestra bz_ret matches 0 if score #roll bz_tmp <= #prob bz_tmp run function bazarchino:cartel/muestra__r0
execute if score #cartel_muestra bz_ret matches 0 run tag @s add bz_no
execute if score #cartel_muestra bz_ret matches 0 run playsound minecraft:entity.villager.no neutral @a ~ ~ ~ 1 1
execute if score #cartel_muestra bz_ret matches 0 run particle minecraft:angry_villager ~ ~2 ~ 0.3 0.2 0.3 0 5
execute if score #cartel_muestra bz_ret matches 0 unless score #roll bz_tmp matches 96.. run function bazarchino:cartel/muestra__r1
execute if score #cartel_muestra bz_ret matches 0 run tellraw @p[tag=bz_vend] [{"text": "Vecino: ", "color": "yellow", "bold": true}, {"text": "¡POLICÍA! ¡Este me está regalando cosas raras!", "color": "red", "bold": false}]
execute if score #cartel_muestra bz_ret matches 0 as @p[tag=bz_vend] at @s run function bazarchino:refuerzos
