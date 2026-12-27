advancement revoke @s only bazarchino:coger
loot give @s loot bazarchino:estante
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1
tag @s add bz_cogio
tag @s add bz_ladron
execute as @e[type=minecraft:villager,tag=china,distance=..10] at @s positioned ^ ^ ^5 if entity @a[tag=bz_ladron,distance=..5.5] at @s anchored eyes facing entity @p[tag=bz_ladron] eyes positioned ^ ^ ^0.5 run function bazarchino:vigilar
execute if entity @s[tag=bz_pillado] run title @s actionbar {"text":"小偷！ ¡La china te ha pillado!","color":"red"}
execute unless entity @s[tag=bz_pillado] run title @s actionbar {"text":"¡Chino Li te ha visto!","color":"red"}
tag @s add bz_pillado
tag @s remove bz_ladron
