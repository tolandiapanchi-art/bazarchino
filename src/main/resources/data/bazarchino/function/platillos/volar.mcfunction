execute as @a if score @s bz_id = @e[type=minecraft:item_display,tag=bz_pactual,limit=1] bz_id run tag @s add bz_dueno
execute if entity @a[tag=bz_dueno,nbt={Health:0.0f}] run return run tag @a remove bz_dueno
execute unless entity @a[tag=bz_dueno,distance=..40] run return run function bazarchino:platillos/perdido
scoreboard players remove @s bz_vida 1
execute if score @s bz_vida matches ..0 run tag @s add bz_regreso
function bazarchino:platillos/paso
execute if entity @s[tag=!bz_fin] at @s run function bazarchino:platillos/paso
execute if entity @s[tag=!bz_fin] run function bazarchino:platillos/girar
execute if entity @s[tag=bz_fin] run function bazarchino:platillos/recoger
tag @a remove bz_dueno
