summon minecraft:marker ~ ~ ~ {Tags:["bz_cofre","bz_cofre_n"]}
scoreboard players operation @e[type=minecraft:marker,tag=bz_cofre_n] bz_cid = @e[type=minecraft:villager,tag=bz_beni,limit=1] bz_cid
tag @e[type=minecraft:marker,tag=bz_cofre_n] remove bz_cofre_n
tag @e[type=minecraft:villager,tag=bz_beni] add bz_yendo
