scoreboard players set #pot_usar bz_ret 0
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz:"tierra"}}}] run function bazarchino:pot/usar__r0
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz:"semilla"}}}] run function bazarchino:pot/usar__r1
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz:"stand"}}}] run function bazarchino:pot/usar__r2
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz:"lampara"}}}] run function bazarchino:pot/usar__r3
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz:"semilla_coca"}}}] run function bazarchino:pot/usar__r4
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{tag:{bz:"speedgrow"}}}] run function bazarchino:pot/usar__r5
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{id:"minecraft:water_bucket",Count:1b}}] run function bazarchino:pot/usar__r6
execute if score #pot_usar bz_ret matches 0 if entity @s[nbt={SelectedItem:{id:"minecraft:shears",Count:1b}}] run function bazarchino:pot/usar__r7
execute if score #pot_usar bz_ret matches 0 as @e[type=minecraft:interaction,tag=bz_sel,limit=1] run function bazarchino:pot/info
