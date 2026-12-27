execute as @a if entity @s[nbt={SelectedItem:{id:"minecraft:paper",tag:{bz:"phone"},Count:1b}}] run item replace entity @s weapon.mainhand with written_book{CustomModelData:8830,bz:"phone",bz_max:1,bz_glint:0b,title:"Phone",author:"Phone",pages:['"Abriendo..."'],HideFlags:32}
scoreboard players add @a bz_ver 0
execute as @a if entity @s[nbt={SelectedItem:{id:"minecraft:written_book",tag:{bz:"phone"},Count:1b}}] unless score @s bz_ver = #ver bz_ver at @s run function bazarchino:movil/abrir
