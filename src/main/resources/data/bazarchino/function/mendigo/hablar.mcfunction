advancement revoke @s only bazarchino:mendigo
execute unless score @s bz_tel matches 1.. store result score @s bz_tel run scoreboard players add #ultimo bz_tel 1
execute as @e[type=minecraft:villager,tag=bz_mendigo,distance=..8,sort=nearest,limit=1] run tag @s add bz_beni
execute if predicate bazarchino:agachado if items entity @s weapon.mainhand minecraft:chest if entity @e[tag=bz_beni,tag=bz_contratado] run return run function bazarchino:mendigo/orden_cofre
execute unless entity @e[tag=bz_beni,tag=bz_contratado] run function bazarchino:mendigo/pedir
execute if entity @e[tag=bz_beni,tag=bz_contratado] run function bazarchino:mendigo/trabajo
tag @e[tag=bz_beni] remove bz_beni
