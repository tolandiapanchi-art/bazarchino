scoreboard players remove @s bz_ctim 1
execute if score @s bz_ctim matches 1.. run return 0
scoreboard players remove @s bz_cped 1
scoreboard players add @s bz_clisto 1
scoreboard players set @s bz_ctim 2400
tellraw @s {"text": "[WhatsApp] Chef Berto: Tienes unas Coca Seeds esperando en el Alberto Chicote Stash.", "color": "green"}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.2
