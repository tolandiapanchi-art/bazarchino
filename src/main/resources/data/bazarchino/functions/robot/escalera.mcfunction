execute if block ^ ^1 ^1 #bazarchino:minable run setblock ^ ^1 ^1 air destroy
execute if block ^ ^ ^1 #bazarchino:minable run setblock ^ ^ ^1 air destroy
execute if block ^ ^-1 ^1 #bazarchino:minable run setblock ^ ^-1 ^1 air destroy
execute at @s run tp @e[type=minecraft:item,distance=..4] @p
scoreboard players set #robot_escalera bz_ret 0
execute if score #robot_escalera bz_ret matches 0 unless block ^ ^-1 ^1 #minecraft:replaceable run function bazarchino:robot/escalera__r0
execute if score #robot_escalera bz_ret matches 0 if block ^ ^-1 ^1 minecraft:lava run function bazarchino:robot/escalera__r0
execute if score #robot_escalera bz_ret matches 0 if block ^ ^-2 ^1 minecraft:lava run function bazarchino:robot/escalera__r0
execute if score #robot_escalera bz_ret matches 0 run tp @s ^ ^-1 ^1
