execute if items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"tierra"}] run return run function bazarchino:pot/tierra
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"semilla"}] run return run function bazarchino:pot/semilla
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"stand"}] run return run function bazarchino:pot/stand
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{bz:"lampara"}] run return run function bazarchino:pot/lampara
execute if items entity @s weapon.mainhand minecraft:water_bucket run return run function bazarchino:pot/regar
execute if items entity @s weapon.mainhand minecraft:shears run return run function bazarchino:pot/cortar
execute as @e[type=minecraft:interaction,tag=bz_sel,limit=1] run function bazarchino:pot/info
