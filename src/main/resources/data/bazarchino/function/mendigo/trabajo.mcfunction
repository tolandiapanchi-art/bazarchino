execute unless score @s bz_tel = @e[tag=bz_beni,limit=1] bz_due run return run tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "Ya trabajo para otro.", "color": "white", "bold": false}]
execute if items entity @s weapon.mainhand minecraft:leather run return run function bazarchino:mendigo/dar
execute if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{bz:"cigar"}] run return run function bazarchino:mendigo/dar
function bazarchino:mendigo/cobrar
