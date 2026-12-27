give @s minecraft:paper{bz:"semilla",CustomModelData:8960,display:{Name:'{"text": "Semilla de Cogollo", "color": "green", "italic": false}',Lore:['{"text": "Plántala en una maceta con tierra", "color": "gray", "italic": false}']}} 1
scoreboard players remove @s bz_slisto 1
execute if score @s bz_slisto matches 1.. run function bazarchino:wa/dar_una
