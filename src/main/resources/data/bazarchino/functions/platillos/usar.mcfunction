scoreboard players set #platillos_usar bz_ret 0
execute if score #platillos_usar bz_ret matches 0 if predicate bazarchino:agachado run function bazarchino:platillos/usar__r0
execute if score #platillos_usar bz_ret matches 0 unless score @s bz_pcd matches 1.. run function bazarchino:platillos/tocar
