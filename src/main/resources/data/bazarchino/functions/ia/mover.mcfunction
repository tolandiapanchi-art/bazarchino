tag @a remove bz_obj
execute if entity @s[tag=bz_perseguidor] run tag @p[tag=bz_persig] add bz_obj
execute if entity @s[tag=bz_poli_combate] run tag @p[gamemode=!creative,gamemode=!spectator,distance=..40] add bz_obj
execute if entity @s[tag=bz_sicario] run tag @p[gamemode=!creative,gamemode=!spectator,distance=..40] add bz_obj
execute if entity @s[tag=bz_dummy] run tag @p[gamemode=!creative,gamemode=!spectator,distance=..40] add bz_obj
execute if block ~ ~-0.01 ~ #bazarchino:paso run tp @s ~ ~-0.25 ~
scoreboard players remove @s[scores={bz_cd=1..}] bz_cd 1
execute if entity @p[tag=bz_obj,distance=1.4..] at @s facing entity @p[tag=bz_obj] feet rotated ~ 0 run function bazarchino:ia/paso
execute at @s if entity @p[tag=bz_obj,distance=..2.2] run function bazarchino:ia/pegar
scoreboard players add @s bz_atasco 1
execute at @s if entity @p[tag=bz_obj,distance=..3] run scoreboard players set @s bz_atasco 0
execute if score @s bz_atasco matches 100.. at @p[tag=bz_obj,tag=!bz_montado] rotated ~ 0 run function bazarchino:ia/aparecer_detras
tag @a remove bz_obj
