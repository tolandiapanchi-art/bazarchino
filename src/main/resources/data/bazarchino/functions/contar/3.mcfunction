execute store result score #t3 bz_n run clear @s minecraft:emerald 0
execute if score #suelo bz_n matches 1 as @e[type=minecraft:item,distance=..12,nbt={Item:{id:"minecraft:emerald",Count:1b}}] run bzm bazarchino:sumar {n:"#t3"}
