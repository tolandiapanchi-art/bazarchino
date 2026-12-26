give @s minecraft:paper[item_name="{\"text\": \"Semilla de Cogollo\", \"color\": \"green\"}",lore=["{\"text\": \"Plántala en una maceta con tierra\", \"color\": \"gray\", \"italic\": false}"],custom_data={"bz":"semilla"},custom_model_data=8960] 1
tellraw @s [{"text": "[WhatsApp] Chef Berto: ", "color": "gold", "bold": true}, {"text": "Toma tu semilla.", "color": "green"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.3
scoreboard players set #c5 bz_est 3
function bazarchino:wa/fin
