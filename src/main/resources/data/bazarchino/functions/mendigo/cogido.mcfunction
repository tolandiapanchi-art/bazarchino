playsound minecraft:block.chest.close block @a ~ ~ ~ 1 1
scoreboard players operation #tel bz_tel = @s bz_due
execute as @a if score @s bz_tel = #tel bz_tel run tellraw @s [{"text":"Chino Beni: ","color":"gold","bold":true},{"text":"He cogido del cofre estos Cigars: ","color":"white","bold":false},{"score":{"name":"#coge","objective":"bz_stock"},"color":"aqua","bold":false}]
