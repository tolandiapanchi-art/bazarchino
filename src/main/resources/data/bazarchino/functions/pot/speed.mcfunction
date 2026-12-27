scoreboard players set #pot_speed bz_ret 0
execute if score #pot_speed bz_ret matches 0 unless entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_semilla] run function bazarchino:pot/speed__r0
execute if score #pot_speed bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,tag=bz_speed] run function bazarchino:pot/speed__r1
execute if score #pot_speed bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_sel,limit=1,scores={bz_grow=3600..}] run function bazarchino:pot/speed__r2
execute if score #pot_speed bz_ret matches 0 run tag @e[type=minecraft:interaction,tag=bz_sel,limit=1] add bz_speed
execute if score #pot_speed bz_ret matches 0 run particle minecraft:happy_villager ~ ~1 ~ 0.3 0.4 0.3 0 30
execute if score #pot_speed bz_ret matches 0 run playsound minecraft:item.bone_meal.use block @a ~ ~ ~ 1 1
execute if score #pot_speed bz_ret matches 0 run title @s actionbar {"text": "Speed Grow: crece 3 veces más rápido", "color": "light_purple"}
execute if score #pot_speed bz_ret matches 0 if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand bazarchino:menos1
