execute if entity @s[tag=bz_t_cigar] as @p[tag=bz_recoge] run loot give @s loot bazarchino:tabla/mesa_cigar
execute if entity @s[tag=bz_t_pack] as @p[tag=bz_recoge] run loot give @s loot bazarchino:tabla/packing
execute on passengers run kill @s
tp @s ~ -500 ~
kill @s
