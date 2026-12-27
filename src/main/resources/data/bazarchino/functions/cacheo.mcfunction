execute if entity @s[nbt={Inventory:[{tag:{bz:"cigar"}}]}] run tellraw @s {"text":"La policía te ha registrado y ha encontrado el Cigar","color":"red"}
clear @s minecraft:paper{bz:"cigar"}
execute if entity @s[nbt={Inventory:[{tag:{bz_ilegal:"si"}}]}] run tellraw @s {"text":"La policía te ha requisado la mercancía","color":"red"}
bzclear @s {bz_ilegal:"si"}
playsound minecraft:block.bell.use master @s ~ ~ ~ 1 1
scoreboard players set #suelo bz_n 0
scoreboard players set @s bz_motivo 4
function bazarchino:multa
