data modify storage bazarchino:m que set value "nada (no llevabas nada)"
data modify storage bazarchino:m motivo set value "Multa"
execute if score @s bz_que matches 1 run data modify storage bazarchino:m que set value "lingotes de hierro"
execute if score @s bz_que matches 2 run data modify storage bazarchino:m que set value "lingotes de oro"
execute if score @s bz_que matches 3 run data modify storage bazarchino:m que set value "esmeraldas"
execute if score @s bz_que matches 4 run data modify storage bazarchino:m que set value "diamante(s)"
execute if score @s bz_que matches 5 run data modify storage bazarchino:m que set value "lingote(s) de netherita"
execute if score @s bz_que matches 6 run data modify storage bazarchino:m que set value "lingotes de cobre"
execute if score @s bz_motivo matches 1 run data modify storage bazarchino:m motivo set value "Chino Li te pilló robando"
execute if score @s bz_motivo matches 2 run data modify storage bazarchino:m motivo set value "La policía te abatió"
execute if score @s bz_motivo matches 3 run data modify storage bazarchino:m motivo set value "Molestaste a China Mei"
execute if score @s bz_motivo matches 4 run data modify storage bazarchino:m motivo set value "Llevabas un Cigar encima"
execute store result storage bazarchino:m n int 1 run scoreboard players get @s bz_cant
function bazarchino:dar_multa with storage bazarchino:m
tag @s remove bz_multa_pend
