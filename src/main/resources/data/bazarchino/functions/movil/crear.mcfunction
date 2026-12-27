summon minecraft:chest_boat ~ ~ ~ {Type:"mangrove",Tags:["bz_movil","bz_nuevo_m"],NoGravity:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text": "Phone"}',Passengers:[{id:"minecraft:item_display",Tags:["bz_movil_pas"]}]}
scoreboard players operation @e[type=minecraft:chest_boat,tag=bz_nuevo_m] bz_tel = #tel bz_tel
scoreboard players set @e[type=minecraft:chest_boat,tag=bz_nuevo_m] bz_pant 0
execute as @e[type=minecraft:chest_boat,tag=bz_nuevo_m] run function bazarchino:movil/pintar
tag @e[type=minecraft:chest_boat] remove bz_nuevo_m
