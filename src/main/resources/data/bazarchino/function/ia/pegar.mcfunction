execute if score @s bz_cd matches 1.. run return 0
damage @p[tag=bz_obj] 4 minecraft:mob_attack by @s
playsound minecraft:entity.player.attack.strong hostile @a ~ ~ ~ 1 1
scoreboard players set @s bz_cd 20
