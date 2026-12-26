execute as @e[type=minecraft:item_display,tag=bz_anim,distance=..1.5] run kill @s
execute as @e[type=minecraft:item_display,tag=bz_mesa_top,distance=..1] run kill @s
kill @e[type=minecraft:item,distance=..2,nbt={Item:{components:{"minecraft:custom_data":{bz:"relleno"}}}}]
execute as @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:dropper"}}] if data entity @s Item.components."minecraft:custom_name" unless data entity @s Item.components."minecraft:custom_data" run data modify entity @s Item.components."minecraft:custom_data" set value {bz:"mesa"}
kill @s
