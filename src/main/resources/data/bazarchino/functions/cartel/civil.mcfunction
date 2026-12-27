scoreboard players set #p bz_tmp 0
scoreboard players set #mix bz_tmp 0
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz:"cogollo"}}}] run function bazarchino:cartel/prod/1
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz:"envuelto"}}}] run function bazarchino:cartel/prod/2
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz:"cigar"}}}] run function bazarchino:cartel/prod/3
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz:"seta_baggie"}}}] run function bazarchino:cartel/prod/4
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz:"cocaine_baggie"}}}] run function bazarchino:cartel/prod/5
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz:"cristal_baggie"}}}] run function bazarchino:cartel/prod/6
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz_mix:1}}}] run scoreboard players set #mix bz_tmp 1
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz_mix:2}}}] run scoreboard players set #mix bz_tmp 2
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz_mix:3}}}] run scoreboard players set #mix bz_tmp 3
execute if entity @p[tag=bz_vend,nbt={SelectedItem:{tag:{bz_mix:4}}}] run scoreboard players set #mix bz_tmp 4
scoreboard players set #cartel_civil bz_ret 0
execute if score #cartel_civil bz_ret matches 0 if score #p bz_tmp matches 0 run function bazarchino:cartel/civil__r0
execute if score #cartel_civil bz_ret matches 0 if entity @s[tag=bz_fan] run function bazarchino:cartel/civil__r1
execute if score #cartel_civil bz_ret matches 0 if entity @s[tag=bz_no] run function bazarchino:cartel/civil__r2
execute if score #cartel_civil bz_ret matches 0 run function bazarchino:cartel/muestra
