scoreboard players set #wa_pagar bz_ret 0
execute if score #wa_pagar bz_ret matches 0 unless score @s bz_deuda matches 1.. run function bazarchino:wa/pagar__r0
execute if score #wa_pagar bz_ret matches 0 store result score #fe bz_wa run clear @s minecraft:iron_ingot 0
execute if score #wa_pagar bz_ret matches 0 if score #fe bz_wa matches ..9 run function bazarchino:wa/pagar__r1
execute if score #wa_pagar bz_ret matches 0 run function bazarchino:wa/pagar_una
execute if score #wa_pagar bz_ret matches 0 run tellraw @s {"text":"[WhatsApp] Chef Berto: Pago recibido.","color":"green"}
execute if score #wa_pagar bz_ret matches 0 run function bazarchino:wa/deuda
