scoreboard players operation #falta bz_n = @s bz_cant
$execute store result score #c bz_n run clear @s $(id) 0
execute if score #c bz_n > #falta bz_n run scoreboard players operation #c bz_n = #falta bz_n
execute store result storage bazarchino:m n int 1 run scoreboard players get #c bz_n
$data modify storage bazarchino:m id set value "$(id)"
execute if score #c bz_n matches 1.. run bzm bazarchino:borrar with storage bazarchino:m
scoreboard players operation #falta bz_n -= #c bz_n
$execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"$(id)",Count:1b}}] if score #falta bz_n matches 1.. run function bazarchino:quitar_suelo
