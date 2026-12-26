tag @s add bz_chancla
tp @s ~ ~ ~ ~ ~
data merge entity @s {billboard:"center",teleport_duration:1}
item replace entity @s contents from entity @p[tag=bz_lanzador] weapon.mainhand
scoreboard players operation @s bz_id = @p[tag=bz_lanzador] bz_id
scoreboard players set @s bz_vida 20
