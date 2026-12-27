$give @s minecraft:paper{bz:"multa",display:{Name:'{"text": "Multa", "color": "red", "italic": false}',Lore:['{"text":"Motivo: $(motivo)","color":"white","italic":false}','{"text":"Te han quitado: $(n) $(que)","color":"yellow","italic":false}']}}
$tellraw @s {"text":"MULTA. $(motivo). Te han quitado: $(n) $(que)","color":"gold"}
