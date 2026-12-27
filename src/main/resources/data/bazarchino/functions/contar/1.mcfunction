execute store result score #t1 bz_n run clear @s minecraft:iron_ingot 0
execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"minecraft:iron_ingot",Count:1b}}] run bzm bazarchino:sumar {n:"#t1"}
