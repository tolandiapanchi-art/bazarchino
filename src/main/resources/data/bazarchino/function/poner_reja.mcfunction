setblock ~ ~ ~ minecraft:air
execute if entity @s[y_rotation=-45..45] run setblock ~ ~ ~ minecraft:iron_bars[east=true,west=true]
execute if entity @s[y_rotation=135..-135] run setblock ~ ~ ~ minecraft:iron_bars[east=true,west=true]
execute if entity @s[y_rotation=45..135] run setblock ~ ~ ~ minecraft:iron_bars[north=true,south=true]
execute if entity @s[y_rotation=-135..-45] run setblock ~ ~ ~ minecraft:iron_bars[north=true,south=true]
