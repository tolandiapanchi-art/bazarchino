execute on attacker run tag @s add bz_rompe
execute as @p[tag=bz_rompe] run give @s minecraft:bat_spawn_egg{bz:"maceta",CustomModelData:8965,EntityTag:{id:"minecraft:marker",Tags:["bz_pot_new"]},display:{Name:'{"text": "Maceta", "color": "dark_gray", "italic": false}',Lore:['{"text": "Colócala en el suelo", "color": "gray", "italic": false}']}} 1
execute if entity @s[tag=bz_stand] as @p[tag=bz_rompe] run give @s minecraft:paper{bz:"stand",CustomModelData:8963,display:{Name:'{"text": "Soporte de Luz", "color": "gray", "italic": false}',Lore:['{"text": "Clic derecho en la maceta", "color": "gray", "italic": false}']}} 1
execute if entity @s[tag=bz_lamp] as @p[tag=bz_rompe] run give @s minecraft:paper{bz:"lampara",CustomModelData:8964,display:{Name:'{"text": "Lámpara de Cultivo", "color": "light_purple", "italic": false}',Lore:['{"text": "Ponla en el soporte", "color": "gray", "italic": false}']}} 1
execute if entity @s[tag=bz_lamp] if block ~ ~2 ~ minecraft:light run setblock ~ ~2 ~ minecraft:air
tag @a remove bz_rompe
kill @e[type=minecraft:item_display,tag=bz_potd,distance=..0.3]
kill @s
