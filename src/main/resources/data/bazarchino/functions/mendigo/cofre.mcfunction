scoreboard players set #mendigo_cofre bz_ret 0
execute if score #mendigo_cofre bz_ret matches 0 unless score @s bz_tel = @e[type=minecraft:villager,tag=bz_beni,limit=1] bz_due run function bazarchino:mendigo/cofre__r0
execute if score #mendigo_cofre bz_ret matches 0 as @e[type=minecraft:villager,tag=bz_beni] at @s run function bazarchino:mendigo/ir
execute if score #mendigo_cofre bz_ret matches 0 if entity @e[type=minecraft:villager,tag=bz_beni,tag=bz_yendo] run function bazarchino:mendigo/cofre__r1
execute if score #mendigo_cofre bz_ret matches 0 run tellraw @s [{"text":"Chino Beni: ","color":"gold","bold":true},{"text":"No veo ningún cofre cerca (máximo 16 bloques).","color":"red","bold":false}]
