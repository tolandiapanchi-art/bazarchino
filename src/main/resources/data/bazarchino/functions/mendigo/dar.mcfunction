execute store result score #c bz_stock run data get entity @s SelectedItem.Count
scoreboard players operation @e[tag=bz_beni] bz_stock += #c bz_stock
item replace entity @s weapon.mainhand with minecraft:air
execute at @e[tag=bz_beni] run forceload add ~ ~
playsound minecraft:entity.item.pickup neutral @a ~ ~ ~ 1 0.8
tellraw @s [{"text":"Chino Beni: ","color":"gold","bold":true},{"text":"Guardado. Me quedan por vender: ","color":"white","bold":false},{"score":{"name":"@e[tag=bz_beni,limit=1]","objective":"bz_stock"},"color":"aqua","bold":false}]
