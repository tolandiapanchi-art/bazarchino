scoreboard players set @s bz_trato 1
scoreboard players set @s bz_oferta 0
tellraw @s [{"text": "📱 Don Ramiro: ", "color": "gold", "bold": true}, {"text": "He oído hablar de ti. Quiero que trabajes para mí. ¿Qué me dices?", "color": "white", "bold": false}]
tellraw @s ["", {"text": "[Sí, trabajo para ti] ", "color": "green", "bold": true, "clickEvent": {"action": "run_command", "value": "/trigger bz_menu set 30"}}, {"text": "[No me interesa]", "color": "red", "bold": true, "clickEvent": {"action": "run_command", "value": "/trigger bz_menu set 31"}}]
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.4
