playsound minecraft:block.bell.use master @a ~ ~ ~ 3 1.4
tellraw @a[distance=..30] {"text":"警察！ ¡La policía! Has roto el cristal","color":"red","bold":true}
execute unless entity @e[type=minecraft:vindicator,tag=bz_poli_combate,distance=..32] run function bazarchino:refuerzos
