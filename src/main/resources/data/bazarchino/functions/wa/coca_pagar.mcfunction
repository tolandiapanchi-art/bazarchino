scoreboard players set #wa_coca_pagar bz_ret 0
execute if score #wa_coca_pagar bz_ret matches 0 unless score @s bz_cdeuda matches 1.. run function bazarchino:wa/coca_pagar__r0
execute if score #wa_coca_pagar bz_ret matches 0 store result score #di bz_wa run clear @s minecraft:emerald 0
execute if score #wa_coca_pagar bz_ret matches 0 if score #di bz_wa matches ..9 run function bazarchino:wa/coca_pagar__r1
execute if score #wa_coca_pagar bz_ret matches 0 run function bazarchino:wa/coca_pagar_una
execute if score #wa_coca_pagar bz_ret matches 0 run tellraw @s {"text": "[WhatsApp] Chef Berto: Pago recibido.", "color": "green"}
execute if score #wa_coca_pagar bz_ret matches 0 run function bazarchino:wa/coca_deuda
