execute on target run function bazarchino:pot/lista
execute if entity @s[tag=bz_tierra,tag=bz_semilla,tag=bz_agua,tag=bz_stand,tag=bz_lamp,scores={bz_grow=..3599}] on target run title @s actionbar {"text":"Creciendo...","color":"green"}
execute if entity @s[scores={bz_grow=3600..}] on target run title @s actionbar {"text":"¡Lista! Córtala con tijeras","color":"gold"}
