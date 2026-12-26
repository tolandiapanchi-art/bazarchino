advancement revoke @s only bazarchino:comer_galleta
execute store result score @s bz_r run random value 1..6
execute if score @s bz_r matches 1 run tellraw @s {"text": "Tu galleta dice: Hoy te sale todo redondo.", "color": "yellow"}
execute if score @s bz_r matches 1 run effect give @s minecraft:luck 120 1
execute if score @s bz_r matches 2 run tellraw @s {"text": "Tu galleta dice: Alguien va a correr mucho. Eres tú.", "color": "yellow"}
execute if score @s bz_r matches 2 run effect give @s minecraft:speed 45 1
execute if score @s bz_r matches 3 run tellraw @s {"text": "Tu galleta dice: Lo barato sale caro.", "color": "yellow"}
execute if score @s bz_r matches 3 run effect give @s minecraft:hunger 10 0
execute if score @s bz_r matches 4 run tellraw @s {"text": "Tu galleta dice: Mira por dónde pisas.", "color": "yellow"}
execute if score @s bz_r matches 4 run effect give @s minecraft:jump_boost 45 1
execute if score @s bz_r matches 5 run tellraw @s {"text": "Tu galleta dice: La noche no tiene secretos para ti.", "color": "yellow"}
execute if score @s bz_r matches 5 run effect give @s minecraft:night_vision 90 0
execute if score @s bz_r matches 6 run tellraw @s {"text": "Tu galleta dice: Sin ticket no hay devolución.", "color": "yellow"}
execute if score @s bz_r matches 6 run effect give @s minecraft:nausea 8 0
