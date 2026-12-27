execute unless entity @s[gamemode=creative] run summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:villager_spawn_egg",Count:1b,tag:{bz:"tragaperras",CustomModelData:9470,EntityTag:{id:"minecraft:villager",Tags:["bz_slot_new"],NoAI:1,Silent:1},display:{Name:'{"text": "Tragaperras", "color": "gold", "italic": false}',Lore:['{"text": "Clic con una esmeralda para jugar. Agachado y golpe para recogerla", "color": "gray", "italic": false}']}}}}
fill ~ ~ ~ ~ ~1 ~ minecraft:air replace minecraft:barrier
playsound minecraft:block.anvil.break block @a ~ ~1 ~ 0.7 1.3
kill @e[tag=bz_slot_p,distance=..0.1]
