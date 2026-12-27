execute if data entity @s interaction on target run function bazarchino:slot/jugar
data remove entity @s interaction
execute if data entity @s attack on attacker if predicate bazarchino:agachado run function bazarchino:slot/romper
data remove entity @s attack
execute if score @s bz_slt matches 1.. run function bazarchino:slot/girar
