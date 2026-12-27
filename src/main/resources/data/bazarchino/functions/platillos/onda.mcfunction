damage @s 4 minecraft:player_attack by @p[tag=bz_tocador]
execute facing entity @p[tag=bz_tocador] feet rotated ~ 0 positioned ^ ^ ^-1.2 if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air run tp @s ~ ~ ~
