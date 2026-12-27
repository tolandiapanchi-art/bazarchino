$tellraw @s [{"text":"[WhatsApp] Tú → $(n): ","color":"green","bold":true},{"text":"Ey, ¿quieres un $(t)?","color":"gray","bold":false}]
scoreboard players set #wa_pedir bz_ret 0
execute if score #wa_pedir bz_ret matches 0 if entity @a[tag=bz_entrega] run function bazarchino:wa/pedir__r0
$execute if score #wa_pedir bz_ret matches 0 run scoreboard players set #quien bz_wa $(q)
$execute if score #wa_pedir bz_ret matches 0 run scoreboard players set #prod bz_wa $(p)
execute if score #wa_pedir bz_ret matches 0 store result score @s bz_r run random value 1..3
execute if score #wa_pedir bz_ret matches 0 if score @s bz_r matches 1 run function bazarchino:wa/no
execute if score #wa_pedir bz_ret matches 0 unless score @s bz_r matches 1 run function bazarchino:wa/si
execute if score #wa_pedir bz_ret matches 0 run scoreboard players add #ver bz_ver 1
