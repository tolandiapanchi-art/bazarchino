advancement revoke @s only bazarchino:fumar
effect give @s minecraft:nausea 10 0
scoreboard players add @s[scores={bz_fum=..9}] bz_fum 1
scoreboard players add @s bz_fum 0
function bazarchino:corazones
effect give @s minecraft:regeneration 3 1
execute at @s anchored eyes run particle minecraft:campfire_cosy_smoke ^ ^ ^0.6 0.1 0.1 0.1 0.01 12
