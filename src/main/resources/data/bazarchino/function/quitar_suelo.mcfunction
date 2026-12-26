execute store result score #c bz_n run data get entity @s Item.count
execute if score #c bz_n <= #falta bz_n run function bazarchino:quitar_pila
execute if score #c bz_n > #falta bz_n run function bazarchino:recortar_pila
