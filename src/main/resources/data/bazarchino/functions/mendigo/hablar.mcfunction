advancement revoke @s only bazarchino:mendigo
execute unless score @s bz_tel matches 1.. store result score @s bz_tel run scoreboard players add #ultimo bz_tel 1
execute as @e[type=minecraft:villager,tag=bz_mendigo,distance=..8,sort=nearest,limit=1] run tag @s add bz_beni
scoreboard players set #mendigo_hablar bz_ret 0
execute if score #mendigo_hablar bz_ret matches 0 if predicate bazarchino:agachado if entity @s[nbt={SelectedItem:{id:"minecraft:chest",Count:1b}}] if entity @e[tag=bz_beni,tag=bz_contratado] run function bazarchino:mendigo/hablar__r0
execute if score #mendigo_hablar bz_ret matches 0 unless entity @e[tag=bz_beni,tag=bz_contratado] run function bazarchino:mendigo/pedir
execute if score #mendigo_hablar bz_ret matches 0 if entity @e[tag=bz_beni,tag=bz_contratado] run function bazarchino:mendigo/trabajo
execute if score #mendigo_hablar bz_ret matches 0 run tag @e[tag=bz_beni] remove bz_beni
