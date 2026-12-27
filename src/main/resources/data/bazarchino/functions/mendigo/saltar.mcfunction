scoreboard players set #mendigo_saltar bz_ret 0
execute if score #mendigo_saltar bz_ret matches 0 if block ~1 ~ ~0 #bazarchino:paso if block ~1 ~1 ~0 #bazarchino:paso run function bazarchino:mendigo/saltar__r0
execute if score #mendigo_saltar bz_ret matches 0 if block ~-1 ~ ~0 #bazarchino:paso if block ~-1 ~1 ~0 #bazarchino:paso run function bazarchino:mendigo/saltar__r1
execute if score #mendigo_saltar bz_ret matches 0 if block ~0 ~ ~1 #bazarchino:paso if block ~0 ~1 ~1 #bazarchino:paso run function bazarchino:mendigo/saltar__r2
execute if score #mendigo_saltar bz_ret matches 0 if block ~0 ~ ~-1 #bazarchino:paso if block ~0 ~1 ~-1 #bazarchino:paso run function bazarchino:mendigo/saltar__r3
execute if score #mendigo_saltar bz_ret matches 0 run tp @s ~ ~1 ~
