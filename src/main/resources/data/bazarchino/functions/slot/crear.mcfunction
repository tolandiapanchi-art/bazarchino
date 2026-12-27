# no apilar dos en el mismo sitio
scoreboard players set #slot_crear bz_ret 0
execute if score #slot_crear bz_ret matches 0 if entity @e[type=minecraft:interaction,tag=bz_slot,distance=..0.1,limit=1] run function bazarchino:slot/crear__r0
execute if score #slot_crear bz_ret matches 0 run summon minecraft:interaction ~ ~ ~ {Tags:["bz_slot","bz_slot_n","bz_slot_p"],width:1.06f,height:2.04f,response:1b}
execute if score #slot_crear bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_slot_p","bz_slot_n","bz_slot_body"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9400}}}
execute if score #slot_crear bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_slot_p","bz_slot_n","bz_slot_lever"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9402}}}
execute if score #slot_crear bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_slot_p","bz_slot_n","bz_slot_r1"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9420}}}
execute if score #slot_crear bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_slot_p","bz_slot_n","bz_slot_r2"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9440}}}
execute if score #slot_crear bz_ret matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["bz_slot_p","bz_slot_n","bz_slot_r3"],item_display:"none",transformation:{translation:[0f,0.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",Count:1b,tag:{CustomModelData:9460}}}
execute if score #slot_crear bz_ret matches 0 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r1] bz_fr 9420
execute if score #slot_crear bz_ret matches 0 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r2] bz_fr 9440
execute if score #slot_crear bz_ret matches 0 run scoreboard players set @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_r3] bz_fr 9460
execute if score #slot_crear bz_ret matches 0 run $execute as @e[tag=bz_slot_n,distance=..0.1] run tp @s ~ ~ ~ $(y) 0
execute if score #slot_crear bz_ret matches 0 run tag @e[tag=bz_slot_n] remove bz_slot_n
execute if score #slot_crear bz_ret matches 0 run fill ~ ~ ~ ~ ~1 ~ minecraft:barrier replace minecraft:air
execute if score #slot_crear bz_ret matches 0 run playsound minecraft:block.anvil.use block @a ~ ~1 ~ 0.6 1.4
