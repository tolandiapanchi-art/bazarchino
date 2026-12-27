tag @s add bz_fan
scoreboard players set @s bz_lealtad 0
scoreboard players set @s bz_compra -1
data merge entity @s {CustomName:'"Cliente fiel"',CustomNameVisible:1b,Invulnerable:1b}
scoreboard players add @p[tag=bz_vend] bz_fans 1
scoreboard players add @p[tag=bz_vend] bz_xp 10
playsound minecraft:entity.villager.celebrate neutral @a ~ ~ ~ 1 1
particle minecraft:heart ~ ~2 ~ 0.4 0.3 0.4 0 6
tellraw @p[tag=bz_vend] [{"text": "Cliente: ", "color": "yellow", "bold": true}, {"text": "¡Ufff, qué bueno! Vuelve cuando quieras y te lo pago.", "color": "green", "bold": false}]
