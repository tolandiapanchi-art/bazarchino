tag @s add bz_con2
tellraw @s [{"text": "Wei: ", "color": "gold", "bold": true}, {"text": "¡Está muy bueno! Te agrego al WhatsApp.", "color": "green", "bold": false}]
playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1
scoreboard players add #ver bz_ver 1
execute unless entity @s[nbt={Inventory:[{tag:{bz:"phone"}}]}] unless entity @s[nbt={Inventory:[{tag:{bz:"phone"},Slot:-106b}]}] run function bazarchino:dar_phone
