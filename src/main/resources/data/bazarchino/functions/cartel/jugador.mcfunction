execute if score @s bz_xp matches 60.. if score @s bz_rango matches ..0 run function bazarchino:cartel/rango/1
execute if score @s bz_xp matches 150.. if score @s bz_rango matches ..1 run function bazarchino:cartel/rango/2
execute if score @s bz_xp matches 350.. if score @s bz_rango matches ..2 run function bazarchino:cartel/rango/3
execute if score @s bz_xp matches 700.. if score @s bz_rango matches ..3 run function bazarchino:cartel/rango/4
execute if score @s bz_xp matches 1200.. if score @s bz_rango matches ..4 run function bazarchino:cartel/rango/5
execute if score @s bz_xp matches 2000.. if score @s bz_rango matches ..5 run function bazarchino:cartel/rango/6
execute store result score #dia bz_tmp run time query day
execute unless score @s bz_pago = #dia bz_tmp run function bazarchino:cartel/cobro
scoreboard players remove @s[scores={bz_emb=1..}] bz_emb 1
execute if score @s bz_emb matches ..0 run function bazarchino:cartel/emboscada
scoreboard players add @s bz_trato 0
execute if score @s bz_trato matches 0..1 run scoreboard players add @s bz_oferta 1
# primer mensaje a los 2 minutos; si no contestas, insiste cada 8
execute if score @s bz_trato matches 0 if score @s bz_oferta matches 2400.. run function bazarchino:cartel/oferta
execute if score @s bz_trato matches 1 if score @s bz_oferta matches 9600.. run function bazarchino:cartel/oferta
execute if score @s bz_trato matches 3 if score @s bz_dtimer matches 1.. run scoreboard players remove @s bz_dtimer 1
execute if score @s bz_trato matches 3 if score @s bz_dtimer matches ..0 run function bazarchino:cartel/dummies
