item replace entity @s container.1 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.2 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.3 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.4 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.5 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.6 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.7 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.8 with minecraft:paper{CustomModelData:8848,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.9 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.10 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.11 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.12 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.14 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.15 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.16 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.17 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.18 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.19 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.20 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.21 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.22 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.23 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.24 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.25 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.26 with minecraft:paper{CustomModelData:8840,bz_ui:1b,bz_max:1,bz_ht:1b,display:{Name:'{"text": " ", "color": "white", "italic": false}'}}
item replace entity @s container.0 with minecraft:paper{CustomModelData:8843,bz_ui:1b,bz_b:3,bz_max:1,display:{Name:'{"text": "Inicio", "color": "white", "italic": false}'}}
item replace entity @s container.13 with minecraft:paper{CustomModelData:8842,bz_ui:1b,bz_max:1,display:{Name:'{"text": "Sin pedidos", "color": "gray", "italic": false}',Lore:['{"text": "Escribe a alguien por WhatsApp", "color": "gray", "italic": false}']}}
execute if score #c1 bz_est matches 2 run item replace entity @s container.13 with minecraft:paper{CustomModelData:8842,bz_ui:1b,bz_max:1,display:{Name:'{"text": "Pedido de Paco", "color": "green", "italic": false}',Lore:['{"text": "Lleva 1 Cigar antes de que acabe el TIEMPO.", "color": "white", "italic": false}']}}
execute if score #c1 bz_est matches 2 run item modify entity @s container.13 bazarchino:lore_coords
execute if score #c2 bz_est matches 2 run item replace entity @s container.13 with minecraft:paper{CustomModelData:8842,bz_ui:1b,bz_max:1,display:{Name:'{"text": "Pedido de Wei", "color": "green", "italic": false}',Lore:['{"text": "Lleva 1 Cigar antes de que acabe el TIEMPO.", "color": "white", "italic": false}']}}
execute if score #c2 bz_est matches 2 run item modify entity @s container.13 bazarchino:lore_coords
execute if score #c3 bz_est matches 2 run item replace entity @s container.13 with minecraft:paper{CustomModelData:8842,bz_ui:1b,bz_max:1,display:{Name:'{"text": "Pedido de Lola", "color": "green", "italic": false}',Lore:['{"text": "Lleva 1 Cigar antes de que acabe el TIEMPO.", "color": "white", "italic": false}']}}
execute if score #c3 bz_est matches 2 run item modify entity @s container.13 bazarchino:lore_coords
execute if score #c4 bz_est matches 2 run item replace entity @s container.13 with minecraft:paper{CustomModelData:8842,bz_ui:1b,bz_max:1,display:{Name:'{"text": "Pedido de Kevin", "color": "green", "italic": false}',Lore:['{"text": "Lleva 1 Cigar antes de que acabe el TIEMPO.", "color": "white", "italic": false}']}}
execute if score #c4 bz_est matches 2 run item modify entity @s container.13 bazarchino:lore_coords
