tag @a remove bz_montado
tag @e[type=minecraft:item_display,tag=bz_veh_pas] add bz_suelto_v
execute as @e[type=minecraft:horse,tag=bz_veh] unless score @s bz_vid matches 1.. at @s run function bazarchino:veh_nuevo
execute as @e[type=minecraft:horse,tag=bz_veh] at @s run function bazarchino:veh
kill @e[type=minecraft:item_display,tag=bz_suelto_v]
execute as @e[type=minecraft:player,tag=bz_multa_pend] run function bazarchino:entregar_multa
execute at @e[type=minecraft:marker,tag=bazar_centro] run tag @a[distance=..6.3] add bz_dentro
execute as @a[tag=bz_dentro,tag=!bz_estaba] at @s run playsound bazarchino:bong master @s ~ ~ ~ 1 1
tag @a[tag=!bz_dentro] remove bz_estaba
tag @a[tag=bz_dentro] add bz_estaba
tag @a remove bz_dentro
team join bz_chinos @e[type=minecraft:wandering_trader,tag=chino,team=]
team join bz_chinos @e[type=minecraft:villager,tag=chino,team=]
execute as @a[tag=bz_persig,scores={bz_muerte=1..}] run function bazarchino:terminar
execute as @a[tag=bz_persig,tag=bz_estaba] run function bazarchino:terminar
execute as @a[tag=bz_persig,scores={bz_t=..0}] run advancement grant @s only bazarchino:logros/sinpa
execute as @a[tag=bz_persig,scores={bz_t=..0}] run function bazarchino:terminar
execute as @a[tag=bz_cogio,tag=bz_pillado,tag=!bz_estaba,tag=!bz_persig,gamemode=!spectator] at @s run function bazarchino:empezar
execute as @a[tag=bz_persig,scores={bz_a=..0}] at @s run function bazarchino:sonar
scoreboard players remove @a[tag=bz_persig] bz_a 1
scoreboard players remove @a[tag=bz_persig] bz_t 1
execute as @e[type=minecraft:vindicator,tag=bz_perseguidor] at @s unless entity @a[tag=bz_persig,distance=..24] at @p[tag=bz_persig,tag=!bz_montado] rotated ~ 0 positioned ^ ^ ^-6 if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air run tp @s ~ ~ ~
execute as @a[tag=bz_persig,tag=bz_montado] at @s unless entity @e[type=minecraft:vindicator,tag=bz_perseguidor,distance=..50] run function bazarchino:escapar
execute unless entity @a[tag=bz_persig] as @e[type=minecraft:vindicator,tag=bz_perseguidor] at @s run function bazarchino:volver_casa
tag @e[type=minecraft:vindicator,tag=bz_perseguidor] add bz_sinmodelo
execute as @e[type=minecraft:vindicator,tag=bz_perseguidor] on passengers on vehicle run tag @s remove bz_sinmodelo
execute as @e[type=minecraft:vindicator,tag=bz_sinmodelo] at @s run function bazarchino:vestir
execute as @e[tag=chino,tag=!bz_v50] at @s run function bazarchino:vida50
execute as @e[type=minecraft:villager,tag=china,tag=!bz_v50] at @s run function bazarchino:vida50
tag @e[tag=chino] add bz_sinmodelo
execute as @e[tag=chino] on passengers on vehicle run tag @s remove bz_sinmodelo
execute as @e[tag=chino,tag=bz_sinmodelo] at @s run function bazarchino:vestir_chino
tag @e[tag=chino] remove bz_sinmodelo
# modelos huérfanos = ha muerto su dueño
tag @e[type=minecraft:item_display,tag=chino_pas] add bz_suelto
tag @e[type=minecraft:item_display,tag=china_pas] add bz_suelto
tag @e[type=minecraft:item_display,tag=persig_pas] add bz_suelto
tag @e[type=minecraft:item_display,tag=poli_pas] add bz_suelto
execute as @e[tag=chino] on passengers run tag @s remove bz_suelto
execute as @e[type=minecraft:villager,tag=china] on passengers run tag @s remove bz_suelto
execute as @e[type=minecraft:vindicator,tag=bz_perseguidor] on passengers run tag @s remove bz_suelto
execute as @e[tag=bz_poli_combate] on passengers run tag @s remove bz_suelto
execute as @e[tag=bz_patrulla] on passengers run tag @s remove bz_suelto
execute at @e[type=minecraft:item_display,tag=chino_pas,tag=bz_suelto] run function bazarchino:cerrar
execute at @e[type=minecraft:item_display,tag=china_pas,tag=bz_suelto] run function bazarchino:cerrar
execute if entity @e[type=minecraft:item_display,tag=persig_pas,tag=bz_suelto] run function bazarchino:chino_muerto
kill @e[type=minecraft:item_display,tag=bz_suelto]
execute as @e[tag=chino] at @s run function bazarchino:girar
execute as @e[type=minecraft:vindicator,tag=bz_perseguidor] at @s run function bazarchino:girar
execute as @e[tag=bz_poli_combate] at @s run function bazarchino:girar
execute as @e[tag=bz_patrulla] at @s run function bazarchino:girar
execute as @e[type=minecraft:villager,tag=chino,tag=!bz_v3] run function bazarchino:poner_ofertas
execute as @e[type=minecraft:wandering_trader,tag=chino,tag=!bz_v3] run function bazarchino:poner_ofertas
execute as @a if entity @s[nbt={SelectedItem:{id:"minecraft:paper",tag:{bz:"paraguas"},Count:1b}}] run effect give @s minecraft:slow_falling 1 0 true
execute as @a if entity @s[nbt={Inventory:[{id:"minecraft:paper",tag:{bz:"paraguas"},Slot:-106b}]}] run effect give @s minecraft:slow_falling 1 0 true
tag @a[tag=bz_cogio,tag=!bz_estaba,tag=!bz_pillado] remove bz_cogio
execute as @e[type=minecraft:marker,tag=bazar_centro,tag=!bz_con_china] at @s run function bazarchino:china
execute as @e[type=minecraft:villager,tag=china] at @s unless entity @e[type=minecraft:marker,tag=bazar_centro,distance=..6.3] run tp @s @e[type=minecraft:marker,tag=bazar_centro,sort=nearest,limit=1]
execute as @e[type=minecraft:villager,tag=china] at @s run function bazarchino:girar
execute as @a[scores={bz_tirar=1..}] if entity @s[nbt={SelectedItem:{id:"minecraft:carrot_on_a_stick",tag:{bz:"chancla"},Count:1b}}] run function bazarchino:tirar
execute as @a[scores={bz_tirar=1..}] at @s if entity @s[nbt={SelectedItem:{id:"minecraft:carrot_on_a_stick",tag:{bz:"platillos"},Count:1b}}] run function bazarchino:platillos/usar
scoreboard players remove @a[scores={bz_pcd=1..}] bz_pcd 1
execute as @e[type=minecraft:item_display,tag=bz_platillo] at @s run function bazarchino:platillos/marcar
execute as @e[type=minecraft:villager,tag=chino,tag=bz_v3,tag=!bz_v5] run function bazarchino:ofertas_platillos
execute as @e[type=minecraft:wandering_trader,tag=chino,tag=bz_v3,tag=!bz_v5] run function bazarchino:ofertas_platillos
scoreboard players set @a bz_tirar 0
execute as @e[type=minecraft:item_display,tag=bz_chancla] at @s run function bazarchino:lanzadas
team join bz_chinos @e[type=minecraft:villager,tag=china,team=]
execute as @e[type=minecraft:villager,tag=chino,tag=bz_v3,tag=!bz_v4] run function bazarchino:ofertas_veh
execute as @e[type=minecraft:wandering_trader,tag=chino,tag=bz_v3,tag=!bz_v4] run function bazarchino:ofertas_veh
execute as @e[type=minecraft:marker,tag=bz_cristal] at @s if loaded ~ ~ ~ unless block ~ ~ ~ minecraft:glass_pane run function bazarchino:cristal_roto
execute as @e[type=minecraft:marker,tag=bz_calle,tag=!bz_con_poli] at @s run function bazarchino:patrulla_crear
execute as @e[type=minecraft:marker,tag=bz_negro_punto,tag=!bz_con_negro] at @s run function bazarchino:negro_crear
execute as @e[type=minecraft:marker,tag=bz_parking,tag=!bz_con_veh] at @s run function bazarchino:aparcar
execute as @e[type=minecraft:villager,tag=bz_patrulla] at @s run function bazarchino:patrulla
scoreboard players remove @e[type=minecraft:vindicator,tag=bz_poli_combate] bz_p 1
execute as @e[type=minecraft:vindicator,tag=bz_poli_combate,scores={bz_p=..0}] at @s run function bazarchino:retirada
execute as @e[type=minecraft:vindicator,tag=bz_perseguidor] at @s run function bazarchino:ia/mover
execute as @e[type=minecraft:vindicator,tag=bz_poli_combate] at @s run function bazarchino:ia/mover
execute as @a[scores={bz_fmuerte=1..}] run function bazarchino:perder_corazones
scoreboard players enable @a bz_wa
execute as @a[scores={bz_wa=1..}] at @s run function bazarchino:wa/pulsar
execute as @a[tag=bz_entrega] run function bazarchino:wa/tick
execute as @e[type=minecraft:marker,tag=bz_mesa] at @s run function bazarchino:mesa/tick
bzclear @a {bz:"relleno"}
tag @e[type=minecraft:chest_boat,tag=bz_movil] add bz_viejo
execute as @e[type=minecraft:chest_boat,tag=bz_movil,tag=bz_viejo] at @s run function bazarchino:movil/guardar
bzclear @a {bz_ui:1b}
kill @e[type=minecraft:item,nbt={Item:{tag:{bz_ui:1b}}}]
execute as @e[type=minecraft:marker,tag=bz_calle,tag=!bz_con_mendigo] at @s positioned ^6 ^ ^ run function bazarchino:mendigo/crear_en
execute as @e[type=minecraft:villager,tag=bz_mendigo,scores={bz_stock=1..}] at @s run function bazarchino:mendigo/tick
tag @e[type=minecraft:item_display,tag=mendigo_pas] add bz_suelto
execute as @e[type=minecraft:villager,tag=bz_mendigo] on passengers run tag @s remove bz_suelto
kill @e[type=minecraft:item_display,tag=mendigo_pas,tag=bz_suelto]
execute as @e[type=minecraft:villager,tag=bz_mendigo] at @s run function bazarchino:girar
execute as @e[type=minecraft:villager,tag=bz_mendigo] at @s run function bazarchino:mendigo/andar
function bazarchino:anim/tick

function bazarchino:movil/tick
function bazarchino:tabla/tick
execute as @e[type=minecraft:villager,tag=chino,tag=bz_v3,tag=!bz_v6] run function bazarchino:ofertas_nuevas
execute as @e[type=minecraft:wandering_trader,tag=chino,tag=bz_v3,tag=!bz_v6] run function bazarchino:ofertas_nuevas
tag @e[type=minecraft:villager,tag=bz_npc1] add bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc1] on passengers on vehicle run tag @s remove bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc1,tag=bz_desnudo] at @s run bzm bazarchino:npc/vestir {c:8808}
tag @e[type=minecraft:villager,tag=bz_npc2] add bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc2] on passengers on vehicle run tag @s remove bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc2,tag=bz_desnudo] at @s run bzm bazarchino:npc/vestir {c:8820}
tag @e[type=minecraft:villager,tag=bz_npc3] add bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc3] on passengers on vehicle run tag @s remove bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc3,tag=bz_desnudo] at @s run bzm bazarchino:npc/vestir {c:8818}
tag @e[type=minecraft:villager,tag=bz_npc4] add bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc4] on passengers on vehicle run tag @s remove bz_desnudo
execute as @e[type=minecraft:villager,tag=bz_npc4,tag=bz_desnudo] at @s run bzm bazarchino:npc/vestir {c:8808}
execute as @e[type=minecraft:villager,tag=bz_npc] at @s run function bazarchino:girar
function bazarchino:pot/tick

# mendigo contratado: agachado + cofre en la mano
scoreboard players remove @a[scores={bz_ccd=1..}] bz_ccd 1
tag @e[type=minecraft:interaction,tag=bz_mclic] add bz_mviejo
execute as @e[type=minecraft:villager,tag=bz_mendigo,tag=bz_contratado] at @s if entity @a[distance=..6,predicate=bazarchino:orden_cofre] run function bazarchino:mendigo/hitbox
kill @e[type=minecraft:interaction,tag=bz_mviejo]
execute as @e[type=minecraft:marker,tag=bz_empaq] at @s run function bazarchino:empaq/tick
execute as @a[scores={bz_sped=1..}] at @s run function bazarchino:wa/espera
execute as @e[type=minecraft:villager,tag=bz_v6,tag=!bz_v7] run function bazarchino:quitar_cogollo
execute as @e[type=minecraft:wandering_trader,tag=bz_v6,tag=!bz_v7] run function bazarchino:quitar_cogollo
execute as @a[scores={bz_cped=1..}] at @s run function bazarchino:wa/coca_espera
execute as @e[type=minecraft:villager,tag=chino,tag=bz_v6,tag=!bz_v8] run function bazarchino:ofertas_coca
execute as @e[type=minecraft:wandering_trader,tag=chino,tag=bz_v6,tag=!bz_v8] run function bazarchino:ofertas_coca
execute as @e[type=minecraft:villager,tag=chino,tag=bz_v8,tag=!bz_v9] run function bazarchino:ofertas_extra
execute as @e[type=minecraft:wandering_trader,tag=chino,tag=bz_v8,tag=!bz_v9] run function bazarchino:ofertas_extra
# 1.20.1 no permite cambiar el tamaño: execute as @e[type=minecraft:horse,tag=bz_veh,tag=!bz_peq] run attribute @s minecraft:generic.scale base set 0.6
tag @e[type=minecraft:horse,tag=bz_veh] add bz_peq
function bazarchino:van/tick
function bazarchino:robot/tick
function bazarchino:cartel/tick
function bazarchino:slot/tick
