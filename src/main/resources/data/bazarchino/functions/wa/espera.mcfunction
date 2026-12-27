scoreboard players remove @s bz_stim 1
execute if score @s bz_stim matches 1.. run return 0
scoreboard players remove @s bz_sped 1
scoreboard players add @s bz_slisto 1
scoreboard players set @s bz_stim 2400
tellraw @s {"text":"[WhatsApp] Chef Berto: Tienes una semilla esperando en el Alberto Chicote Stash.","color":"green"}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1.2
