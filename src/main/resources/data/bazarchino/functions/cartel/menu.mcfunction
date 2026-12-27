execute if score @s bz_menu matches 1 run function bazarchino:cartel/estado
execute if score @s bz_menu matches 2..19 unless entity @e[type=minecraft:villager,tag=bz_don,distance=..8] run tellraw @s [{"text": "Libreta: ", "color": "gold", "bold": true}, {"text": "Para eso tienes que estar delante de Don Ramiro.", "color": "red", "bold": false}]
execute if score @s bz_menu matches 2..19 if entity @e[type=minecraft:villager,tag=bz_don,distance=..8] run function bazarchino:cartel/don_menu
execute if score @s bz_menu matches 20..29 if entity @e[type=minecraft:villager,tag=bz_chen,distance=..8] run function bazarchino:cartel/mezcla_menu
execute if score @s bz_menu matches 30 if score @s bz_trato matches 1 run function bazarchino:cartel/acepta
execute if score @s bz_menu matches 31 if score @s bz_trato matches 1 run function bazarchino:cartel/rechaza
scoreboard players set @s bz_menu 0
