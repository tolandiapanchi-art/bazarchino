playsound minecraft:item.trident.return player @a ~ ~ ~ 1 1.4
scoreboard players set #platillos_devolver bz_ret 0
execute if score #platillos_devolver bz_ret matches 0 if entity @s[nbt={SelectedItem:{id:"minecraft:paper",tag:{bz:"platillo_solo"},Count:1b}}] run function bazarchino:platillos/devolver__r0
execute if score #platillos_devolver bz_ret matches 0 run clear @s minecraft:paper{bz:"platillo_solo"}
execute if score #platillos_devolver bz_ret matches 0 run give @s minecraft:carrot_on_a_stick{bz:"platillos",CustomModelData:8880,bz_max:1,display:{Name:'{"text": "Platillos", "color": "gold", "italic": false}',Lore:['{"text":"Clic: tocar. Agachado + clic: lanzar","color":"gray","italic":false}']}}
