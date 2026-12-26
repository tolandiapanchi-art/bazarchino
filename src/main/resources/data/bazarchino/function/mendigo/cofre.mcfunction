execute unless score @s bz_tel = @e[type=minecraft:villager,tag=bz_beni,limit=1] bz_due run return run tellraw @s [{"text":"Chino Beni: ","color":"gold","bold":true},{"text":"Ya trabajo para otro.","color":"white","bold":false}]
execute as @e[type=minecraft:villager,tag=bz_beni] at @s run function bazarchino:mendigo/ir
execute if entity @e[type=minecraft:villager,tag=bz_beni,tag=bz_yendo] run return run tellraw @s [{"text":"Chino Beni: ","color":"gold","bold":true},{"text":"Cofre marcado! Voy al cofre.","color":"green","bold":false}]
tellraw @s [{"text":"Chino Beni: ","color":"gold","bold":true},{"text":"No veo ningún cofre cerca (máximo 16 bloques).","color":"red","bold":false}]
