scoreboard players operation @s bz_r = @s bz_wa
scoreboard players set @s bz_wa 0
execute if score @s bz_r matches 51 run return run function bazarchino:wa/semillas
execute if score @s bz_r matches 9 if entity @s[tag=bz_entrega] run return run function bazarchino:wa/fin
execute if score @s bz_r matches 11 if entity @s[tag=bz_con1] run function bazarchino:wa/pedir {q:1,p:1,n:"Paco",t:"Cigar"}
execute if score @s bz_r matches 12 if entity @s[tag=bz_con1] run function bazarchino:wa/pedir {q:1,p:2,n:"Paco",t:"Cogollo"}
execute if score @s bz_r matches 13 if entity @s[tag=bz_con1] run function bazarchino:wa/pedir {q:1,p:3,n:"Paco",t:"Cogollo Envuelto"}
execute if score @s bz_r matches 21 if entity @s[tag=bz_con2] run function bazarchino:wa/pedir {q:2,p:1,n:"Wei",t:"Cigar"}
execute if score @s bz_r matches 22 if entity @s[tag=bz_con2] run function bazarchino:wa/pedir {q:2,p:2,n:"Wei",t:"Cogollo"}
execute if score @s bz_r matches 23 if entity @s[tag=bz_con2] run function bazarchino:wa/pedir {q:2,p:3,n:"Wei",t:"Cogollo Envuelto"}
execute if score @s bz_r matches 31 if entity @s[tag=bz_con3] run function bazarchino:wa/pedir {q:3,p:1,n:"Lola",t:"Cigar"}
execute if score @s bz_r matches 32 if entity @s[tag=bz_con3] run function bazarchino:wa/pedir {q:3,p:2,n:"Lola",t:"Cogollo"}
execute if score @s bz_r matches 33 if entity @s[tag=bz_con3] run function bazarchino:wa/pedir {q:3,p:3,n:"Lola",t:"Cogollo Envuelto"}
execute if score @s bz_r matches 41 if entity @s[tag=bz_con4] run function bazarchino:wa/pedir {q:4,p:1,n:"Kevin",t:"Cigar"}
execute if score @s bz_r matches 42 if entity @s[tag=bz_con4] run function bazarchino:wa/pedir {q:4,p:2,n:"Kevin",t:"Cogollo"}
execute if score @s bz_r matches 43 if entity @s[tag=bz_con4] run function bazarchino:wa/pedir {q:4,p:3,n:"Kevin",t:"Cogollo Envuelto"}
