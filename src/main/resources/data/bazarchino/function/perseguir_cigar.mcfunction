title @a[tag=bz_sospechoso] actionbar {"text":"Policía: ¡Alto! Vamos a registrarte","color":"red"}
execute facing entity @p[tag=bz_sospechoso] feet rotated ~ 0 if block ^ ^ ^0.6 #bazarchino:atravesable run tp @s ^ ^ ^0.14 ~ ~
execute as @a[tag=bz_sospechoso,distance=..2] at @s run function bazarchino:cacheo
