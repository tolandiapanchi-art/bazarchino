scoreboard players set #ok bz_tmp 0
execute if entity @s[nbt={SelectedItem:{tag:{bz:"cogollo"}}}] run scoreboard players set #ok bz_tmp 1
execute if entity @s[nbt={SelectedItem:{tag:{bz:"envuelto"}}}] run scoreboard players set #ok bz_tmp 1
execute if entity @s[nbt={SelectedItem:{tag:{bz:"cigar"}}}] run scoreboard players set #ok bz_tmp 1
execute if entity @s[nbt={SelectedItem:{tag:{bz:"seta_baggie"}}}] run scoreboard players set #ok bz_tmp 1
execute if entity @s[nbt={SelectedItem:{tag:{bz:"cocaine_baggie"}}}] run scoreboard players set #ok bz_tmp 1
execute if entity @s[nbt={SelectedItem:{tag:{bz:"cristal_baggie"}}}] run scoreboard players set #ok bz_tmp 1
scoreboard players set #cartel_mezcla_3 bz_ret 0
execute if score #cartel_mezcla_3 bz_ret matches 0 if score #ok bz_tmp matches 0 run function bazarchino:cartel/mezcla/3__r0
execute if score #cartel_mezcla_3 bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz_mix:1}}}] run function bazarchino:cartel/mezcla/3__r1
execute if score #cartel_mezcla_3 bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz_mix:2}}}] run function bazarchino:cartel/mezcla/3__r1
execute if score #cartel_mezcla_3 bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz_mix:3}}}] run function bazarchino:cartel/mezcla/3__r1
execute if score #cartel_mezcla_3 bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz_mix:4}}}] run function bazarchino:cartel/mezcla/3__r1
execute if score #cartel_mezcla_3 bz_ret matches 0 store result score #n bz_tmp run data get entity @s SelectedItem.Count
execute if score #cartel_mezcla_3 bz_ret matches 0 store result score #i bz_tmp run clear @s minecraft:glow_berries 0
execute if score #cartel_mezcla_3 bz_ret matches 0 if score #i bz_tmp < #n bz_tmp run function bazarchino:cartel/mezcla/3__r2
execute if score #cartel_mezcla_3 bz_ret matches 0 store result storage bazarchino:cartel mix.c int 1 run scoreboard players get #n bz_tmp
execute if score #cartel_mezcla_3 bz_ret matches 0 run bzm bazarchino:cartel/mezcla/gastar3 with storage bazarchino:cartel mix
execute if score #cartel_mezcla_3 bz_ret matches 0 run item modify entity @s weapon.mainhand bazarchino:mix3
execute if score #cartel_mezcla_3 bz_ret matches 0 run playsound minecraft:block.brewing_stand.brew block @a ~ ~ ~ 1 1
execute if score #cartel_mezcla_3 bz_ret matches 0 run tellraw @s [{"text": "Abuelo Chen: ", "color": "gold", "bold": true}, {"text": "Variedad Farolillo. Se vende más cara.", "color": "green", "bold": false}]
