execute store result score #tengo bz_tmp run clear @s minecraft:emerald 0
scoreboard players set #cartel_semilla_coca bz_ret 0
execute if score #cartel_semilla_coca bz_ret matches 0 unless score #tengo bz_tmp matches 10.. run function bazarchino:cartel/semilla_coca__r0
execute if score #cartel_semilla_coca bz_ret matches 0 run clear @s minecraft:emerald 10
execute if score #cartel_semilla_coca bz_ret matches 0 run give @s minecraft:paper{bz:"semilla_coca",CustomModelData:8961,display:{Name:'{"text": "Semilla de Coca", "color": "green", "italic": false}',Lore:['{"text": "Plántala en una maceta con tierra", "color": "gray", "italic": false}']}} 1
