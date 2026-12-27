scoreboard players operation @s bz_r = @s bz_wa
scoreboard players set @s bz_wa 0
scoreboard players set #wa_pulsar bz_ret 0
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 51 run function bazarchino:wa/pulsar__r0
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 9 if entity @s[tag=bz_entrega] run function bazarchino:wa/pulsar__r1
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 11 if entity @s[tag=bz_con1] run bzm bazarchino:wa/pedir {q:1,p:1,n:"Paco",t:"Cigar"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 13 if entity @s[tag=bz_con1] run bzm bazarchino:wa/pedir {q:1,p:3,n:"Paco",t:"Cogollo Envuelto"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 21 if entity @s[tag=bz_con2] run bzm bazarchino:wa/pedir {q:2,p:1,n:"Wei",t:"Cigar"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 23 if entity @s[tag=bz_con2] run bzm bazarchino:wa/pedir {q:2,p:3,n:"Wei",t:"Cogollo Envuelto"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 31 if entity @s[tag=bz_con3] run bzm bazarchino:wa/pedir {q:3,p:1,n:"Lola",t:"Cigar"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 33 if entity @s[tag=bz_con3] run bzm bazarchino:wa/pedir {q:3,p:3,n:"Lola",t:"Cogollo Envuelto"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 41 if entity @s[tag=bz_con4] run bzm bazarchino:wa/pedir {q:4,p:1,n:"Kevin",t:"Cigar"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 43 if entity @s[tag=bz_con4] run bzm bazarchino:wa/pedir {q:4,p:3,n:"Kevin",t:"Cogollo Envuelto"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 52 run function bazarchino:wa/pagar
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 53 run function bazarchino:wa/deuda
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 14 if entity @s[tag=bz_con1] run bzm bazarchino:wa/pedir {q:1,p:4,n:"Paco",t:"Cocaine Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 15 if entity @s[tag=bz_con1] run bzm bazarchino:wa/pedir {q:1,p:5,n:"Paco",t:"Cristal Azul Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 16 if entity @s[tag=bz_con1] run bzm bazarchino:wa/pedir {q:1,p:6,n:"Paco",t:"Seta Mágica Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 24 if entity @s[tag=bz_con2] run bzm bazarchino:wa/pedir {q:2,p:4,n:"Wei",t:"Cocaine Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 25 if entity @s[tag=bz_con2] run bzm bazarchino:wa/pedir {q:2,p:5,n:"Wei",t:"Cristal Azul Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 26 if entity @s[tag=bz_con2] run bzm bazarchino:wa/pedir {q:2,p:6,n:"Wei",t:"Seta Mágica Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 34 if entity @s[tag=bz_con3] run bzm bazarchino:wa/pedir {q:3,p:4,n:"Lola",t:"Cocaine Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 35 if entity @s[tag=bz_con3] run bzm bazarchino:wa/pedir {q:3,p:5,n:"Lola",t:"Cristal Azul Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 36 if entity @s[tag=bz_con3] run bzm bazarchino:wa/pedir {q:3,p:6,n:"Lola",t:"Seta Mágica Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 44 if entity @s[tag=bz_con4] run bzm bazarchino:wa/pedir {q:4,p:4,n:"Kevin",t:"Cocaine Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 45 if entity @s[tag=bz_con4] run bzm bazarchino:wa/pedir {q:4,p:5,n:"Kevin",t:"Cristal Azul Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 46 if entity @s[tag=bz_con4] run bzm bazarchino:wa/pedir {q:4,p:6,n:"Kevin",t:"Seta Mágica Baggie"}
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 54 run function bazarchino:wa/coca_pedir
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 55 run function bazarchino:wa/coca_pagar
execute if score #wa_pulsar bz_ret matches 0 if score @s bz_r matches 53 run function bazarchino:wa/coca_deuda
