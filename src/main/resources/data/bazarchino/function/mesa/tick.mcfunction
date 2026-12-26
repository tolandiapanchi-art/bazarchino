execute unless block ~ ~ ~ minecraft:dropper run return run function bazarchino:mesa/rota
execute unless items block ~ ~ ~ container.1 *[minecraft:custom_data~{bz:"relleno"}] run function bazarchino:mesa/rellenar
execute unless items block ~ ~ ~ container.0 * run function bazarchino:mesa/rellenar
execute unless items block ~ ~ ~ container.2 * run function bazarchino:mesa/rellenar
execute unless items block ~ ~ ~ container.6 * run function bazarchino:mesa/rellenar
execute unless items block ~ ~ ~ container.8 * run function bazarchino:mesa/rellenar
execute if items block ~ ~ ~ container.3 minecraft:gunpowder if items block ~ ~ ~ container.5 minecraft:leather run return run function bazarchino:mesa/liar
execute if score @s bz_prog matches 1.. run function bazarchino:mesa/limpiar
