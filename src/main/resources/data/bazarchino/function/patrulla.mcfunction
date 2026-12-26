execute unless entity @e[type=minecraft:marker,tag=bz_calle,distance=..16] run tp @s @e[type=minecraft:marker,tag=bz_calle,sort=nearest,limit=1]
tag @a remove bz_sospechoso
execute as @a[distance=..10,gamemode=!spectator,gamemode=!creative] if items entity @s container.* minecraft:paper[minecraft:custom_data~{bz:"cigar"}] run tag @s add bz_sospechoso
execute as @a[distance=..10,gamemode=!spectator,gamemode=!creative] if items entity @s weapon.offhand minecraft:paper[minecraft:custom_data~{bz:"cigar"}] run tag @s add bz_sospechoso
execute if entity @a[tag=bz_sospechoso] run function bazarchino:perseguir_cigar
execute unless entity @a[tag=bz_sospechoso] run function bazarchino:caminar
tag @a remove bz_sospechoso
