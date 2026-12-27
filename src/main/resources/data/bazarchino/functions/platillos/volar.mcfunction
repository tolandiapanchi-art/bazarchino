execute as @a if score @s bz_id = @e[type=minecraft:item_display,tag=bz_pactual,limit=1] bz_id run tag @s add bz_dueno
scoreboard players set #platillos_volar bz_ret 0
execute if score #platillos_volar bz_ret matches 0 if entity @a[tag=bz_dueno,nbt={Health:0.0f}] run function bazarchino:platillos/volar__r0
execute if score #platillos_volar bz_ret matches 0 unless entity @a[tag=bz_dueno,distance=..40] run function bazarchino:platillos/volar__r1
execute if score #platillos_volar bz_ret matches 0 run scoreboard players remove @s bz_vida 1
execute if score #platillos_volar bz_ret matches 0 if score @s bz_vida matches ..0 run tag @s add bz_regreso
execute if score #platillos_volar bz_ret matches 0 run function bazarchino:platillos/paso
execute if score #platillos_volar bz_ret matches 0 if entity @s[tag=!bz_fin] at @s run function bazarchino:platillos/paso
execute if score #platillos_volar bz_ret matches 0 if entity @s[tag=!bz_fin] run function bazarchino:platillos/girar
execute if score #platillos_volar bz_ret matches 0 if entity @s[tag=bz_fin] run function bazarchino:platillos/recoger
execute if score #platillos_volar bz_ret matches 0 run tag @a remove bz_dueno
