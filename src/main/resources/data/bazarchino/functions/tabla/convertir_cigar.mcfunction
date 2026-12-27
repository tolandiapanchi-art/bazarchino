execute if block ~ ~ ~ #minecraft:replaceable run setblock ~ ~ ~ bazarchino:mesa_cigar
execute unless block ~ ~ ~ bazarchino:mesa_cigar run summon minecraft:item ~ ~0.5 ~ {Item:{id:"bazarchino:mesa_cigar",Count:1b}}
execute on passengers run kill @s
tp @s ~ -500 ~
kill @s
