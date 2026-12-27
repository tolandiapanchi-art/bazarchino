item modify block ~ ~ ~ container.3 bazarchino:menos1
item modify block ~ ~ ~ container.5 bazarchino:menos1
summon minecraft:item ~ ~1 ~ {PickupDelay:10s,Item:{id:"minecraft:paper",Count:1b,tag:{bz:"cigar",CustomModelData:8821,bz_food:{n:0,s:0.0f,always:1b,secs:2.0f,fx:[]},display:{Name:'{"text": "Cigar", "color": "gold", "italic": false}',Lore:['{"text":"Que no lo vea la policía","color":"gray","italic":false}']}}}}
playsound minecraft:entity.experience_orb.pickup block @a ~ ~ ~ 1 1
function bazarchino:mesa/limpiar
