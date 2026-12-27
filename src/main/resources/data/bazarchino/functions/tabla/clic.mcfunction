advancement revoke @s only bazarchino:mesa_clic
execute unless predicate bazarchino:agachado run return 0
execute if entity @s[nbt={SelectedItem:{}}] run return 0
tag @s add bz_recoge
execute as @e[type=minecraft:villager,tag=bz_tabla,distance=..6,sort=nearest,limit=1] at @s run function bazarchino:tabla/recoger
tag @s remove bz_recoge
