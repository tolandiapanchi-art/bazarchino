execute unless entity @e[type=minecraft:marker,tag=bz_calle,distance=..16] run tp @s @e[type=minecraft:marker,tag=bz_calle,sort=nearest,limit=1]
tag @a remove bz_sospechoso
execute as @a[distance=..10,gamemode=!spectator,gamemode=!creative] if entity @s[nbt={Inventory:[{id:"minecraft:paper",tag:{bz:"cigar"}}]}] run tag @s add bz_sospechoso
execute as @a[distance=..10,gamemode=!spectator,gamemode=!creative] if entity @s[nbt={Inventory:[{id:"minecraft:paper",tag:{bz:"cigar"},Slot:-106b}]}] run tag @s add bz_sospechoso
execute as @a[distance=..10,gamemode=!spectator,gamemode=!creative] if entity @s[nbt={Inventory:[{tag:{bz_ilegal:"si"}}]}] run tag @s add bz_sospechoso
execute as @a[distance=..10,gamemode=!spectator,gamemode=!creative] if entity @s[nbt={Inventory:[{tag:{bz_ilegal:"si"},Slot:-106b}]}] run tag @s add bz_sospechoso
execute if entity @a[tag=bz_sospechoso] run function bazarchino:perseguir_cigar
execute unless entity @a[tag=bz_sospechoso] run function bazarchino:caminar
tag @a remove bz_sospechoso
