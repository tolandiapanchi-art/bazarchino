scoreboard players add @s bz_slt 1
scoreboard players operation #p bz_mod = @s bz_slt
scoreboard players operation #p bz_mod %= #2 bz_mod
# palanca
execute if score @s bz_slt matches 2 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_lever] item.tag.CustomModelData set value 9403
execute if score @s bz_slt matches 4 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_lever] item.tag.CustomModelData set value 9404
execute if score @s bz_slt matches 10 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_lever] item.tag.CustomModelData set value 9403
execute if score @s bz_slt matches 13 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_lever] item.tag.CustomModelData set value 9402
# luces
execute if score @s bz_slt matches 4 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 8 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 12 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 16 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 20 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 24 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 28 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 32 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 36 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 40 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 44 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 48 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 52 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 56 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
# rodillo 1
execute if score @s bz_slt matches ..29 if score #p bz_mod matches 0 run scoreboard players add @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 1
execute if score @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr matches 9422.. run scoreboard players remove @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 12
execute if score @s bz_slt matches 30 if score @s bz_r1 matches 0 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9410
execute if score @s bz_slt matches 30 if score @s bz_r1 matches 1 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9412
execute if score @s bz_slt matches 30 if score @s bz_r1 matches 2 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9414
execute if score @s bz_slt matches 30 if score @s bz_r1 matches 3 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9416
execute if score @s bz_slt matches 30 if score @s bz_r1 matches 4 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9418
execute if score @s bz_slt matches 30 if score @s bz_r1 matches 5 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9420
execute if score @s bz_slt matches ..30 as @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] store result entity @s item.tag.CustomModelData int 1 run scoreboard players get @s bz_fr
execute if score @s bz_slt matches 30 run playsound minecraft:block.note_block.hat block @a ~ ~1 ~ 1 0.8999999999999999
# rodillo 2
execute if score @s bz_slt matches ..43 if score #p bz_mod matches 0 run scoreboard players add @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 1
execute if score @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr matches 9442.. run scoreboard players remove @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 12
execute if score @s bz_slt matches 44 if score @s bz_r2 matches 0 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9430
execute if score @s bz_slt matches 44 if score @s bz_r2 matches 1 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9432
execute if score @s bz_slt matches 44 if score @s bz_r2 matches 2 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9434
execute if score @s bz_slt matches 44 if score @s bz_r2 matches 3 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9436
execute if score @s bz_slt matches 44 if score @s bz_r2 matches 4 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9438
execute if score @s bz_slt matches 44 if score @s bz_r2 matches 5 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9440
execute if score @s bz_slt matches ..44 as @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] store result entity @s item.tag.CustomModelData int 1 run scoreboard players get @s bz_fr
execute if score @s bz_slt matches 44 run playsound minecraft:block.note_block.hat block @a ~ ~1 ~ 1 1.1
# rodillo 3
execute if score @s bz_slt matches ..57 if score #p bz_mod matches 0 run scoreboard players add @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 1
execute if score @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr matches 9462.. run scoreboard players remove @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 12
execute if score @s bz_slt matches 58 if score @s bz_r3 matches 0 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9450
execute if score @s bz_slt matches 58 if score @s bz_r3 matches 1 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9452
execute if score @s bz_slt matches 58 if score @s bz_r3 matches 2 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9454
execute if score @s bz_slt matches 58 if score @s bz_r3 matches 3 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9456
execute if score @s bz_slt matches 58 if score @s bz_r3 matches 4 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9458
execute if score @s bz_slt matches 58 if score @s bz_r3 matches 5 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9460
execute if score @s bz_slt matches ..58 as @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] store result entity @s item.tag.CustomModelData int 1 run scoreboard players get @s bz_fr
execute if score @s bz_slt matches 58 run playsound minecraft:block.note_block.hat block @a ~ ~1 ~ 1 1.3
execute if score @s bz_slt matches ..57 if score #p bz_mod matches 0 run playsound minecraft:block.wooden_button.click_on block @a ~ ~1 ~ 0.3 1.8
execute if score @s bz_slt matches 60 run function bazarchino:slot/premio
# celebración
execute if score @s bz_slt matches 63 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 66 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 69 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 72 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 75 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 78 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 81 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 84 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 87 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 90 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 93 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 96 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 99 run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9401
execute if score @s bz_slt matches 61..99 if score #p bz_mod matches 0 run particle minecraft:wax_on ~ ~2 ~ 0.4 0.2 0.4 1 3
execute if score @s bz_slt matches 100.. run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
execute if score @s bz_slt matches 100.. run scoreboard players set @s bz_slt 0
