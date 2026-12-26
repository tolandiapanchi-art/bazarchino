clear @s minecraft:paper[minecraft:custom_data~{bz:"cigar"}]
tellraw @s {"text":"La policía te ha registrado y ha encontrado el Cigar","color":"red"}
playsound minecraft:block.bell.use master @s ~ ~ ~ 1 1
scoreboard players set #suelo bz_n 0
scoreboard players set @s bz_motivo 4
function bazarchino:multa
