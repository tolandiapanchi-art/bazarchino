scoreboard players set @s bz_trato 3
scoreboard players remove @s bz_xp 50
scoreboard players set @s bz_dtimer 1200
tellraw @s [{"text": "📱 Don Ramiro: ", "color": "gold", "bold": true}, {"text": "¿Que no? A mí nadie me dice que no. Mis muchachos irán a saludarte.", "color": "red", "bold": false}]
tellraw @s {"text": "Reputación -50", "color": "red"}
playsound minecraft:entity.vindicator.ambient hostile @s ~ ~ ~ 1 0.7
