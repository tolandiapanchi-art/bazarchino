scoreboard players operation #h bz_fum = @s bz_fum
scoreboard players operation #h bz_fum *= #2 bz_fum
scoreboard players add #h bz_fum 20
execute store result storage bazarchino:m vida int 1 run scoreboard players get #h bz_fum
function bazarchino:poner_vida with storage bazarchino:m
