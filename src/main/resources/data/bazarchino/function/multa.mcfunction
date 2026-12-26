function bazarchino:contar/1
function bazarchino:contar/2
function bazarchino:contar/3
function bazarchino:contar/4
function bazarchino:contar/5
function bazarchino:contar/6
scoreboard players set @s bz_que 0
scoreboard players set @s bz_cant 0
execute if score @s bz_que matches 0 if score #t1 bz_n matches 10.. run function bazarchino:elegir {k:1,n:10}
execute if score @s bz_que matches 0 if score #t2 bz_n matches 20.. run function bazarchino:elegir {k:2,n:20}
execute if score @s bz_que matches 0 if score #t3 bz_n matches 5.. run function bazarchino:elegir {k:3,n:5}
execute if score @s bz_que matches 0 if score #t4 bz_n matches 1.. run function bazarchino:elegir {k:4,n:1}
execute if score @s bz_que matches 0 if score #t5 bz_n matches 1.. run function bazarchino:elegir {k:5,n:1}
execute if score @s bz_que matches 0 if score #t6 bz_n matches 40.. run function bazarchino:elegir {k:6,n:40}
execute if score @s bz_que matches 0 if score #t1 bz_n matches 1.. run function bazarchino:elegir_todo {k:1}
execute if score @s bz_que matches 0 if score #t2 bz_n matches 1.. run function bazarchino:elegir_todo {k:2}
execute if score @s bz_que matches 0 if score #t3 bz_n matches 1.. run function bazarchino:elegir_todo {k:3}
execute if score @s bz_que matches 0 if score #t4 bz_n matches 1.. run function bazarchino:elegir_todo {k:4}
execute if score @s bz_que matches 0 if score #t5 bz_n matches 1.. run function bazarchino:elegir_todo {k:5}
execute if score @s bz_que matches 0 if score #t6 bz_n matches 1.. run function bazarchino:elegir_todo {k:6}
execute if score @s bz_que matches 1 run function bazarchino:quitar {id:"minecraft:iron_ingot"}
execute if score @s bz_que matches 2 run function bazarchino:quitar {id:"minecraft:gold_ingot"}
execute if score @s bz_que matches 3 run function bazarchino:quitar {id:"minecraft:emerald"}
execute if score @s bz_que matches 4 run function bazarchino:quitar {id:"minecraft:diamond"}
execute if score @s bz_que matches 5 run function bazarchino:quitar {id:"minecraft:netherite_ingot"}
execute if score @s bz_que matches 6 run function bazarchino:quitar {id:"minecraft:copper_ingot"}
tag @s add bz_multa_pend
