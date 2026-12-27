scoreboard players set #mendigo_paso bz_ret 0
execute if score #mendigo_paso bz_ret matches 0 if block ^ ^ ^0.5 #bazarchino:paso if block ^ ^1 ^0.5 #bazarchino:paso run function bazarchino:mendigo/paso__r0
execute if score #mendigo_paso bz_ret matches 0 if block ^ ^1 ^0.5 #bazarchino:paso if block ^ ^2 ^0.5 #bazarchino:paso run function bazarchino:mendigo/paso__r1
execute if score #mendigo_paso bz_ret matches 0 rotated ~60 0 if block ^ ^ ^0.5 #bazarchino:paso if block ^ ^1 ^0.5 #bazarchino:paso run function bazarchino:mendigo/paso__r0
execute if score #mendigo_paso bz_ret matches 0 rotated ~-60 0 if block ^ ^ ^0.5 #bazarchino:paso if block ^ ^1 ^0.5 #bazarchino:paso run function bazarchino:mendigo/paso__r0
execute if score #mendigo_paso bz_ret matches 0 rotated ~100 0 if block ^ ^ ^0.5 #bazarchino:paso if block ^ ^1 ^0.5 #bazarchino:paso run function bazarchino:mendigo/paso__r0
execute if score #mendigo_paso bz_ret matches 0 rotated ~-100 0 if block ^ ^ ^0.5 #bazarchino:paso if block ^ ^1 ^0.5 #bazarchino:paso run function bazarchino:mendigo/paso__r0
