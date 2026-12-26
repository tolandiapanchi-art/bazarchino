execute if entity @a[tag=bz_dueno] run tag @s add bz_fin
execute if entity @s[tag=bz_fin] run function bazarchino:platillos/recoger
execute unless entity @a[tag=bz_dueno] run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:item_name":'{"text":"Platillos","color":"gold"}',"minecraft:lore":['{"text":"Clic: tocar. Agachado + clic: lanzar","color":"gray","italic":false}'],"minecraft:custom_data":{bz:"platillos"},"minecraft:custom_model_data":8880,"minecraft:max_stack_size":1}}}
kill @s
tag @a remove bz_dueno
