execute if block ~ ~ ~ #minecraft:replaceable run setblock ~ ~ ~ bazarchino:mesa_baggie
execute unless block ~ ~ ~ bazarchino:mesa_baggie run summon minecraft:item ~ ~0.5 ~ {Item:{id:"bazarchino:mesa_baggie",Count:1b}}
execute on passengers run kill @s
tp @s ~ -500 ~
kill @s
