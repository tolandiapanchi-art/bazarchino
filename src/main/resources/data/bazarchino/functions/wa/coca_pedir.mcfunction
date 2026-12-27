scoreboard players set #wa_coca_pedir bz_ret 0
execute if score #wa_coca_pedir bz_ret matches 0 if score @s bz_cdeuda matches 8.. run function bazarchino:wa/coca_pedir__r0
execute if score #wa_coca_pedir bz_ret matches 0 run scoreboard players add @s bz_cdeuda 1
execute if score #wa_coca_pedir bz_ret matches 0 unless score @s bz_cped matches 1.. run scoreboard players set @s bz_ctim 2400
execute if score #wa_coca_pedir bz_ret matches 0 run scoreboard players add @s bz_cped 1
execute if score #wa_coca_pedir bz_ret matches 0 run tellraw @s {"text": "[WhatsApp] Chef Berto: Apuntadas las Coca Seeds. En 2 minutos las tienes en el Alberto Chicote Stash. Pagas luego: 10 esmeraldas.", "color": "gold"}
execute if score #wa_coca_pedir bz_ret matches 0 run function bazarchino:wa/coca_deuda
