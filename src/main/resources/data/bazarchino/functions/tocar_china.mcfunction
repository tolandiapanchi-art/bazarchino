advancement revoke @s only bazarchino:china
playsound minecraft:entity.slime.squish neutral @a ~ ~ ~ 1 1
execute as @e[type=minecraft:villager,tag=china,sort=nearest,limit=1] at @s run function bazarchino:tocar_hombros
execute store result score @s bz_r run random value 1..5
execute if score @s bz_r matches 1 run title @s actionbar {"text":"走开！不要碰我！","color":"red"}
execute if score @s bz_r matches 1 run damage @s 4 minecraft:mob_attack by @e[type=minecraft:villager,tag=china,sort=nearest,limit=1]
execute if score @s bz_r matches 2..5 run title @s actionbar {"text":"送你一个小礼物！","color":"green"}
execute if score @s bz_r matches 2..5 run give @s minecraft:slime_ball{display:{Name:'{"text": "Squishy", "italic": false}'}} 1
