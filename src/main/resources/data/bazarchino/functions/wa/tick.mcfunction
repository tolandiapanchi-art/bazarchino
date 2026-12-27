scoreboard players remove #t bz_wa 1
execute store result score #seg bz_wa run scoreboard players get #t bz_wa
scoreboard players operation #seg bz_wa /= #20 bz_wa
execute store result bossbar bazarchino:tiempo value run scoreboard players get #seg bz_wa
bossbar set bazarchino:tiempo name [{"text":"TIEMPO: ","color":"red","bold":true},{"score":{"name":"#seg","objective":"bz_wa"}},{"text":" s"}]
execute at @e[type=minecraft:villager,tag=bz_cliente] run particle minecraft:happy_villager ~ ~3 ~ 0.1 1 0.1 0 2
execute if score #t bz_wa matches ..0 run function bazarchino:wa/tarde
