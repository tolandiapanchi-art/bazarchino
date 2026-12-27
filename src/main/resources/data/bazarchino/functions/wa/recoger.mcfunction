advancement revoke @s only bazarchino:chicote
scoreboard players set #wa_recoger bz_ret 0
execute if score #wa_recoger bz_ret matches 0 if score @s bz_slisto matches 1.. run function bazarchino:wa/recoger__r0
execute if score #wa_recoger bz_ret matches 0 if score @s bz_clisto matches 1.. run function bazarchino:wa/recoger__r1
execute if score #wa_recoger bz_ret matches 0 if score @s bz_cped matches 1.. store result score #cs bz_wa run scoreboard players get @s bz_ctim
execute if score #wa_recoger bz_ret matches 0 if score @s bz_cped matches 1.. run scoreboard players operation #cs bz_wa /= #20 bz_wa
execute if score #wa_recoger bz_ret matches 0 if score @s bz_cped matches 1.. run tellraw @s [{"text":"Coca Seeds: faltan ","color":"aqua"},{"score":{"name":"#cs","objective":"bz_wa"}},{"text":" s"}]
execute if score #wa_recoger bz_ret matches 0 if score @s bz_sped matches 1.. store result score #seg bz_wa run scoreboard players get @s bz_stim
execute if score #wa_recoger bz_ret matches 0 if score @s bz_sped matches 1.. run scoreboard players operation #seg bz_wa /= #20 bz_wa
execute if score #wa_recoger bz_ret matches 0 if score @s bz_sped matches 1.. run title @s actionbar [{"text":"Aún no. Faltan ","color":"red"},{"score":{"name":"#seg","objective":"bz_wa"}},{"text":" s"}]
