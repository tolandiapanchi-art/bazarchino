execute if block ~ ~ ~ minecraft:dropper run setblock ~ ~ ~ minecraft:air destroy
kill @e[type=minecraft:item,distance=..2,nbt={Item:{tag:{bz:"relleno"}}}]
kill @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:dropper",Count:1b}}]
kill @e[type=minecraft:item_display,tag=bz_empaq_top,distance=..1]
kill @e[type=minecraft:item_display,tag=bz_anim,distance=..1.5]
setblock ~ ~ ~ bazarchino:mesa_baggie
kill @s
