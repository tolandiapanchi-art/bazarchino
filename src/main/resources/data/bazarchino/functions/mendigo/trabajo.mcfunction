scoreboard players set #mendigo_trabajo bz_ret 0
execute if score #mendigo_trabajo bz_ret matches 0 unless score @s bz_tel = @e[tag=bz_beni,limit=1] bz_due run function bazarchino:mendigo/trabajo__r0
execute if score #mendigo_trabajo bz_ret matches 0 if entity @s[nbt={SelectedItem:{id:"minecraft:leather",Count:1b}}] run function bazarchino:mendigo/trabajo__r1
execute if score #mendigo_trabajo bz_ret matches 0 if entity @s[nbt={SelectedItem:{id:"minecraft:paper",tag:{bz:"cigar"},Count:1b}}] run function bazarchino:mendigo/trabajo__r1
execute if score #mendigo_trabajo bz_ret matches 0 run function bazarchino:mendigo/cobrar
