tag @s add bz_v50
effect clear @s minecraft:resistance
attribute @s minecraft:generic.max_health base set 50
data merge entity @s {Health:50f,Invulnerable:0b}
execute if entity @s[type=minecraft:wandering_trader] at @s run kill @e[type=minecraft:item_display,tag=!chino_pas,distance=..1.6,nbt={item:{components:{"minecraft:custom_model_data":8808}}}]
