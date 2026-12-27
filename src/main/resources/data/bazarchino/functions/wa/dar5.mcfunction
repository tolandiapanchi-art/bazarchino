scoreboard players set #wa_dar5 bz_ret 0
execute if score #wa_dar5 bz_ret matches 0 unless entity @s[nbt={Inventory:[{tag:{bz:"cristal_baggie"}}]}] unless entity @s[nbt={Inventory:[{tag:{bz:"cristal_baggie"},Slot:-106b}]}] run function bazarchino:wa/dar5__r0
execute if score #wa_dar5 bz_ret matches 0 run bzclear @s {bz:"cristal_baggie"} 1
execute if score #wa_dar5 bz_ret matches 0 run give @s minecraft:emerald 7
execute if score #wa_dar5 bz_ret matches 0 run tellraw @s [{"text": "[WhatsApp] Cliente: ", "color": "gold", "bold": true}, {"text": "¡Perfecto! Aquí tienes.", "color": "green", "bold": false}]
execute if score #wa_dar5 bz_ret matches 0 run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.3
execute if score #wa_dar5 bz_ret matches 0 if score #c1 bz_est matches 2 run scoreboard players set #c1 bz_est 3
execute if score #wa_dar5 bz_ret matches 0 if score #c2 bz_est matches 2 run scoreboard players set #c2 bz_est 3
execute if score #wa_dar5 bz_ret matches 0 if score #c3 bz_est matches 2 run scoreboard players set #c3 bz_est 3
execute if score #wa_dar5 bz_ret matches 0 if score #c4 bz_est matches 2 run scoreboard players set #c4 bz_est 3
execute if score #wa_dar5 bz_ret matches 0 run function bazarchino:wa/fin
