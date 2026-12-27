scoreboard players set #win bz_mod 0
execute if score @s bz_r1 matches 0 if score @s bz_r2 matches 0 if score @s bz_r3 matches 0 run scoreboard players set #win bz_mod 5
execute if score @s bz_r1 matches 1 if score @s bz_r2 matches 1 if score @s bz_r3 matches 1 run scoreboard players set #win bz_mod 8
execute if score @s bz_r1 matches 2 if score @s bz_r2 matches 2 if score @s bz_r3 matches 2 run scoreboard players set #win bz_mod 12
execute if score @s bz_r1 matches 3 if score @s bz_r2 matches 3 if score @s bz_r3 matches 3 run scoreboard players set #win bz_mod 20
execute if score @s bz_r1 matches 4 if score @s bz_r2 matches 4 if score @s bz_r3 matches 4 run scoreboard players set #win bz_mod 35
execute if score @s bz_r1 matches 5 if score @s bz_r2 matches 5 if score @s bz_r3 matches 5 run scoreboard players set #win bz_mod 77
execute if score @s bz_r1 matches 0 if score @s bz_r2 matches 0 unless score @s bz_r3 matches 0 run scoreboard players set #win bz_mod 2
execute if score @s bz_r1 matches 0 if score @s bz_r3 matches 0 unless score @s bz_r2 matches 0 run scoreboard players set #win bz_mod 2
execute if score @s bz_r2 matches 0 if score @s bz_r3 matches 0 unless score @s bz_r1 matches 0 run scoreboard players set #win bz_mod 2
execute if score #win bz_mod matches 2 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:2b},PickupDelay:10s}
execute if score #win bz_mod matches 5 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:5b},PickupDelay:10s}
execute if score #win bz_mod matches 8 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:8b},PickupDelay:10s}
execute if score #win bz_mod matches 12 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:12b},PickupDelay:10s}
execute if score #win bz_mod matches 20 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:20b},PickupDelay:10s}
execute if score #win bz_mod matches 35 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:35b},PickupDelay:10s}
execute if score #win bz_mod matches 77 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:64b},PickupDelay:10s}
execute if score #win bz_mod matches 77 run summon minecraft:item ^ ^0.6 ^0.9 {Item:{id:"minecraft:diamond",Count:13b},PickupDelay:10s}
execute if score #win bz_mod matches 1.. run title @a[distance=..6] actionbar [{"text": "¡Premio! ", "color": "gold", "bold": true}, {"score": {"name": "#win", "objective": "bz_mod"}, "color": "aqua"}, {"text": " diamantes", "color": "aqua"}]
execute if score #win bz_mod matches 1.. run playsound minecraft:entity.player.levelup block @a ~ ~1 ~ 1 1.2
execute if score #win bz_mod matches 77 run playsound minecraft:ui.toast.challenge_complete block @a ~ ~1 ~ 1 1
execute unless score #win bz_mod matches 1.. run title @a[distance=..6] actionbar {"text": "Sin premio", "color": "gray"}
execute unless score #win bz_mod matches 1.. run playsound minecraft:block.note_block.bass block @a ~ ~1 ~ 1 0.6
execute unless score #win bz_mod matches 1.. run scoreboard players set @s bz_slt 0
execute unless score #win bz_mod matches 1.. run data modify entity @e[type=minecraft:item_display,distance=..0.1,limit=1,tag=bz_slot_body] item.tag.CustomModelData set value 9400
