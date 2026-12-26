execute unless entity @s[tag=bz_tierra] on target run title @s actionbar {"text": "Falta la bolsa de tierra", "color": "yellow"}
execute if entity @s[tag=bz_tierra,tag=!bz_semilla] on target run title @s actionbar {"text": "Falta la semilla", "color": "yellow"}
execute if entity @s[tag=bz_semilla,tag=!bz_agua] on target run title @s actionbar {"text": "Falta regarla", "color": "yellow"}
execute if entity @s[tag=bz_agua,tag=!bz_lamp] on target run title @s actionbar {"text": "Falta la lámpara en su soporte", "color": "yellow"}
execute if entity @s[tag=bz_agua,tag=bz_lamp,scores={bz_grow=..3599}] on target run title @s actionbar {"text": "Creciendo...", "color": "green"}
execute if entity @s[tag=bz_agua,tag=bz_lamp,scores={bz_grow=3600..}] on target run title @s actionbar {"text": "¡Lista! Córtala con tijeras", "color": "gold"}
