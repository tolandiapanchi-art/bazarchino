execute on attacker run tag @s add bz_rompe
execute as @p[tag=bz_rompe] run give @s minecraft:bat_spawn_egg[item_name="{\"text\": \"Maceta\", \"color\": \"dark_gray\"}",lore=["{\"text\": \"Colócala en el suelo\", \"color\": \"gray\", \"italic\": false}"],custom_data={"bz":"maceta"},custom_model_data=8965,entity_data={"id":"minecraft:marker","Tags":["bz_pot_new"]}] 1
execute if entity @s[tag=bz_stand] as @p[tag=bz_rompe] run give @s minecraft:paper[item_name="{\"text\": \"Soporte de Luz\", \"color\": \"gray\"}",lore=["{\"text\": \"Clic derecho en la maceta\", \"color\": \"gray\", \"italic\": false}"],custom_data={"bz":"stand"},custom_model_data=8963] 1
execute if entity @s[tag=bz_lamp] as @p[tag=bz_rompe] run give @s minecraft:paper[item_name="{\"text\": \"Lámpara de Cultivo\", \"color\": \"light_purple\"}",lore=["{\"text\": \"Ponla en el soporte\", \"color\": \"gray\", \"italic\": false}"],custom_data={"bz":"lampara"},custom_model_data=8964] 1
execute if entity @s[tag=bz_lamp] if block ~ ~2 ~ minecraft:light run setblock ~ ~2 ~ minecraft:air
tag @a remove bz_rompe
kill @e[type=minecraft:item_display,tag=bz_potd,distance=..0.3]
kill @s
