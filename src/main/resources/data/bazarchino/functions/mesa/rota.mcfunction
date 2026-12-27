execute as @e[type=minecraft:item_display,tag=bz_anim,distance=..1.5] run kill @s
execute as @e[type=minecraft:item_display,tag=bz_mesa_top,distance=..1] run kill @s
kill @e[type=minecraft:item,distance=..2,nbt={Item:{tag:{bz:"relleno"}}}]
execute as @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:dropper",Count:1b}}] if data entity @s Item.tag.display.Name unless data entity @s Item.tag run data modify entity @s Item.tag set value {bz:"mesa"}
kill @s
