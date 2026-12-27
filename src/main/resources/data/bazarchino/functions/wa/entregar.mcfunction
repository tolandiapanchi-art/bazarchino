advancement revoke @s only bazarchino:entregar
execute unless entity @s[tag=bz_entrega] run return 0
scoreboard players set #wa_entregar bz_ret 0
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 9 run function bazarchino:wa/entregar__r0
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 1 run function bazarchino:wa/entregar__r1
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 2 run function bazarchino:wa/entregar__r2
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 3 run function bazarchino:wa/entregar__r3
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 4 run function bazarchino:wa/entregar__r4
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 5 run function bazarchino:wa/entregar__r5
execute if score #wa_entregar bz_ret matches 0 if score #prod bz_wa matches 6 run function bazarchino:wa/entregar__r6
