execute unless score @s bz_id matches 1.. store result score @s bz_id run scoreboard players add #ultimo bz_id 1
tag @s add bz_lanzador_p
execute at @s anchored eyes positioned ^ ^ ^0.3 summon minecraft:item_display run function bazarchino:platillos/proyectil
item replace entity @s weapon.mainhand with minecraft:paper[minecraft:item_name='{"text":"Un platillo","color":"gold"}',minecraft:lore=['{"text":"El otro está volando...","color":"gray","italic":false}'],minecraft:custom_data={bz:"platillo_solo"},minecraft:custom_model_data=8881,minecraft:max_stack_size=1]
playsound minecraft:item.trident.throw player @a ~ ~ ~ 1 1.4
tag @s remove bz_lanzador_p
