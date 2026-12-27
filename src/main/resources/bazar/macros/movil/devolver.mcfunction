summon minecraft:item ~ ~ ~ {Tags:["bz_dev"],Item:{id:"minecraft:stone",Count:1b}}
$data modify entity @e[type=minecraft:item,tag=bz_dev,limit=1] Item set from entity @s Items[{Slot:$(s)b}]
$data remove entity @s Items[{Slot:$(s)b}]
execute at @a if score @p bz_tel = @s bz_tel run tp @e[type=minecraft:item,tag=bz_dev] @p
tag @e[type=minecraft:item,tag=bz_dev] remove bz_dev
