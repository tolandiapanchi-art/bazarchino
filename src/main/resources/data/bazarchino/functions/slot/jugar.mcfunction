execute if score @e[type=minecraft:interaction,tag=bz_slot,distance=..0.1,limit=1] bz_slt matches 1.. run return 0
scoreboard players set #slot_jugar bz_ret 0
execute if score #slot_jugar bz_ret matches 0 unless entity @s[nbt={SelectedItem:{id:"minecraft:emerald",Count:1b}}] run function bazarchino:slot/jugar__r0
execute if score #slot_jugar bz_ret matches 0 unless entity @s[gamemode=creative] run item modify entity @s weapon.mainhand bazarchino:menos1
execute if score #slot_jugar bz_ret matches 0 store result score @e[type=minecraft:interaction,tag=bz_slot,distance=..0.1,limit=1] bz_r1 run random value 0..5
execute if score #slot_jugar bz_ret matches 0 store result score @e[type=minecraft:interaction,tag=bz_slot,distance=..0.1,limit=1] bz_r2 run random value 0..5
execute if score #slot_jugar bz_ret matches 0 store result score @e[type=minecraft:interaction,tag=bz_slot,distance=..0.1,limit=1] bz_r3 run random value 0..5
execute if score #slot_jugar bz_ret matches 0 run scoreboard players set @e[type=minecraft:interaction,tag=bz_slot,distance=..0.1,limit=1] bz_slt 1
execute if score #slot_jugar bz_ret matches 0 run playsound minecraft:block.lever.click block @a ~ ~1 ~ 1 0.8
execute if score #slot_jugar bz_ret matches 0 run playsound minecraft:entity.experience_orb.pickup block @a ~ ~1 ~ 1 0.6
