scoreboard players set @s bz_atasco 0
scoreboard players set #ia_aparecer_detras bz_ret 0
execute if score #ia_aparecer_detras bz_ret matches 0 positioned ^ ^ ^-4 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:ia/aparecer_detras__r0
execute if score #ia_aparecer_detras bz_ret matches 0 positioned ^ ^ ^-2 if block ~ ~ ~ #bazarchino:paso if block ~ ~1 ~ #bazarchino:paso run function bazarchino:ia/aparecer_detras__r0
execute if score #ia_aparecer_detras bz_ret matches 0 run tp @s ~ ~ ~
