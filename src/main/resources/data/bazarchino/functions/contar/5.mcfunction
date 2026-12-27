execute store result score #t5 bz_n run clear @s minecraft:netherite_ingot 0
execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"minecraft:netherite_ingot",Count:1b}}] run bzm bazarchino:sumar {n:"#t5"}
