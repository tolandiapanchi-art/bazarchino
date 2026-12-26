advancement revoke @s only bazarchino:negro
execute store success score @s bz_r if items entity @s container.* minecraft:paper[minecraft:custom_data~{bz:"cigar"}]
execute if score @s bz_r matches 0 run function bazarchino:dar_cigar
execute if score @s bz_r matches 0 run tellraw @s {"text":"嘘… Shhh, toma un Cigar. Que no te lo vea la policía.","color":"gray"}
execute if score @s bz_r matches 1 run tellraw @s {"text":"Ya tienes uno. ¡Vete!","color":"gray"}
execute unless items entity @s container.* *[minecraft:custom_data~{bz:"phone"}] run function bazarchino:dar_phone
