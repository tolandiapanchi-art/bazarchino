kill @e[type=minecraft:item_display,tag=bz_empaq_top,distance=..1]
kill @e[type=minecraft:item,distance=..2,nbt={Item:{tag:{bz:"relleno"}}}]
execute as @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:dropper",Count:1b}}] if data entity @s Item.tag.display.Name unless data entity @s Item.tag run data modify entity @s Item.tag merge value {bz:"empaq",CustomModelData:8955}
kill @s
