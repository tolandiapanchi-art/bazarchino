execute unless score @s bz_id matches 1.. store result score @s bz_id run scoreboard players add #ultimo bz_id 1
tag @s add bz_lanzador_p
execute at @s anchored eyes positioned ^ ^ ^0.3 summon minecraft:item_display run function bazarchino:platillos/proyectil
item replace entity @s weapon.mainhand with minecraft:paper{bz:"platillo_solo",CustomModelData:8881,bz_max:1,display:{Name:'{"text": "Un platillo", "color": "gold", "italic": false}',Lore:['{"text":"El otro está volando...","color":"gray","italic":false}']}}
playsound minecraft:item.trident.throw player @a ~ ~ ~ 1 1.4
tag @s remove bz_lanzador_p
