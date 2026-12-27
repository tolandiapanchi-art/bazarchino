$execute store result score #n bz_stock run data get block ~ ~ ~ Items[{Slot:$(s)b}].Count
scoreboard players operation @s bz_stock += #n bz_stock
scoreboard players operation #coge bz_stock += #n bz_stock
$item replace block ~ ~ ~ container.$(s) with minecraft:air
