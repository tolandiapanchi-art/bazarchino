execute as @a[tag=!bz_intro] run function bazarchino:cartel/intro
scoreboard players enable @a bz_menu
execute as @a[scores={bz_menu=1..}] at @s run function bazarchino:cartel/menu
scoreboard players remove @a[scores={bz_tregua=1..}] bz_tregua 1
execute as @a at @s run function bazarchino:cartel/jugador
execute as @e[type=minecraft:vindicator,tag=bz_sicario] at @s run function bazarchino:cartel/sicario
execute as @e[type=minecraft:vindicator,tag=bz_guardia] at @s if entity @a[distance=..8] run tp @s ~ ~ ~ facing entity @p[distance=..8] eyes
tag @e[type=minecraft:villager,tag=bz_don] add bz_sinropa
execute as @e[type=minecraft:villager,tag=bz_don] on passengers on vehicle run tag @s remove bz_sinropa
effect give @e[type=minecraft:villager,tag=bz_don,tag=bz_sinropa] minecraft:invisibility infinite 0 true
execute as @e[type=minecraft:villager,tag=bz_don,tag=bz_sinropa] at @s run bzm bazarchino:cartel/vestir {m:9300,t:"don_pas"}
tag @e[type=minecraft:villager,tag=bz_don] remove bz_sinropa
tag @e[type=minecraft:vindicator,tag=bz_guardia,tag=!bz_g2] add bz_sinropa
execute as @e[type=minecraft:vindicator,tag=bz_guardia,tag=!bz_g2] on passengers on vehicle run tag @s remove bz_sinropa
effect give @e[type=minecraft:vindicator,tag=bz_guardia,tag=!bz_g2,tag=bz_sinropa] minecraft:invisibility infinite 0 true
execute as @e[type=minecraft:vindicator,tag=bz_guardia,tag=!bz_g2,tag=bz_sinropa] at @s run bzm bazarchino:cartel/vestir {m:9310,t:"guardia_pas"}
tag @e[type=minecraft:vindicator,tag=bz_guardia,tag=!bz_g2] remove bz_sinropa
tag @e[type=minecraft:vindicator,tag=bz_guardia,tag=bz_g2] add bz_sinropa
execute as @e[type=minecraft:vindicator,tag=bz_guardia,tag=bz_g2] on passengers on vehicle run tag @s remove bz_sinropa
effect give @e[type=minecraft:vindicator,tag=bz_guardia,tag=bz_g2,tag=bz_sinropa] minecraft:invisibility infinite 0 true
execute as @e[type=minecraft:vindicator,tag=bz_guardia,tag=bz_g2,tag=bz_sinropa] at @s run bzm bazarchino:cartel/vestir {m:9320,t:"guardia_pas"}
tag @e[type=minecraft:vindicator,tag=bz_guardia,tag=bz_g2] remove bz_sinropa
tag @e[type=minecraft:vindicator,tag=bz_sicario] add bz_sinropa
execute as @e[type=minecraft:vindicator,tag=bz_sicario] on passengers on vehicle run tag @s remove bz_sinropa
effect give @e[type=minecraft:vindicator,tag=bz_sicario,tag=bz_sinropa] minecraft:invisibility infinite 0 true
execute as @e[type=minecraft:vindicator,tag=bz_sicario,tag=bz_sinropa] at @s run bzm bazarchino:cartel/vestir {m:9320,t:"sicario_pas"}
tag @e[type=minecraft:vindicator,tag=bz_sicario] remove bz_sinropa
tag @e[type=minecraft:item_display,tag=sicario_pas] add bz_suelto
execute as @e[type=minecraft:vindicator,tag=bz_sicario] on passengers run tag @s remove bz_suelto
kill @e[type=minecraft:item_display,tag=sicario_pas,tag=bz_suelto]
execute as @e[type=minecraft:vindicator,tag=bz_sicario] at @s run function bazarchino:girar
execute as @e[type=minecraft:villager,tag=bz_don] at @s run function bazarchino:girar
execute as @e[type=minecraft:vindicator,tag=bz_guardia] at @s run function bazarchino:girar
# modelos sin dueño
tag @e[type=minecraft:item_display,tag=dummy_pas] add bz_suelto
execute as @e[type=minecraft:vindicator,tag=bz_dummy] on passengers run tag @s remove bz_suelto
kill @e[type=minecraft:item_display,tag=dummy_pas,tag=bz_suelto]
execute as @e[type=minecraft:vindicator,tag=bz_dummy] at @s run function bazarchino:cartel/dummy
execute as @e[type=minecraft:vindicator,tag=bz_dummy] at @s run function bazarchino:girar
