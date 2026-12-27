$give @s minecraft:emerald $(n)
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1
$tellraw @s [{"text": "+$(n) esmeraldas", "color": "green"}]
