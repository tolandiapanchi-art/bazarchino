execute store result score #o bz_rjob run scoreboard players get @s bz_rob
scoreboard players set @s bz_rob 0
scoreboard players set #robot_orden bz_ret 0
execute if score #robot_orden bz_ret matches 0 unless entity @e[type=minecraft:cow,tag=bz_robot,distance=..16] run function bazarchino:robot/orden__r0
execute if score #robot_orden bz_ret matches 0 if score #o bz_rjob matches 1 run tellraw @s {"text": "Robot: Cavando un túnel hacia donde miras.", "color": "yellow"}
execute if score #robot_orden bz_ret matches 0 if score #o bz_rjob matches 2 run tellraw @s {"text": "Robot: Bajando en escalera.", "color": "yellow"}
execute if score #robot_orden bz_ret matches 0 if score #o bz_rjob matches 3 run tellraw @s {"text": "Robot: Vaciando la zona.", "color": "yellow"}
execute if score #robot_orden bz_ret matches 0 if score #o bz_rjob matches 4 run tellraw @s {"text": "Robot: Te sigo.", "color": "yellow"}
execute if score #robot_orden bz_ret matches 0 if score #o bz_rjob matches 5 run tellraw @s {"text": "Robot: Parado.", "color": "yellow"}
execute if score #robot_orden bz_ret matches 0 store result score #yaw bz_rjob run data get entity @s Rotation[0]
execute if score #robot_orden bz_ret matches 0 as @e[type=minecraft:cow,tag=bz_robot,distance=..16,sort=nearest,limit=1] at @s run function bazarchino:robot/aplicar
