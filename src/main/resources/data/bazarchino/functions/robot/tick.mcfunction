execute as @e[type=minecraft:marker,tag=bz_robot_new] at @s run function bazarchino:robot/crear
scoreboard players enable @a bz_rob
execute as @a[scores={bz_rob=1..}] at @s run function bazarchino:robot/orden
execute as @a[tag=!bz_agachado,predicate=bazarchino:agachado] at @s if entity @e[type=minecraft:cow,tag=bz_robot,distance=..3] run function bazarchino:robot/menu
tag @a remove bz_agachado
tag @a[predicate=bazarchino:agachado] add bz_agachado
scoreboard players add #rt bz_rsteps 1
execute if score #rt bz_rsteps matches 10.. as @e[type=minecraft:cow,tag=bz_robot,scores={bz_rjob=1..3}] at @s run function bazarchino:robot/paso
execute if score #rt bz_rsteps matches 10.. run scoreboard players set #rt bz_rsteps 0
execute as @e[type=minecraft:cow,tag=bz_robot,scores={bz_rjob=4}] at @s if entity @p[distance=3..32] facing entity @p feet rotated ~ 0 if block ^ ^0.1 ^0.6 #minecraft:replaceable run tp @s ^ ^ ^0.2 ~ 0
execute as @e[type=minecraft:cow,tag=bz_robot,scores={bz_rjob=4}] at @s if entity @p[distance=3..32] facing entity @p feet rotated ~ 0 unless block ^ ^0.1 ^0.6 #minecraft:replaceable run tp @s ^ ^1.1 ^0.6
execute as @e[type=minecraft:cow,tag=bz_robot] on passengers at @s run data modify entity @s Rotation set from entity @e[type=minecraft:cow,tag=bz_robot,sort=nearest,limit=1] Rotation
