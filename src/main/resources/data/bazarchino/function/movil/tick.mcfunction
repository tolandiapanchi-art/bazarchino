execute as @a if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{bz:"phone"}] run item replace entity @s weapon.mainhand with written_book[custom_model_data=8830,custom_data={bz:"phone"},max_stack_size=1,enchantment_glint_override=false,hide_additional_tooltip={},written_book_content={title:"Phone",author:"Phone",pages:['"Abriendo..."']}]
scoreboard players add @a bz_ver 0
execute as @a if items entity @s weapon.mainhand minecraft:written_book[minecraft:custom_data~{bz:"phone"}] unless score @s bz_ver = #ver bz_ver at @s run function bazarchino:movil/abrir
