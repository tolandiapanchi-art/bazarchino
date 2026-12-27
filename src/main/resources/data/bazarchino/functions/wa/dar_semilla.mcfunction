give @s minecraft:paper{bz:"semilla",CustomModelData:8960,display:{Name:'{"text": "Semilla de Cogollo", "color": "green", "italic": false}',Lore:['{"text": "Plántala en una maceta con tierra", "color": "gray", "italic": false}']}} 1
tellraw @s [{"text": "[WhatsApp] Chef Berto: ", "color": "gold", "bold": true}, {"text": "Toma tu semilla.", "color": "green"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.3
scoreboard players set #c5 bz_est 3
function bazarchino:wa/fin
