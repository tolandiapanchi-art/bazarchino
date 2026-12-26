execute if entity @a[tag=bz_ladron,dx=0,dy=0,dz=0] run tag @a[tag=bz_ladron] add bz_pillado
execute unless entity @a[tag=bz_ladron,dx=0,dy=0,dz=0] if entity @a[tag=bz_ladron,distance=..11] if block ~ ~ ~ #bazarchino:transparente positioned ^ ^ ^0.4 run function bazarchino:vigilar
