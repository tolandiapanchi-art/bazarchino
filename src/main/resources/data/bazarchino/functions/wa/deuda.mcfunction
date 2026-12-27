execute store result score #hierro bz_wa run scoreboard players get @s bz_deuda
scoreboard players operation #hierro bz_wa *= #10 bz_wa
tellraw @s [{"text":"Debes ","color":"yellow"},{"score":{"name":"@s","objective":"bz_deuda"}},{"text":" semillas = "},{"score":{"name":"#hierro","objective":"bz_wa"}},{"text":" lingotes de hierro."}]
