scoreboard players set #wa_semillas bz_ret 0
execute if score #wa_semillas bz_ret matches 0 if score @s bz_deuda matches 8.. run function bazarchino:wa/semillas__r0
execute if score #wa_semillas bz_ret matches 0 run scoreboard players add @s bz_deuda 1
execute if score #wa_semillas bz_ret matches 0 unless score @s bz_sped matches 1.. run scoreboard players set @s bz_stim 2400
execute if score #wa_semillas bz_ret matches 0 run scoreboard players add @s bz_sped 1
execute if score #wa_semillas bz_ret matches 0 run tellraw @s {"text":"[WhatsApp] Chef Berto: Apuntada. En 2 minutos la tienes en el Alberto Chicote Stash.","color":"gold"}
execute if score #wa_semillas bz_ret matches 0 run function bazarchino:wa/deuda
execute if score #wa_semillas bz_ret matches 0 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.6
