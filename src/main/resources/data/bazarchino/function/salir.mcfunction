kill @e[type=minecraft:marker,tag=bz_casa]
summon minecraft:marker ~ ~ ~ {Tags:["bz_casa"]}
tp @e[type=minecraft:marker,tag=bz_casa,limit=1] @s
execute unless entity @s[tag=chino_libre] run tag @e[type=minecraft:marker,tag=bz_casa] add bz_fijo
forceload add ~ ~
execute store result score #vida bz_vida run data get entity @s Health
function bazarchino:crear_perseguidor
scoreboard players set @e[type=minecraft:vindicator,tag=bz_perseguidor] bz_cd 30
tp @e[type=minecraft:vindicator,tag=bz_perseguidor] @e[type=minecraft:marker,tag=bz_calle,distance=..24,sort=nearest,limit=1]
execute store result entity @e[type=minecraft:vindicator,tag=bz_perseguidor,limit=1] Health float 1 run scoreboard players get #vida bz_vida
execute on passengers run kill @s
tp @s ~ -500 ~
kill @s
