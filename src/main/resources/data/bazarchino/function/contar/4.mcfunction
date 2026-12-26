execute store result score #t4 bz_n run clear @s minecraft:diamond 0
execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"minecraft:diamond"}}] run function bazarchino:sumar {n:"#t4"}
