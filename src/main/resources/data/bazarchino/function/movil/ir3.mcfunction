scoreboard players set @s bz_pant 3
function bazarchino:movil/pintar
execute at @a if score @p bz_tel = @s bz_tel run playsound minecraft:ui.button.click master @p ~ ~ ~ 0.4 1.5
