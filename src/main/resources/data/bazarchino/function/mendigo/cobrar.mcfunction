scoreboard players set #hay bz_stock 0
execute store result storage bazarchino:m n int 1 run scoreboard players get @e[tag=bz_beni,limit=1] bz_g1
execute if score @e[tag=bz_beni,limit=1] bz_g1 matches 1.. run scoreboard players set #hay bz_stock 1
execute if score @e[tag=bz_beni,limit=1] bz_g1 matches 1.. run function bazarchino:mendigo/pagar {id:"minecraft:emerald"}
scoreboard players set @e[tag=bz_beni] bz_g1 0
execute store result storage bazarchino:m n int 1 run scoreboard players get @e[tag=bz_beni,limit=1] bz_g2
execute if score @e[tag=bz_beni,limit=1] bz_g2 matches 1.. run scoreboard players set #hay bz_stock 1
execute if score @e[tag=bz_beni,limit=1] bz_g2 matches 1.. run function bazarchino:mendigo/pagar {id:"minecraft:iron_ingot"}
scoreboard players set @e[tag=bz_beni] bz_g2 0
execute store result storage bazarchino:m n int 1 run scoreboard players get @e[tag=bz_beni,limit=1] bz_g3
execute if score @e[tag=bz_beni,limit=1] bz_g3 matches 1.. run scoreboard players set #hay bz_stock 1
execute if score @e[tag=bz_beni,limit=1] bz_g3 matches 1.. run function bazarchino:mendigo/pagar {id:"minecraft:gold_ingot"}
scoreboard players set @e[tag=bz_beni] bz_g3 0
execute store result storage bazarchino:m n int 1 run scoreboard players get @e[tag=bz_beni,limit=1] bz_g4
execute if score @e[tag=bz_beni,limit=1] bz_g4 matches 1.. run scoreboard players set #hay bz_stock 1
execute if score @e[tag=bz_beni,limit=1] bz_g4 matches 1.. run function bazarchino:mendigo/pagar {id:"minecraft:diamond"}
scoreboard players set @e[tag=bz_beni] bz_g4 0
execute store result storage bazarchino:m n int 1 run scoreboard players get @e[tag=bz_beni,limit=1] bz_g5
execute if score @e[tag=bz_beni,limit=1] bz_g5 matches 1.. run scoreboard players set #hay bz_stock 1
execute if score @e[tag=bz_beni,limit=1] bz_g5 matches 1.. run function bazarchino:mendigo/pagar {id:"minecraft:copper_ingot"}
scoreboard players set @e[tag=bz_beni] bz_g5 0
execute if score #hay bz_stock matches 1 run tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "Aquí tienes lo que he ganado.", "color": "green", "bold": false}]
execute if score #hay bz_stock matches 0 run tellraw @s [{"text": "Chino Beni: ", "color": "gold", "bold": true}, {"text": "Aún no tengo nada para ti.", "color": "white", "bold": false}]
tellraw @s [{"text":"Por vender: ","color":"gray"},{"score":{"name":"@e[tag=bz_beni,limit=1]","objective":"bz_stock"},"color":"aqua"}]
