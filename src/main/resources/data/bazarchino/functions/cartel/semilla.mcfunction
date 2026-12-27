execute store result score #tengo bz_tmp run clear @s minecraft:emerald 0
scoreboard players set #cartel_semilla bz_ret 0
execute if score #cartel_semilla bz_ret matches 0 unless score #tengo bz_tmp matches 5.. run function bazarchino:cartel/semilla__r0
execute if score #cartel_semilla bz_ret matches 0 run clear @s minecraft:emerald 5
execute if score #cartel_semilla bz_ret matches 0 run give @s minecraft:paper{bz:"semilla",CustomModelData:8960,display:{Name:'{"text": "Semilla de Cogollo", "color": "green", "italic": false}',Lore:['{"text": "Plántala en una maceta con tierra", "color": "gray", "italic": false}']}} 1
