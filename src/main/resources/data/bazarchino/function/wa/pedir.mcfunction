$tellraw @s [{"text":"[WhatsApp] Tú → $(n): ","color":"green","bold":true},{"text":"Ey, ¿quieres un $(t)?","color":"gray","bold":false}]
execute if entity @a[tag=bz_entrega] run return run tellraw @s {"text":"[WhatsApp] Ya hay un pedido en marcha.","color":"red"}
$scoreboard players set #quien bz_wa $(q)
$scoreboard players set #prod bz_wa $(p)
execute store result score @s bz_r run random value 1..3
execute if score @s bz_r matches 1 run function bazarchino:wa/no
execute unless score @s bz_r matches 1 run function bazarchino:wa/si
scoreboard players add #ver bz_ver 1
