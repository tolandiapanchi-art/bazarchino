give @s minecraft:paper{bz:"semilla_coca",CustomModelData:8984,display:{Name:'{"text": "Coca Seeds", "color": "dark_green", "italic": false}',Lore:['{"text": "Plántalas en una maceta con tierra", "color": "gray", "italic": false}']}} 1
scoreboard players remove @s bz_clisto 1
tellraw @s {"text": "[WhatsApp] Chef Berto: Toma tus Coca Seeds.", "color": "green"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.3
execute if score @s bz_clisto matches 1.. run function bazarchino:wa/coca_dar
