execute store result score #dc bz_wa run scoreboard players get @s bz_cdeuda
scoreboard players operation #dc bz_wa *= #10 bz_wa
tellraw @s [{"text": "Debes ", "color": "aqua"}, {"score": {"name": "@s", "objective": "bz_cdeuda"}}, {"text": " Coca Seeds = "}, {"score": {"name": "#dc", "objective": "bz_wa"}}, {"text": " esmeraldas."}]
