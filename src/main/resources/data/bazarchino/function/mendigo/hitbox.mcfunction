execute unless entity @e[type=minecraft:interaction,tag=bz_mclic,distance=..0.7] run summon minecraft:interaction ~ ~ ~ {Tags:["bz_mclic"],width:0.9f,height:2.2f,response:1b}
tp @e[type=minecraft:interaction,tag=bz_mclic,distance=..0.7,sort=nearest,limit=1] ~ ~ ~
tag @e[type=minecraft:interaction,tag=bz_mclic,distance=..0.1,sort=nearest,limit=1] remove bz_mviejo
