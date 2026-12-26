advancement revoke @s only bazarchino:entregar
execute unless entity @s[tag=bz_entrega] run return 0
execute if score #prod bz_wa matches 9 run return run function bazarchino:wa/dar_semilla
execute if score #prod bz_wa matches 1 run return run function bazarchino:wa/dar1
execute if score #prod bz_wa matches 2 run return run function bazarchino:wa/dar2
execute if score #prod bz_wa matches 3 run return run function bazarchino:wa/dar3
