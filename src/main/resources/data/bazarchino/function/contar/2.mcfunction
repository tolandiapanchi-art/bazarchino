execute store result score #t2 bz_n run clear @s minecraft:gold_ingot 0
execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"minecraft:gold_ingot"}}] run function bazarchino:sumar {n:"#t2"}
