item modify block ~ ~ ~ container.3 bazarchino:menos1
item modify block ~ ~ ~ container.5 bazarchino:menos1
summon minecraft:item ~ ~1 ~ {PickupDelay:10s,Item:{id:"minecraft:paper",count:1,components:{"minecraft:item_name":'{"text":"Cigar","color":"gold"}',"minecraft:lore":['{"text":"Que no lo vea la policía","color":"gray","italic":false}'],"minecraft:custom_data":{bz:"cigar"},"minecraft:custom_model_data":8821,"minecraft:food":{nutrition:0,saturation:0.0f,can_always_eat:true,eat_seconds:2.0f}}}}
playsound minecraft:entity.experience_orb.pickup block @a ~ ~ ~ 1 1
function bazarchino:mesa/limpiar
