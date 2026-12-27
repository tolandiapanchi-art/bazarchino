# mira hacia quien la coloca
execute if entity @p[y_rotation=-45..44.99] run bzm bazarchino:slot/crear {y:180}
execute if entity @p[y_rotation=45..134.99] run bzm bazarchino:slot/crear {y:-90}
execute if entity @p[y_rotation=135..-135.01] run bzm bazarchino:slot/crear {y:0}
execute if entity @p[y_rotation=-135..-45.01] run bzm bazarchino:slot/crear {y:90}
tp @s ~ -300 ~
kill @s
