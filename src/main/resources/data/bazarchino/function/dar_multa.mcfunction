$give @s minecraft:paper[minecraft:item_name='{"text":"Multa","color":"red"}',minecraft:lore=['{"text":"Motivo: $(motivo)","color":"white","italic":false}','{"text":"Te han quitado: $(n) $(que)","color":"yellow","italic":false}'],minecraft:custom_data={bz:"multa"}]
$tellraw @s {"text":"MULTA. $(motivo). Te han quitado: $(n) $(que)","color":"gold"}
