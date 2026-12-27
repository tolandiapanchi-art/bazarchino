advancement revoke @s only bazarchino:mendigo_cofre
execute if score @s bz_ccd matches 1.. run return 0
scoreboard players set @s bz_ccd 8
function bazarchino:mendigo/hablar
