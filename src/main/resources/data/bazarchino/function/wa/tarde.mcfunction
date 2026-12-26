tellraw @s [{"text": "[WhatsApp] Móvil: ", "color": "green", "bold": true}, {"text": "Se acabó el TIEMPO. El cliente se ha ido.", "color": "red", "bold": false}]
execute if score #c5 bz_est matches 2 run scoreboard players set #c5 bz_est 4
execute if score #c1 bz_est matches 2 run scoreboard players set #c1 bz_est 4
execute if score #c2 bz_est matches 2 run scoreboard players set #c2 bz_est 4
execute if score #c3 bz_est matches 2 run scoreboard players set #c3 bz_est 4
execute if score #c4 bz_est matches 2 run scoreboard players set #c4 bz_est 4
function bazarchino:wa/fin
