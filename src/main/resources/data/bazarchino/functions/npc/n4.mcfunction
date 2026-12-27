execute store result score #dia bz_dia run time query day
scoreboard players set #npc_n4 bz_ret 0
execute if score #npc_n4 bz_ret matches 0 if score @e[type=minecraft:villager,tag=bz_hablando,sort=nearest,limit=1] bz_dia = #dia bz_dia run function bazarchino:npc/n4__r0
execute if score #npc_n4 bz_ret matches 0 unless entity @s[nbt={SelectedItem:{tag:{bz:"cigar"}}}] unless entity @s[nbt={SelectedItem:{tag:{bz:"envuelto"}}}] run function bazarchino:npc/n4__r1
execute if score #npc_n4 bz_ret matches 0 if entity @s[tag=bz_con4] run function bazarchino:npc/n4__r2
execute if score #npc_n4 bz_ret matches 0 run item modify entity @s weapon.mainhand bazarchino:menos1
execute if score #npc_n4 bz_ret matches 0 store result score #gusta bz_dia run random value 1..3
execute if score #npc_n4 bz_ret matches 0 if score #gusta bz_dia matches 1..2 run function bazarchino:npc/n4__r3
execute if score #npc_n4 bz_ret matches 0 run scoreboard players operation @e[type=minecraft:villager,tag=bz_hablando,sort=nearest,limit=1] bz_dia = #dia bz_dia
execute if score #npc_n4 bz_ret matches 0 run tellraw @s [{"text": "Kevin: ", "color": "gold", "bold": true}, {"text": "¡Puaj! ¡Voy a llamar a la policía!", "color": "red", "bold": false}]
execute if score #npc_n4 bz_ret matches 0 run playsound minecraft:entity.villager.no neutral @a ~ ~ ~ 1 1
execute if score #npc_n4 bz_ret matches 0 at @s run function bazarchino:refuerzos
