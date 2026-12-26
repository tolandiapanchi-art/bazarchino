execute store result score #t6 bz_n run clear @s minecraft:copper_ingot 0
execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"minecraft:copper_ingot"}}] run function bazarchino:sumar {n:"#t6"}
